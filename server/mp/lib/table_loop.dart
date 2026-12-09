/// The authoritative per-room game loop: an async port of
/// `GameController`'s `Timer`-driven turn loop (see
/// flutter_client/lib/game/game_controller.dart), generalized from "one
/// local human, three local bots" to "any mix of connected humans and bots,
/// each human answered over the network instead of a local callback."
library;

import 'dart:async';
import 'dart:math';

import 'package:mahjong_core/mahjong_core.dart';
import 'package:mahjong_core/game_timing.dart';

import 'mortal.dart';
import 'room.dart';
import 'score_reading.dart';
import 'telemetry.dart';

class TableLoop {
  /// The turn clock defaults to the room's [Room.discardSeconds] plus its
  /// [Room.callSeconds] (see [_turnTimeout]) and the call clock to its
  /// [Room.callSeconds]; the other durations to their production values; tests
  /// override them to make timeout/disconnect/bot-takeover paths exercisable
  /// in milliseconds instead of tens of real seconds.
  ///
  /// [telemetry] defaults to [MpTelemetry.maybe], which is a no-op unless
  /// `INGEST_URL` is set — tests never set it, so they get an inert instance
  /// without needing to pass one explicitly; the room's host (always a real
  /// human seat in production — bots only ever fill an otherwise-empty one)
  /// is the guest every batch for this match is posted under. A `TableLoop`
  /// built directly against a bare, not-yet-seated `Room` (some tests do
  /// this) has no host seat to report under yet, so telemetry just stays off
  /// rather than throwing.
  TableLoop(
    this.room, {
    Duration? turnTimeout,
    Duration? callTimeout,
    Duration disconnectGrace = const Duration(seconds: 30),
    Duration abandonGrace = const Duration(minutes: 5),
    Duration? continueTimeout,
    Duration botTurnPace = const Duration(milliseconds: 900),
    Duration scoreHoldLimit = kScoreHoldLimit,
    Duration callDiscardHold = kBotCallHold,
    Duration? afterCallPace,
    MpTelemetry? telemetry,
    MortalAsk? mortal,
    MortalAsk? nagomiMortal,
  })  : _mortal =
            mortal ?? MortalClient.maybe(sanma: room.ruleset.isSanma)?.ask,
        _nagomiMortal = nagomiMortal ??
            (room.ruleset.isSanma
                ? null
                : MortalClient.maybe(nagomi: true)?.ask),
        _turnTimeout = turnTimeout ??
            Duration(seconds: room.discardSeconds + room.callSeconds),
        _callTimeout = callTimeout ?? Duration(seconds: room.callSeconds),
        _disconnectGrace = disconnectGrace,
        _abandonGrace = abandonGrace,
        _continueTimeout = continueTimeout,
        _botTurnPace = botTurnPace,
        _scoreHoldLimit = scoreHoldLimit,
        _callDiscardHold = callDiscardHold,
        _afterCallPace =
            afterCallPace ?? kCallPause + const Duration(milliseconds: 700),
        _tel = telemetry ??
            (room.seats[room.hostSeat] == null
                ? null
                : MpTelemetry.maybe(
                    hostGuestId: room.seats[room.hostSeat]!.guestId,
                    hostSessionId: newUuid(),
                  ));

  final Room room;
  final Random _rng = Random.secure();
  final MpTelemetry? _tel;

  /// Mortal, when the server runs with `MORTAL_URL` (`MORTAL_SANMA_URL` in
  /// sanma rooms; tests may pass one);
  /// see [_playsMortal].
  final MortalAsk? _mortal;

  /// Bot Nagomi's own Mortal (the fine-tuned model, `MORTAL_NAGOMI_URL`);
  /// null in sanma, where she has no model, or when the server has none. She
  /// then plays on [_mortal], as Saeko does, and on `SimpleBot` after that.
  final MortalAsk? _nagomiMortal;

  /// This hand as mjai events, for Mortal; null when nobody here plays on
  /// Mortal. Kept in step with the round by [_syncMjai].
  MjaiRecorder? _mjai;
  late final String _matchId;
  late String _roundId;

  /// How long a human seat gets to answer its own turn (discard / kan /
  /// riichi / tsumo) before a bot plays that one decision for it, which also
  /// counts a strike towards a bot takeover (see [_strike]). The room's
  /// [Room.discardSeconds] plus its [Room.callSeconds], on every turn: a turn
  /// that follows a call window is shown running from the discard, through
  /// the window (see [_maskCallWindow]), so it always has the call clock's
  /// worth folded in — and every turn shows the same clock, so its length
  /// never hints at a pending call.
  final Duration _turnTimeout;

  /// How long a human seat gets to answer a call offer (chi/pon/kan/ron)
  /// before it is passed for them — no strike, since letting an offer go is
  /// a fine way to decline it. The room's [Room.callSeconds].
  final Duration _callTimeout;

  /// How long a disconnected seat is held open before a bot takes it over.
  /// The player can still reclaim it afterwards — see [reclaimSeat].
  final Duration _disconnectGrace;

  /// How long an all-bot table (every human gone) plays on before the match
  /// is abandoned, so a player who left by accident can still rejoin.
  final Duration _abandonGrace;

  /// How long the table waits for all connected humans to be ready at a round
  /// end before dealing it automatically (covers a room with no connected
  /// humans left, or everyone simply forgetting to click).
  /// Defaults to 20 seconds per score page, plus the winning call's bubble.
  final Duration? _continueTimeout;

  /// How long to sit on a bot's automatic discard before broadcasting it —
  /// with no delay here, a stretch of consecutive bot turns (nobody left to
  /// wait on) resolves within a single event-loop tick, and every discard in
  /// it lands in the client's next animation frame at once instead of one at
  /// a time. Zero in tests that just want the end state fast. Each turn
  /// varies it upwards (see [_botPace]), so a bot seat's pause while someone
  /// answers a call doesn't stand out against its usual one.
  final Duration _botTurnPace;

  final Duration _scoreHoldLimit;

  /// The least time a discard is on the table before a chi / pon / kan takes
  /// it. With only bots able to call, the call resolves the instant the
  /// discard is sent, and the tile would vanish from the pond before its
  /// 480 ms slide-in had finished.
  final Duration _callDiscardHold;

  /// How long a bot that has just called (or declared a kan of its own) waits
  /// before its next move is shown, about 2s: the call's bubble
  /// (`kCallPause` on the client) clears, then half a second more to take in
  /// the new meld before the next tile flies.
  final Duration _afterCallPace;

  Ruleset get ruleset => room.ruleset;

  late Round round;
  final Map<int, SimpleBot> _bots = {};
  List<int> _points = List.filled(4, 25000);
  int _dealer = 0;
  int _roundNumber = 0;
  int _honba = 0;
  int _riichiSticks = 0;

  int _discardSerial = 0;

  /// When the latest discard was first broadcast (see [_callDiscardHold]).
  int? _shownSerial;
  DateTime _discardShownAt = DateTime.now();

  /// The seat that has just called or declared a kan, whose next move waits
  /// out [_afterCallPace]; null otherwise.
  int? _justCalled;
  int? _lastDiscardSeat;
  bool _lastDiscardTsumogiri = false;

  /// When the seat currently on the clock (round.turn, mid `discardingPhase`)
  /// must act by, or null when no turn timer is running (between actions, in
  /// a call window, and at round end). Read by [_sendStateTo]
  /// so every client can render the same countdown for whoever's turn it is.
  DateTime? _actionDeadline;

  /// While humans answer a call offer: when they must answer by. Only the
  /// seats with an offer are sent it.
  DateTime? _callDeadline;

  /// While humans answer a call offer: the deadline every other seat is shown
  /// for whoever plays next if nobody calls (see [_maskCallWindow]) — and
  /// which that turn then keeps, rather than starting a fresh clock.
  DateTime? _nextTurnDeadline;

  /// When [_nextTurnDeadline]'s turn visibly began, so a bot playing it
  /// doesn't add its whole thinking pause on top of the call window.
  DateTime? _nextTurnShownAt;

  final Map<int, Completer<Map<String, dynamic>?>> _pending = {};
  final Map<int, int> _decisionIds = {};
  final Map<int, Timer> _disconnectTimers = {};
  final Map<int, int> _timeoutStrikes = {};
  ScoreReading? _scoreReading;
  Iterable<int> get _connectedHumans => _playedSeats.where(
      (seat) => !isBotControlled(seat) && room.seats[seat]?.connected == true);

  bool _ended = false;
  bool _started = false;

  /// Running while every seat is bot-controlled: the match ends when it
  /// fires, unless a human has reclaimed a seat first.
  Timer? _abandonTimer;

  bool isBotControlled(int seat) => _bots.containsKey(seat);

  /// Pushes whatever telemetry is buffered right now, without waiting for
  /// the 15s timer. A no-op if telemetry is off, or nothing is buffered.
  /// Called for every room on process shutdown (see `bin/mp_server.dart`) —
  /// otherwise a `systemctl restart` mid-match could silently drop up to
  /// 15s of already-happened rounds/discards that never made it to
  /// Postgres, on top of whatever room state it already drops by design.
  Future<void> flushTelemetry() => _tel?.flush() ?? Future.value();

  /// Hands per round wind: one per player, so three in sanma.
  int get _handsPerWind => ruleset.playerCount;

  Wind get _roundWind => ruleset.roundWindFor(_roundNumber);

  /// The hand's number shown to players: 1-4 within the round wind (1-3 in
  /// sanma), except in Sichuan, which has no round wind and simply counts its
  /// hands.
  int get _handNumber => ruleset.isSichuan
      ? _roundNumber + 1
      : (_roundNumber % _handsPerWind) + 1;

  /// The seats being played: all four, or sanma's three.
  Iterable<int> get _playedSeats => ruleset.activeSeats;

  /// Starts the game loop. Randomizes who sits where first (so join order
  /// doesn't decide who deals first), then fills any still-empty seat with a
  /// bot.
  void start() {
    if (_started) return;
    _started = true;
    // Sanma's empty seat holds no points, so it never ranks.
    _points = [
      for (var i = 0; i < 4; i++)
        ruleset.seatIsActive(i) ? ruleset.startingPoints : 0
    ];
    _shuffleSeats();
    // Bot seats under riichi are Saeko, then (four-player only: she has no
    // sanma model) Nagomi, unless a player already has that character; any
    // further bot seat gets whatever is unclaimed, as rooms keep characters
    // unique. Every bot-filled seat plays on Mortal regardless: see
    // [_wantsMortal] and [_usesNagomiModel].
    final preferred = [
      if (ruleset.isJapanese) 'saeko',
      if (ruleset.isRiichi) 'nagomi',
    ];
    for (final i in _playedSeats) {
      if (room.seats[i] == null) {
        final taken = {for (final s in room.seats) s?.character};
        final want = preferred.where((c) => !taken.contains(c));
        final character =
            room.resolveCharacter(want.isEmpty ? null : want.first, _rng);
        room.seats[i] = Seat(
          guestId: 'bot-$i',
          name: Room.characterName[character]!,
          character: character,
        )
          ..isBot = true
          ..filledByBot = true;
      }
      if (room.seats[i]!.isBot) _bots[i] = SimpleBot(_rng.nextInt(1 << 31));
    }
    room.phase = RoomPhase.playing;
    room.broadcastRoomState();
    _matchId = newUuid();
    final tel = _tel;
    if (tel != null) {
      tel.matchStart(
        matchId: _matchId,
        roomCode: room.code,
        ruleset: ruleset.name,
        hanchan: room.hanchan,
        timerSeconds: room.discardSeconds,
        seatCharacters: [for (final s in room.seats) s?.character],
        seatIsBot: [for (final s in room.seats) s?.isBot ?? false],
        seatGuestIds: [
          for (final s in room.seats) (s == null || s.isBot) ? null : s.guestId
        ],
        participants: [
          for (final i in _playedSeats)
            if (!room.seats[i]!.isBot)
              {
                'seat': '$i',
                'sessionId': i == room.hostSeat ? tel.hostSessionId : newUuid(),
                'guestId': room.seats[i]!.guestId,
              },
        ],
      );
    }
    _startRound();
    unawaited(_run());
  }

  /// Fisher-Yates over the occupied seats only — every connected guest keeps
  /// their own [Seat] (so `room_state`'s `character`/`isHost` for them is
  /// unaffected), just at a newly randomized index. Untouched empty slots
  /// are filled with bots right after by [start]. Each connection's socket
  /// handler (`server.dart`) resolves its own current seat by guest ID on
  /// every message rather than caching the index from `join_room`/
  /// `create_room`, so this reindexing needs no coordination with it.
  void _shuffleSeats() {
    final hostGuestId = room.seats[room.hostSeat]?.guestId;
    final occupied = [
      for (final s in room.seats)
        if (s != null) s
    ]..shuffle(_rng);
    var next = 0;
    for (var i = 0; i < 4; i++) {
      if (room.seats[i] != null) room.seats[i] = occupied[next++];
    }
    final newHostSeat = room.seats.indexWhere((s) => s?.guestId == hostGuestId);
    if (newHostSeat >= 0) room.hostSeat = newHostSeat;
  }

  void _startRound() {
    round = Round(
      seed: _rng.nextInt(1 << 31),
      shuffleRng: _rng,
      dealer: _dealer,
      roundWind: _roundWind,
      honba: _honba,
      riichiSticks: _riichiSticks,
      startingPoints: List.of(_points),
      ruleset: ruleset,
      minimumFaan: room.minimumFaan,
      minimumPoints: room.minimumPoints,
    );
    _mjai = ruleset.isJapanese && _playedSeats.any(_canPlayMortal)
        ? MjaiRecorder(round, kyoku: (_roundNumber % _handsPerWind) + 1)
        : null;
    _discardSerial = 0;
    _justCalled = null;
    _lastDiscardSeat = null;
    _lastDiscardTsumogiri = false;
    _roundId = newUuid();
    _tel?.roundStart(
      matchId: _matchId,
      roundId: _roundId,
      roundIndex: _roundNumber,
      roundWind: _roundWind.name,
      handNumber: _handNumber,
      dealerSeat: _dealer,
      honba: _honba,
      riichiSticks: _riichiSticks,
    );
  }

  Future<void> _run() async {
    while (!_ended) {
      if (round.finished) {
        await _handleRoundEnd();
        continue;
      }
      switch (round.phase) {
        case RoundPhase.callOffer:
          await _resolveCallPhase();
        case RoundPhase.discarding:
          await _discardingPhase();
        case RoundPhase.choosingVoidSuit:
          await _voidSuitPhase();
        case RoundPhase.drawing:
        case RoundPhase.finished:
          // Round transitions synchronously out of `drawing` inside its own
          // draw methods; this is only ever a transient value between two
          // Round calls, never a state the loop should sit in.
          break;
      }
    }
  }

  // --- Sichuan: naming the void suit ---------------------------------------

  /// Every seat names the suit it gives up before anyone draws. Bots do so at
  /// once; the humans answer together, each under the turn clock, and a seat
  /// that runs out of time gets the suit a bot would pick (and a strike, as
  /// for a missed discard). The hand begins when the last seat has named one.
  Future<void> _voidSuitPhase() async {
    for (var seat = 0; seat < 4; seat++) {
      if (isBotControlled(seat) && !round.hasDeclaredVoidSuit(seat)) {
        round.declareVoidSuit(seat, round.suggestVoidSuit(seat));
      }
    }
    if (!round.awaitingVoidSuit) {
      _broadcastState();
      return;
    }
    // Shown to the humans as the clock on the suit prompt.
    final deadline = DateTime.now().add(_turnTimeout);
    _actionDeadline = deadline;
    final answers = Future.wait([
      for (var seat = 0; seat < 4; seat++)
        if (!round.hasDeclaredVoidSuit(seat)) _awaitVoidSuit(seat, deadline),
    ]);
    _broadcastState();
    await answers;
    _actionDeadline = null;
  }

  /// One human seat's void-suit answer. Applies it and tells the table, so the
  /// others see who is still choosing.
  Future<void> _awaitVoidSuit(int seat, DateTime deadline) async {
    var retry = false;
    while (true) {
      final left = deadline.difference(DateTime.now());
      final answer =
          _awaitHumanAction(seat, left.isNegative ? Duration.zero : left);
      if (retry) _sendStateTo(seat);
      final action = await answer;
      if (_ended || !round.awaitingVoidSuit || round.hasDeclaredVoidSuit(seat)) {
        return;
      }
      if (action == null) {
        round.declareVoidSuit(seat, round.suggestVoidSuit(seat));
        if (!isBotControlled(seat)) _strike(seat);
        _broadcastState();
        return;
      }
      final suit = action['suit'];
      if (action['kind'] == 'void_suit' && suit is int && suit >= 0 && suit < 3) {
        round.declareVoidSuit(seat, suit);
        _timeoutStrikes[seat] = 0;
        _broadcastState();
        return;
      }
      _rejectAction(seat, action, 'illegal_action', 'name a suit: 0, 1 or 2');
      retry = true;
    }
  }

  // --- turn phase --------------------------------------------------------

  Future<void> _discardingPhase() async {
    final seat = round.turn;
    // A turn already shown running through a call window keeps the deadline
    // and start it was shown with.
    final carried = _nextTurnDeadline;
    final shownAt = _nextTurnShownAt;
    _nextTurnDeadline = null;
    _nextTurnShownAt = null;
    if (isBotControlled(seat)) {
      await _applyBotTurn(seat, shownAt: shownAt);
      return;
    }
    final deadline = carried ?? DateTime.now().add(_turnTimeout);
    while (true) {
      _actionDeadline = deadline;
      final left = deadline.difference(DateTime.now());
      final answer =
          _awaitHumanAction(seat, left.isNegative ? Duration.zero : left);
      _broadcastState();
      final action = await answer;
      if (_ended) return;
      _actionDeadline = null;
      if (action == null) {
        if (isBotControlled(seat)) return; // converted while waiting
        await _applyBotTurn(seat);
        _strike(seat);
        return;
      }
      if (_tryApplyHumanTurnAction(seat, action)) {
        _timeoutStrikes[seat] = 0;
        return;
      }
      _rejectAction(seat, action, 'illegal_action',
          'illegal action for the current turn');
    }
  }

  /// The permanent bot for an already-converted seat, or a fresh throwaway
  /// one for a single timed-out decision on an otherwise-human seat —
  /// `SimpleBot` is stateless across calls (it only ever reads `round`), so a
  /// one-off instance decides exactly as well as a persistent one would.
  SimpleBot _botFor(int seat) =>
      _bots[seat] ?? SimpleBot(_rng.nextInt(1 << 31));

  /// [_botTurnPace] up to about 2.8x (0.9–2.5 s in production).
  Duration _botPace() => _botTurnPace * (1 + 16 / 9 * _rng.nextDouble());

  /// [shownAt]: when this turn visibly began, if that was earlier than now
  /// (it ran through a call window); the pause only makes up the difference.
  Future<void> _applyBotTurn(int seat, {DateTime? shownAt}) async {
    // Right after this seat's call, its bubble is still up on every client.
    final forced = round.forcedRiichiDiscard(seat);
    final pace = _justCalled == seat && _afterCallPace > _botTurnPace
        ? _afterCallPace
        : forced != null ? _botTurnPace ~/ 3 : _botPace();
    _justCalled = null;
    shownAt ??= DateTime.now();
    final decision = forced != null ? BotTurn(discard: forced) : await _botTurn(seat);
    if (_ended) return;
    if (decision.tsumo) {
      round.declareTsumo(seat);
    } else if (decision.kyuushu) {
      round.declareKyuushu(seat); // Mortal aborts the hand rather than discard
    } else if (decision.kita) {
      round.declareKita(seat);
      _justCalled = seat; // its KITA bubble, before the replacement's discard
    } else if (decision.closedKan != null) {
      round.closedKan(seat, decision.closedKan!);
      _justCalled = seat; // its KAN bubble, before the replacement's discard
    } else if (decision.addedKan != null) {
      round.addKan(seat, decision.addedKan!);
      _justCalled = seat;
    } else {
      final tile = decision.discard ?? round.legalDiscards(seat).first;
      _noteDiscard(seat, tile);
      round.discard(seat, tile, declareRiichi: decision.riichi);
    }
    // Mortal's thinking time comes out of the pause, not on top of it.
    final wait = pace - DateTime.now().difference(shownAt);
    if (wait > Duration.zero) await Future.delayed(wait);
    _broadcastState();
  }

  // --- Saeko on Mortal -----------------------------------------------------

  /// Whether [seat] is meant to play on Mortal: every bot-filled seat in a
  /// riichi or sanma game, and a Saeko seat (or Nagomi's, four-player only)
  /// that a player has been converted out of. A seat a human lost to a
  /// timeout under any other character stays on [SimpleBot].
  bool _wantsMortal(int seat) {
    final s = room.seats[seat];
    if (s == null || !ruleset.isJapanese) return false;
    return s.filledByBot ||
        s.character == 'saeko' ||
        (!ruleset.isSanma && s.character == 'nagomi');
  }

  /// Whether [seat] plays Nagomi's fine-tuned model (the Phoenix-hanchan
  /// fine-tune of the 298k) rather than Saeko's Mortal: every four-player
  /// riichi seat but Saeko's, so the bot-filled seats beyond Saeko and Nagomi
  /// play it too. Sanma has no such model; everyone there is on its Mortal.
  bool _usesNagomiModel(int seat) =>
      !ruleset.isSanma && room.seats[seat]?.character != 'saeko';

  /// Whether [seat] wants Mortal and this server has the model for it.
  bool _canPlayMortal(int seat) =>
      _wantsMortal(seat) &&
      (_usesNagomiModel(seat)
          ? (_nagomiMortal != null || _mortal != null)
          : _mortal != null);

  /// Whether Mortal plays [seat] now: a bot seat that [_canPlayMortal]. A
  /// timed-out human's one-off move stays on [SimpleBot].
  bool _playsMortal(int seat) =>
      _mjai != null && _bots.containsKey(seat) && _canPlayMortal(seat);

  /// Brings [_mjai] up to date with the round. It must see every action
  /// separately to keep them in order, so this runs at every broadcast (each
  /// follows exactly one action) and before every question to Mortal.
  void _syncMjai() {
    try {
      _mjai?.sync();
    } catch (e) {
      // A recorder that can't follow the table would only feed Mortal a
      // wrong hand: Saeko finishes this one on SimpleBot instead.
      print('[mp] mjai recorder stopped: $e');
      _mjai = null;
    }
  }

  /// Mortal's reply read by [read], or [fallback]'s answer if Mortal fails
  /// or names a move this table doesn't offer. Saeko asks the server's Mortal;
  /// Nagomi asks her own first and then Saeko's.
  Future<T> _askMortal<T>(int seat, T Function(Map<String, Object?>) read,
      T Function() fallback) async {
    _syncMjai();
    final mjai = _mjai;
    if (mjai == null) return fallback();
    final nagomi = _usesNagomiModel(seat);
    final chain = <(String, MortalAsk)>[
      if (nagomi && _nagomiMortal != null) ('Nagomi', _nagomiMortal),
      if (_mortal != null) (nagomi ? "Nagomi (on Saeko's Mortal)" : 'Saeko', _mortal),
    ];
    for (final (name, ask) in chain) {
      try {
        return read(await ask(mjai.mjaiSeat(seat), List.of(mjai.events),
            hanchan: room.hanchan));
      } catch (e) {
        print('[mp] $name (Mortal) failed: $e');
      }
    }
    print('[mp] ${nagomi ? 'Nagomi' : 'Saeko'} fell back to SimpleBot');
    return fallback();
  }

  Future<BotTurn> _botTurn(int seat) async {
    BotTurn simple() => _botFor(seat).decideTurn(round, seat);
    if (!_playsMortal(seat)) return simple();
    return _askMortal(
        seat, (reply) => MortalMove.turn(reply, round, seat), simple);
  }

  /// [opt]'s bot answer; a chi names its run in `chiLow`.
  Future<({CallType call, TileType? chiLow})> _botCall(CallOption opt) async {
    ({CallType call, TileType? chiLow}) simple() => (
          call: _botFor(opt.seat)
              .decideCall(round, opt.seat, round.pendingDiscard!, opt.types),
          chiLow: null
        );
    if (!_playsMortal(opt.seat)) return simple();
    return _askMortal(opt.seat,
        (reply) => MortalMove.call(reply, round, opt.seat, opt.types), simple);
  }

  void _noteBotCall(int seat, ({CallType call, TileType? chiLow}) answer,
      Map<int, CallType> choices, Map<int, TileType> chiLow) {
    if (answer.call == CallType.none) return;
    choices[seat] = answer.call;
    if (answer.chiLow != null) chiLow[seat] = answer.chiLow!;
  }

  bool _tryApplyHumanTurnAction(int seat, Map<String, dynamic> action) {
    final kind = action['kind'] as String?;
    switch (kind) {
      case 'tsumo':
        if (round.turn != seat || !round.canTsumo(seat)) return false;
        round.declareTsumo(seat);
        _broadcastState();
        return true;
      case 'pass_flower_win':
        if (!round.canFlowerWin(seat)) return false;
        round.passFlowerWin(seat);
        _broadcastState();
        return true;
      case 'kyuushu':
        if (!round.canDeclareKyuushu(seat)) return false;
        round.declareKyuushu(seat);
        _broadcastState();
        return true;
      case 'kita':
        if (!round.canKita(seat)) return false;
        round.declareKita(seat);
        _broadcastState();
        return true;
      case 'closed_kan':
        {
          final type = _parseTileType(action['tileType']);
          if (type == null ||
              round.turn != seat ||
              round.phase != RoundPhase.discarding ||
              !round.closedKanTypes(seat).contains(type)) {
            return false;
          }
          round.closedKan(seat, type);
          _broadcastState();
          return true;
        }
      case 'added_kan':
        {
          final type = _parseTileType(action['tileType']);
          if (type == null ||
              round.turn != seat ||
              round.phase != RoundPhase.discarding ||
              !round.addedKanTypes(seat).contains(type)) {
            return false;
          }
          round.addKan(seat, type);
          _broadcastState();
          return true;
        }
      case 'discard':
        {
          if (round.finished ||
              round.turn != seat ||
              round.phase != RoundPhase.discarding) {
            return false;
          }
          final tileId = action['tileId'] as int?;
          final declareRiichi = action['riichi'] as bool? ?? false;
          if (declareRiichi && !round.canRiichi(seat)) return false;
          Tile? tile;
          for (final t in round.legalDiscards(seat)) {
            if (t.id == tileId) tile = t;
          }
          if (tile == null) return false;
          _noteDiscard(seat, tile);
          _tel?.humanDecision(
            matchId: _matchId,
            roundId: _roundId,
            actorSeat: seat,
            kind: 'discard',
            tile: tile.code,
          );
          round.discard(seat, tile, declareRiichi: declareRiichi);
          _broadcastState();
          return true;
        }
      default:
        return false;
    }
  }

  void _noteDiscard(int seat, Tile tile) {
    _lastDiscardSeat = seat;
    _lastDiscardTsumogiri = tile.id == round.seats[seat].drawn?.id;
    _discardSerial++;
  }

  // --- call phase ----------------------------------------------------------

  Future<void> _resolveCallPhase() async {
    final choices = <int, CallType>{};
    final chiLow = <int, TileType>{};
    final humanSeats = <int>[];
    // Bots answer while the humans think: Mortal may take a moment.
    final botAnswers = <int, Future<({CallType call, TileType? chiLow})>>{};
    for (final opt in round.callOptions) {
      if (isBotControlled(opt.seat)) {
        botAnswers[opt.seat] = _botCall(opt);
      } else {
        humanSeats.add(opt.seat);
      }
    }

    if (humanSeats.isNotEmpty) {
      // The seats with an offer get the call clock; everyone else sees the
      // next turn's clock start (see [_maskCallWindow]).
      final now = DateTime.now();
      _callDeadline = now.add(_callTimeout);
      _nextTurnDeadline = now.add(_turnTimeout);
      _nextTurnShownAt = now;
      final pendingAnswers = Future.wait([
        for (final seat in humanSeats) _awaitHumanAction(seat, _callTimeout)
      ]);
      _broadcastState();
      final answers = await pendingAnswers;
      _callDeadline = null;
      if (_ended) return;
      for (var i = 0; i < humanSeats.length; i++) {
        final seat = humanSeats[i];
        final action = answers[i];
        final opt = round.callOptions.where((o) => o.seat == seat).firstOrNull;
        if (opt == null)
          continue; // the option evaporated (e.g. a ron elsewhere)
        if (isBotControlled(seat)) {
          // Converted to a bot while this call was pending; let it answer.
          _noteBotCall(seat, await _botCall(opt), choices, chiLow);
          if (_ended) return;
          continue;
        }
        // Timed out while still human: the offer is passed, a ron included,
        // and it is no strike — a turn timeout still is.
        if (action == null) continue;
        _timeoutStrikes[seat] = 0;
        final kind = action['kind'] as String?;
        var called = false;
        if (kind == 'call') {
          final callType = _parseCallType(action['callType']);
          if (callType != null &&
              callType != CallType.none &&
              opt.types.contains(callType)) {
            choices[seat] = callType;
            called = true;
            if (callType == CallType.chi) {
              final low = _parseTileType(action['chiLow']);
              if (low != null) chiLow[seat] = low;
            }
          }
        }
        // 'pass_call' (or any other/garbled message) leaves this seat passing.
        _tel?.humanDecision(
          matchId: _matchId,
          roundId: _roundId,
          actorSeat: seat,
          kind: called ? 'call' : 'pass',
          tile: round.pendingDiscard?.code,
        );
      }
    }

    for (final e in botAnswers.entries) {
      _noteBotCall(e.key, await e.value, choices, chiLow);
    }
    if (_ended) return;

    final meldCalls = {
      for (final e in choices.entries)
        if (e.value != CallType.ron) e.key: e.value
    };
    final ron = choices.values.contains(CallType.ron);
    // Any claim on the discard (chi / pon / kan / ron) waits until the tile
    // has been seen landing; a pass leaves the tile where it is.
    if (choices.isNotEmpty) {
      final wait =
          _callDiscardHold - DateTime.now().difference(_discardShownAt);
      if (wait > Duration.zero) await Future.delayed(wait);
      if (_ended) return;
    }

    round.resolveCalls(choices, chiLow: chiLow);
    // Only an unclaimed window leads into the turn that was shown starting;
    // a call (or the hand ending) gives whoever plays next a clock of their
    // own.
    if (choices.isNotEmpty || round.finished) {
      _nextTurnDeadline = null;
      _nextTurnShownAt = null;
    } else if (_nextTurnDeadline != null && !isBotControlled(round.turn)) {
      // Unclaimed: the turn shown starting carries straight on, clock and
      // all — no gap in it that a window, unlike a plain turn, would leave.
      _actionDeadline = _nextTurnDeadline;
    }
    // Whoever's call went through now has the turn; a bot holds its move
    // for the bubble (a human's turn is theirs to take).
    if (!ron &&
        round.phase == RoundPhase.discarding &&
        meldCalls.containsKey(round.turn) &&
        isBotControlled(round.turn)) {
      _justCalled = round.turn;
    }
    _broadcastState();
  }

  // --- round end / next hand -----------------------------------------------

  Future<void> _handleRoundEnd() async {
    final r = round.result!;
    // Nagashi remains a draw: dealer tenpai takes priority over its recipients.
    final isExhaustiveDraw = r.kind == RoundEndKind.exhaustiveDraw;
    // Sichuan names its next dealer itself (see `RoundResult.nextDealer`).
    final sichuanDealer = ruleset.isSichuan ? (r.nextDealer ?? _dealer) : null;
    // An abortive draw (e.g. kyuushu kyuuhai) is a void hand — the dealer
    // always repeats, whoever they are, no tenpai check involved.
    final dealerKept = ruleset.isSichuan
        ? sichuanDealer == _dealer
        : !ruleset.isMcr && (r.kind == RoundEndKind.abortiveDraw ||
        (isExhaustiveDraw
            // Every Chinese-style game repeats the dealer on a draw but
            // Fuzhou, where a drawn hand passes the deal.
            ? ((ruleset.isChineseStyle && !ruleset.isFuzhou) ||
                r.tenpaiAtDraw.contains(_dealer))
            : r.winners.contains(_dealer)));

    _tel?.roundEnd(
      matchId: _matchId,
      roundId: _roundId,
      endKind: r.kind.name,
      winners: r.winners,
      loser: r.loser,
      han: r.score?.han,
      fu: r.score?.fu,
      points: r.score?.points,
      yaku: [for (final y in r.score?.yaku ?? const []) y.name],
      pointDeltas: [for (var i = 0; i < 4; i++) r.pointDeltas[i] ?? 0],
      tenpaiAtDraw: r.tenpaiAtDraw,
      dealerKept: dealerKept,
    );

    _riichiSticks = round.riichiSticks;
    // Every Sichuan hand counts toward the game, whoever deals it.
    final rot = ruleset.isSichuan
        ? (dealer: sichuanDealer!, roundNumber: _roundNumber + 1, honba: 0)
        : _rotateAfterRound(
            exhaustiveDraw: isExhaustiveDraw,
            dealerKept: dealerKept,
            dealer: _dealer,
            roundNumber: _roundNumber,
            honba: _honba,
            ruleset: ruleset,
          );
    _dealer = rot.dealer;
    _roundNumber = rot.roundNumber;
    _honba = rot.honba;
    _points = [for (var i = 0; i < 4; i++) round.seats[i].points];

    final gameOver = ruleset.gameEndsAfterRound(
      fullGame: room.hanchan,
      roundNumber: _roundNumber,
      dealerKept: dealerKept,
      points: _points,
    );

    if (gameOver) {
      _broadcastRoundResult(gameOver: true);
      _endMatch('game_end');
      return;
    }

    final winners = r.winners.length;
    final reveal = winners == 0 ? Duration.zero : kCallPause + kWinScorePause;
    final reading = ScoreReading(
        _continueTimeout ?? kScorePageDelay * max(1, winners) + reveal,
        _scoreHoldLimit,
        _broadcastReading);
    _scoreReading = reading;
    _broadcastRoundResult(gameOver: false);
    await reading.done;
    _scoreReading = null;
    if (!_ended) _startRound();
  }

  void _broadcastReading() {
    final reading = _scoreReading;
    if (reading == null) return;
    for (final seat in _connectedHumans) {
      room.seats[seat]!.send?.call({
        'type': 'score_reading',
        'roundId': _roundId,
        'reading': reading.stateFor(seat),
      });
    }
  }

  /// A pure copy of `GameController.rotateAfterRound` — kept here rather than
  /// imported, since the client controller lives in a Flutter-dependent
  /// package this pure-Dart server cannot build against. See
  /// flutter_client/lib/game/game_controller.dart for the source of truth;
  /// keep the two in sync if the rule ever changes.
  static ({int dealer, int roundNumber, int honba}) _rotateAfterRound({
    required bool exhaustiveDraw,
    required bool dealerKept,
    required int dealer,
    required int roundNumber,
    required int honba,
    required Ruleset ruleset,
  }) {
    final next = ruleset.nextDealer(dealer);
    if (ruleset.isMcr) {
      return (dealer: next, roundNumber: roundNumber + 1, honba: 0);
    }
    // Fuzhou: the dealer keeps the deal by winning, each consecutive win
    // adding a point to their next hand; a non-dealer win or a draw passes it.
    if (ruleset.isTaiwanese || ruleset.isFuzhou) {
      final nextHonba = (dealerKept && !exhaustiveDraw) ? honba + 1 : 0;
      return dealerKept
          ? (dealer: dealer, roundNumber: roundNumber, honba: nextHonba)
          : (dealer: next, roundNumber: roundNumber + 1, honba: 0);
    }
    if (ruleset.isHongKong) {
      return dealerKept || exhaustiveDraw
          ? (dealer: dealer, roundNumber: roundNumber, honba: 0)
          : (dealer: next, roundNumber: roundNumber + 1, honba: 0);
    }
    final nextHonba = (exhaustiveDraw || dealerKept) ? honba + 1 : 0;
    if (dealerKept) {
      return (dealer: dealer, roundNumber: roundNumber, honba: nextHonba);
    }
    return (
      dealer: next,
      roundNumber: roundNumber + 1,
      honba: nextHonba,
    );
  }

  /// 1..4 standing per seat by final points (ties share the higher place) —
  /// the multiplayer analogue of `GameController._humanPlace`, computed for
  /// every seat at once rather than just the one human seat single-player
  /// has. Sanma's empty seat has no place: 0.
  List<int> _placesFromPoints(List<int> points) => [
        for (var seat = 0; seat < points.length; seat++)
          if (!ruleset.seatIsActive(seat))
            0
          else
            1 +
                [
                  for (final o in _playedSeats)
                    if (points[o] > points[seat]) o
                ].length,
      ];

  // --- network I/O ----------------------------------------------------------

  void _rejectAction(
      int seat, Map<String, dynamic> action, String code, String message) {
    room.seats[seat]?.send?.call({
      ...errorFrame(code, message),
      if (action['decisionId'] is int) 'decisionId': action['decisionId'],
    });
  }

  /// Called by the connection layer for every `{"type":"action",...}` and
  /// `{"type":"continue_round"}` message from an already-seated player.
  void handleMessage(int seat, Map<String, dynamic> message) {
    final type = message['type'] as String?;
    if (type == 'continue_round' || type == 'score_hold') {
      final reading = _scoreReading;
      if (reading == null || !_connectedHumans.contains(seat)) return;
      // Older clients only send an untagged Continue.
      if ((type == 'score_hold' || message.containsKey('roundId')) &&
          message['roundId'] != _roundId) return;
      if (type == 'continue_round') {
        reading.ready(seat, _connectedHumans);
      } else if (message['hold'] is bool) {
        reading.setHolding(seat, message['hold'] as bool);
      }
      return;
    }
    if (type == 'action') {
      final completer = _pending[seat];
      if (completer == null ||
          completer.isCompleted ||
          (message.containsKey('decisionId') &&
              (message['decisionId'] is! int ||
                  message['decisionId'] != _decisionIds[seat] ||
                  message['roundId'] != _roundId))) {
        _rejectAction(seat, message, 'no_action_expected',
            'no action expected right now');
        return;
      }
      completer.complete(Map<String, dynamic>.from(message));
      return;
    }
  }

  /// A seat's socket closed. Immediately resolves any decision it owes (so
  /// the table isn't stuck waiting the full turn timeout) and starts the
  /// reconnect grace period.
  void handleDisconnect(int seat) {
    _scoreReading?.disconnect(seat, _connectedHumans);
    final completer = _pending[seat];
    if (completer != null && !completer.isCompleted) completer.complete(null);
    _disconnectTimers[seat]?.cancel();
    _disconnectTimers[seat] =
        Timer(_disconnectGrace, () => _convertToBot(seat, 'disconnected'));
    room.broadcastRoomState();
  }

  /// A guest reconnected to a seat that hasn't been converted to a bot.
  /// Sends it caught up with the room roster and the live table state.
  void handleReconnect(int seat) {
    _disconnectTimers.remove(seat)?.cancel();
    _timeoutStrikes.remove(seat);
    _tel?.seatEvent(
      matchId: _matchId,
      actorSeat: seat,
      event: 'reconnected',
      guestId: room.seats[seat]?.guestId,
    );
    room.broadcastRoomState();
    _sendStateTo(seat);
  }

  void _strike(int seat) {
    final strikes = (_timeoutStrikes[seat] ?? 0) + 1;
    _timeoutStrikes[seat] = strikes;
    if (strikes >= 3) _convertToBot(seat, 'unresponsive');
  }

  void _convertToBot(int seat, String reason) {
    if (isBotControlled(seat)) return;
    _tel?.seatEvent(
      matchId: _matchId,
      actorSeat: seat,
      event: 'bot_takeover',
      guestId: room.seats[seat]?.guestId,
      reason: reason,
    );
    _bots[seat] = SimpleBot(_rng.nextInt(1 << 31));
    room.seats[seat]?.isBot = true;
    _disconnectTimers.remove(seat)?.cancel();
    final completer = _pending.remove(seat);
    if (completer != null && !completer.isCompleted) completer.complete(null);
    for (var i = 0; i < 4; i++) {
      room.seats[i]?.send
          ?.call({'type': 'bot_takeover', 'seat': seat, 'reason': reason});
    }
    room.broadcastRoomState();
    // With nobody left the bots play on, unwatched, for [_abandonGrace] so
    // whoever left by accident can still come back; after that the table
    // would only hold memory.
    if (!_ended && _abandonTimer == null && _allBots) {
      _abandonTimer = Timer(_abandonGrace, () {
        _abandonTimer = null;
        if (!_ended && _allBots) {
          _endMatch('abandoned');
        }
      });
    }
  }

  /// Every played seat is a bot: nobody is left at the table.
  bool get _allBots => _playedSeats.every((i) => room.seats[i]!.isBot);

  /// A human who was converted to a bot (see [_convertToBot]) came back:
  /// their seat is theirs again from the next decision on. The caller
  /// attaches the socket and then calls [handleReconnect].
  void reclaimSeat(int seat) {
    if (!isBotControlled(seat) || (room.seats[seat]?.filledByBot ?? true)) {
      return;
    }
    _bots.remove(seat);
    room.seats[seat]!.isBot = false;
    _abandonTimer?.cancel();
    _abandonTimer = null;
    _tel?.seatEvent(
      matchId: _matchId,
      actorSeat: seat,
      event: 'reclaimed',
      guestId: room.seats[seat]?.guestId,
    );
  }

  /// Stops the loop, reports the match's end, and frees the room.
  void _endMatch(String reason) {
    _ended = true;
    _scoreReading?.finish();
    _abandonTimer?.cancel();
    _abandonTimer = null;
    room.phase = RoomPhase.ended;
    final tel = _tel;
    if (tel != null) {
      tel.matchEnd(
        matchId: _matchId,
        reason: reason,
        finalPoints: _points,
        seatPlaces: _placesFromPoints(_points),
      );
      unawaited(tel.dispose());
    }
    room.onIdleEmpty?.call();
  }

  Future<Map<String, dynamic>?> _awaitHumanAction(
      int seat, Duration timeout) async {
    final completer = Completer<Map<String, dynamic>?>();
    _decisionIds[seat] = (_decisionIds[seat] ?? 0) + 1;
    _pending[seat] = completer;
    final timer = Timer(timeout, () {
      if (!completer.isCompleted) completer.complete(null);
    });
    try {
      return await completer.future;
    } finally {
      timer.cancel();
      if (identical(_pending[seat], completer)) _pending.remove(seat);
    }
  }

  void _broadcastState() {
    _syncMjai();
    if (_discardSerial != _shownSerial) {
      _shownSerial = _discardSerial;
      _discardShownAt = DateTime.now();
    }
    for (var i = 0; i < 4; i++) {
      _sendStateTo(i);
    }
  }

  void _sendStateTo(int seat) {
    final send = room.seats[seat]?.send;
    if (send == null) return;
    if (_scoreReading != null) {
      _sendRoundResult(seat, gameOver: false);
      return;
    }
    var snapshot = roundSnapshotToJson(round, reveal: (s) => s == seat);
    var deadline = _actionDeadline;
    if (round.phase == RoundPhase.callOffer && !round.finished) {
      if (round.callOptions.any((o) => o.seat == seat)) {
        deadline = _callDeadline;
      } else {
        final next = _nextToPlay;
        snapshot = _maskCallWindow(snapshot, viewer: seat, next: next);
        // A bot's turn never shows a clock.
        deadline = isBotControlled(next) ? null : _nextTurnDeadline;
      }
    }
    send({
      'type': 'state',
      'yourSeat': seat,
      'roundId': _roundId,
      'decisionId':
          _pending[seat]?.isCompleted == false ? _decisionIds[seat] : null,
      'gamePhase': 'playing',
      'handInWind': _handNumber,
      'tablePoints': _points,
      'discardSerial': _discardSerial,
      'lastDiscardSeat': _lastDiscardSeat,
      'lastDiscardTsumogiri': _lastDiscardTsumogiri,
      'turnDeadlineMs': deadline?.millisecondsSinceEpoch,
      'round': snapshot,
    });
  }

  /// Who plays once the open call window closes unclaimed: the discarder's
  /// next seat still in the hand — or, for a kan nobody robbed, the kan's own
  /// seat.
  int get _nextToPlay {
    // A kan nobody robs, or a kita nobody rons, goes on with the same seat.
    if (round.chankanPending || round.kitaPending) return round.turn;
    var next = ruleset.nextSeat(round.pendingDiscardSeat);
    // Sichuan: a seat that has gone out never plays again. The discarder is
    // still in, so this ends.
    while (ruleset.isSichuan && round.seats[next].out) {
      next = ruleset.nextSeat(next);
    }
    return next;
  }

  /// What a seat with no offer of its own is shown while others answer one:
  /// the next player's turn already under way, exactly as it looks when
  /// nobody can call (drawn tile, wall count and all) — so the wait reads as
  /// that player thinking, never as somebody, let alone who, weighing a
  /// call. The next player is shown their own turn waiting on its draw, since
  /// their real hand can't show a tile they don't have yet.
  static Map<String, dynamic> _maskCallWindow(Map<String, dynamic> snapshot,
      {required int viewer, required int next}) {
    final masked = Map<String, dynamic>.from(snapshot)
      ..['turn'] = next
      ..['pendingDiscard'] = null
      ..['pendingDiscardSeat'] = null
      ..['callOptions'] = const <Object>[];
    if (viewer == next) {
      masked['phase'] = RoundPhase.drawing.name;
      return masked;
    }
    masked['phase'] = RoundPhase.discarding.name;
    final wall = snapshot['wallRemaining'] as int;
    if (wall > 0) {
      masked['wallRemaining'] = wall - 1;
      masked['seats'] = [
        for (final s in (snapshot['seats'] as List).cast<Map<String, dynamic>>())
          s['seat'] == next
              ? {
                  ...s,
                  'handCount': (s['handCount'] as int) + 1,
                  'hasDrawn': true,
                }
              : s,
      ];
    }
    return masked;
  }

  void _broadcastRoundResult({required bool gameOver}) {
    for (final seat in _playedSeats) {
      _sendRoundResult(seat, gameOver: gameOver);
    }
  }

  void _sendRoundResult(int seat, {required bool gameOver}) {
    room.seats[seat]?.send?.call({
      'type': 'round_result',
      'yourSeat': seat,
      'roundId': _roundId,
      if (_scoreReading != null) 'reading': _scoreReading!.stateFor(seat),
      'gamePhase': gameOver ? 'gameEnd' : 'roundEnd',
      'handInWind': _handNumber,
      'tablePoints': _points,
      'discardSerial': _discardSerial,
      'lastDiscardSeat': _lastDiscardSeat,
      'lastDiscardTsumogiri': _lastDiscardTsumogiri,
      'round': roundSnapshotToJson(round, reveal: (s) => true),
    });
  }

  TileType? _parseTileType(dynamic v) {
    if (v is! String) return null;
    for (final t in TileType.values) {
      if (t.name == v) return t;
    }
    return null;
  }

  CallType? _parseCallType(dynamic v) {
    if (v is! String) return null;
    for (final t in CallType.values) {
      if (t.name == v) return t;
    }
    return null;
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
