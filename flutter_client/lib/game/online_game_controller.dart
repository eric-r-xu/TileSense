/// Drives an online multiplayer game: owns the [MpClient] connection, mirrors
/// whatever redacted [Round] snapshot the server last sent (see
/// `package:mahjong_core/protocol.dart`), and turns every human-input method
/// into an outgoing network message instead of a local mutation — the server
/// is the sole source of truth. Implements the same [TableGameHost] surface
/// [GameController] does so the existing table/hand/scoring widgets need no
/// changes to render an online game.
library;

import 'dart:async';
import 'dart:collection';
import 'dart:math';

import 'package:flutter/foundation.dart';

import 'package:mahjong_core/game_timing.dart';
import 'package:mahjong_core/mahjong_core.dart';

import '../logic/auto_dials.dart';
import '../logic/efficiency_engine.dart';
import '../logic/fuzhou_guide.dart';
import '../logic/sichuan_guide.dart';
import '../logic/sichuan_value.dart';
import '../net/guest_identity.dart';
import '../net/mp_client.dart';
import 'call_callout.dart';
import 'game_controller.dart'
    show kAutoWinDelay, kHumanSeat, riichiAutoDiscardDelay;
import '../l10n/l10n.dart' show currentL10n;
import 'guide_host.dart';
import 'mortal_advisor.dart' show MortalAdvice;
import 'sfx.dart';
import 'sichuan_announce.dart';

/// How long each player gets per turn and per call offer, picked by the host
/// as one setting when the room is created. A call is a quick yes/no the whole
/// table waits on, so its clock is about a third of a discard's. Every turn's
/// clock is [turnSeconds] — the discard time with the call time folded in —
/// since a call window is shown as the next turn already running (see the
/// server's `TableLoop._maskCallWindow`). The server validates each number on
/// its own (see `Room.discardChoices` / `Room.callChoices`), so these pairs
/// must stay within those lists.
/// Its name on screen is `paceFast` / `paceStandard` / `paceRelaxed`.
enum TimerPace {
  fast(15, 5),
  standard(30, 10),
  relaxed(60, 20);

  const TimerPace(this.discardSeconds, this.callSeconds);

  final int discardSeconds;
  final int callSeconds;

  /// The clock every turn shows.
  int get turnSeconds => discardSeconds + callSeconds;
}

/// The room's own lifecycle, as the server reports it — separate from
/// [GamePhase], which only exists once a game is actually being played.
enum RoomLifecycle { lobby, playing, ended }

/// One seat's roster entry for the lobby / seating UI.
class LobbySeat {
  const LobbySeat({
    required this.seat,
    required this.name,
    required this.character,
    required this.isBot,
    required this.isHost,
    required this.connected,
    this.inactive = false,
  });

  factory LobbySeat.fromJson(Map<String, dynamic> json) => LobbySeat(
        seat: json['seat'] as int,
        name: json['name'] as String?,
        character: _parseCharacter(json['character'] as String?),
        isBot: json['isBot'] as bool? ?? false,
        isHost: json['isHost'] as bool? ?? false,
        connected: json['connected'] as bool? ?? false,
        inactive: json['inactive'] as bool? ?? false,
      );

  final int seat;
  final String? name;

  /// The server's pick for this seat — see `Room.resolveCharacter` on the
  /// multiplayer server. Null only for a still-empty seat.
  final Character? character;
  final bool isBot;
  final bool isHost;
  final bool connected;

  /// Sanma's seat across: not a seat at all, since three play.
  final bool inactive;

  bool get isOpen => name == null && !isBot && !inactive;
}

Character? _parseCharacter(String? name) {
  if (name == null) return null;
  for (final c in Character.values) {
    if (c.name == name) return c;
  }
  return null;
}

List<LobbySeat> _emptyLobby() => [
      for (var i = 0; i < 4; i++)
        LobbySeat(
          seat: i,
          name: null,
          character: null,
          isBot: false,
          isHost: i == 0,
          connected: false,
        ),
    ];

Round _placeholderRound() => Round.posed(
      dealer: 0,
      roundWind: Wind.east,
      wall: Wall.posed(remaining: 0, dora: const []),
      startingPoints: List.filled(4, 25000),
      ruleset: Ruleset.riichi,
    );

class OnlineGameController extends ChangeNotifier implements TableGameHost {
  OnlineGameController() : _identity = GuestIdentity.load() {
    round = _placeholderRound();
    _sub = _client.messages.listen(_onMessage);
  }

  final MpClient _client = MpClient();

  /// Sees every message this controller sends, before it goes out.
  @visibleForTesting
  void Function(Map<String, dynamic> message)? debugOnSend;

  void _send(Map<String, dynamic> message) {
    debugOnSend?.call(message);
    _client.send(message);
  }
  final GuestIdentity _identity;
  StreamSubscription<Map<String, dynamic>>? _sub;
  final _efficiency = EfficiencyEngine();

  String get displayName => _identity.name;
  void setDisplayName(String name) => _identity.saveName(name.trim());

  /// The persona picked on the lobby's character screen — sent with
  /// `create_room`/`join_room` as a request, not a guarantee: joining a room
  /// where that persona is already taken gets you whatever
  /// `Room.resolveCharacter` assigns instead, and `_applyRoomState`
  /// reconciles this back to match as soon as the room confirms it, so this
  /// never drifts from what you are actually seen as at the table.
  Character get myCharacter => _identity.character;
  void setMyCharacter(Character value) {
    _identity.saveCharacter(value);
    notifyListeners();
  }

  // --- lobby / room state -------------------------------------------------

  String roomCode = '';
  Ruleset ruleset = Ruleset.riichi;
  bool hanchan = true;

  /// Hong Kong only: the fewest faan a hand needs to win, chosen by the host
  /// when the room is created and echoed back by the server.
  int minimumFaan = HongKongRules.defaultMinimumFaan;

  /// Taiwanese only: the fewest points (tai) a hand needs to win, chosen by
  /// the host when the room is created and echoed back by the server.
  int minimumPoints = TaiwaneseRules.defaultMinimumPoints;

  /// Seconds each player gets per turn, and to answer a call offer, chosen
  /// by the host as a [TimerPace] when the room is created and echoed back by
  /// the server.
  int discardSeconds = TimerPace.standard.discardSeconds;
  int callSeconds = TimerPace.standard.callSeconds;

  /// The clock every turn shows: see [TimerPace.turnSeconds].
  int get turnSeconds => discardSeconds + callSeconds;
  RoomLifecycle roomPhase = RoomLifecycle.lobby;
  int? mySeat;
  List<LobbySeat> lobbySeats = _emptyLobby();
  String? lastError;

  /// [lastError]'s stable code, for showing it in the player's language (see
  /// `AppLocalizations.errorText`); null from a server that sends none.
  String? lastErrorCode;
  int? lastBotTakeoverSeat;
  bool connectionLost = false;

  /// The game this device left while it was still going, once the server
  /// has confirmed it can be rejoined (see [checkRejoin]) — what the lobby's
  /// Rejoin banner offers. Null when there is nothing to rejoin.
  String? rejoinableCode;

  /// The room [rejoinRoom] is waiting to get back into, until the server
  /// answers with the room (success) or an error (the game is gone).
  String? _pendingRejoin;
  bool get rejoining => _pendingRejoin != null;

  bool get isHost =>
      mySeat != null && lobbySeats.any((s) => s.seat == mySeat && s.isHost);

  void createRoom({
    required Ruleset ruleset,
    required bool hanchan,
    TimerPace pace = TimerPace.standard,
    int minimumFaan = HongKongRules.defaultMinimumFaan,
    int minimumPoints = TaiwaneseRules.defaultMinimumPoints,
  }) {
    this.ruleset = ruleset;
    this.hanchan = hanchan;
    discardSeconds = pace.discardSeconds;
    callSeconds = pace.callSeconds;
    this.minimumFaan = minimumFaan;
    this.minimumPoints = minimumPoints;
    _send({
      'type': 'create_room',
      'guestId': _identity.guestId,
      'name': _effectiveName,
      'character': _identity.character.name,
      'ruleset': ruleset.name,
      'hanchan': hanchan,
      'discardSeconds': pace.discardSeconds,
      'callSeconds': pace.callSeconds,
      'minimumFaan': minimumFaan,
      'minimumPoints': minimumPoints,
    });
  }

  void joinRoom(String code) {
    _send({
      'type': 'join_room',
      'roomCode': code.trim().toUpperCase(),
      'guestId': _identity.guestId,
      'name': _effectiveName,
      'character': _identity.character.name,
    });
  }

  /// A blank name defaults to the chosen character's, not "Guest".
  String get _effectiveName => _identity.name.trim().isEmpty
      ? kCharacterName[_identity.character]!
      : _identity.name.trim();

  /// Asks the server whether the game this device was last seated in (see
  /// `GuestIdentity.activeRoomCode`) is still going; the answer sets
  /// [rejoinableCode].
  void checkRejoin() {
    final code = _identity.activeRoomCode;
    if (code == null) return;
    _send({
      'type': 'room_status',
      'roomCode': code,
      'guestId': _identity.guestId,
    });
  }

  /// Takes your seat back in a game you left while it was under way — the
  /// bot that played it in the meantime hands it back.
  void rejoinRoom(String code) {
    _pendingRejoin = code;
    rejoinableCode = null;
    _send({
      'type': 'reconnect',
      'roomCode': code,
      'guestId': _identity.guestId,
    });
    notifyListeners();
  }

  void startGame() {
    if (roomPhase == RoomLifecycle.lobby) _send({'type': 'start_game'});
  }

  void leaveRoom() {
    _send({'type': 'leave_room'});
    _clearReplay();
    roomCode = '';
    mySeat = null;
    roomPhase = RoomLifecycle.lobby;
    lobbySeats = _emptyLobby();
    _roundReady = false;
    round = _placeholderRound();
    _dealerRepeat = 0;
    _answeredDecision = null;
    _autoWonKey = null;
    _autoDiscardedTileId = null;
    _decision = null;
    _roundId = null;
    scoreReading = null;
    notifyListeners();
  }

  // --- table state (populated once the game starts) -----------------------

  bool _roundReady = false;

  @override
  late Round round;

  @override
  GamePhase phase = GamePhase.playing;

  /// Declare ron/tsumo automatically, [kAutoWinDelay] after one becomes
  /// legal — purely client-side, same as the riichi auto-discard: it just
  /// sends the action the button would have. See [_maybeAutoWin].
  @override
  bool autoWin = true;
  @override
  void setAutoWin(bool value) {
    if (autoWin == value) return;
    autoWin = value;
    if (!value) {
      _autoWinTimer?.cancel();
      _autoWonKey = null;
    }
    notifyListeners();
    if (value && _roundReady && !round.finished) _maybeAutoWin();
  }

  // Online play has no Auto-Play or guide choice, and no Mortal.
  @override
  AutoplayBrain get autoplayBrain => AutoplayBrain.tilesense;
  @override
  void setAutoplayBrain(AutoplayBrain value) {}
  @override
  bool get mortalAvailable => false;

  /// Pass meld-only calls automatically — purely client-side, like
  /// [autoWin]: it sends the pass the button would have. See [_maybeAutoPass].
  @override
  bool autoPass = false;
  @override
  void setAutoPass(bool value) {
    if (autoPass == value) return;
    autoPass = value;
    notifyListeners();
    if (value && _roundReady && !round.finished) _maybeAutoPass();
  }

  /// Returns true if it passed. Never passes an offer that includes a ron.
  bool _maybeAutoPass() {
    final opt = _humanCallOption;
    if (!autoPass || opt == null || opt.types.contains(CallType.ron)) {
      return false;
    }
    answerCall(CallType.none);
    return true;
  }

  /// Repeated snapshots of one decision share the same automatic win timer.
  Object? _autoWonKey;
  Timer? _autoWinTimer;

  /// Returns true if a win is on its way, so the caller skips auto-passing
  /// and auto-discarding. The win waits [kAutoWinDelay] — well inside the
  /// shortest call clock — and is only sent if it is still on offer then
  /// (a tap on the button may already have taken it).
  bool _maybeAutoWin() {
    if (!autoWin || !_canAnswer) return false;
    final opt = _humanCallOption;
    if (opt != null && opt.types.contains(CallType.ron)) {
      final serial = _discardSerial;
      return _armAutoWin(
        _decision!,
        stillOn: () {
          final o = _humanCallOption;
          return o != null &&
              o.types.contains(CallType.ron) &&
              _discardSerial == serial;
        },
        win: () => answerCall(CallType.ron),
      );
    }
    if (isHumanTurn && round.canTsumo(kHumanSeat)) {
      final drawnId = round.seats[kHumanSeat].drawn?.id;
      return _armAutoWin(
        _decision!,
        stillOn: () =>
            isHumanTurn &&
            round.seats[kHumanSeat].drawn?.id == drawnId &&
            round.canTsumo(kHumanSeat),
        win: humanTsumo,
      );
    }
    return false;
  }

  bool _armAutoWin(Object key,
      {required bool Function() stillOn, required void Function() win}) {
    if (_autoWonKey == key) return true;
    _autoWonKey = key;
    _autoWinTimer?.cancel();
    _autoWinTimer = Timer(kAutoWinDelay, () {
      if (autoWin &&
          _canAnswer &&
          _decision == key &&
          !round.finished &&
          stillOn()) {
        win();
      }
    });
    return true;
  }

  /// The drawn tile [_maybeAutoDiscardInRiichi] last armed for, so a repeat
  /// `state` broadcast for the same turn (e.g. after a reconnect) doesn't
  /// restart the pause or send the discard twice.
  int? _autoDiscardedTileId;
  Timer? _autoDiscardTimer;
  final _autoDiscardRng = Random();

  /// While locked into riichi, cut the drawn tile after a short random pause
  /// ([riichiAutoDiscardDelay]) — purely a client-side convenience: every
  /// later discard is already forced to be the drawn tile, so this just sends
  /// the discard the player had no choice over. Never fires with a self-kan
  /// or sanma's kita on offer (real decisions, left to the player) or a
  /// tsumo/flower win on offer (a win is never thrown away).
  void _maybeAutoDiscardInRiichi() {
    if (!isHumanTurn) return;
    final human = round.seats[kHumanSeat];
    if (!human.riichi) return;
    if (round.canTsumo(kHumanSeat) || round.canFlowerWin(kHumanSeat)) return;
    if (round.closedKanTypes(kHumanSeat).isNotEmpty) return;
    // A North drawn under riichi can be set aside as kita instead.
    if (round.canKita(kHumanSeat)) return;
    final drawn = human.drawn;
    if (drawn == null || drawn.id == _autoDiscardedTileId) return;
    _autoDiscardedTileId = drawn.id;
    _autoDiscardTimer?.cancel();
    _autoDiscardTimer = Timer(riichiAutoDiscardDelay(_autoDiscardRng), () {
      // A newer snapshot may have ended the turn meanwhile (a manual tap, a
      // server timeout): only discard if it is still this tile's turn.
      if (!isHumanTurn || round.seats[kHumanSeat].drawn?.id != drawn.id) {
        return;
      }
      humanDiscard(drawn);
    });
  }

  List<int> _tablePoints = List.filled(4, 0);
  @override
  List<int> get tablePoints => _tablePoints;

  int _handInWind = 1;
  @override
  int get handInWind => _handInWind;

  @override
  int get honba => _roundReady ? round.honba : 0;

  /// The server never sends this separately — honba is always 0 under Hong
  /// Kong, so it can't carry a dealer-repeat count the way riichi's does.
  /// Instead this is derived locally: [_applyRoundSnapshot] bumps it exactly
  /// once, on the first snapshot of a freshly dealt hand, by checking whether
  /// that hand's dealer is the same seat as the one that just finished.
  int _dealerRepeat = 0;
  @override
  int get dealerRepeat => _roundReady ? _dealerRepeat : 0;

  int _discardSerial = 0;
  @override
  int get discardSerial => _discardSerial;

  int? _lastDiscardSeat;
  @override
  int? get lastDiscardSeat => _lastDiscardSeat;

  bool _lastDiscardTsumogiri = false;
  @override
  bool get lastDiscardTsumogiri => _lastDiscardTsumogiri;

  int? _turnDeadlineMs;
  @override
  int? get turnDeadlineMs => _turnDeadlineMs;

  /// The server runs the call clock and shares it as `turnDeadlineMs` while a
  /// call is pending; an older server sends null there, which just hides it.
  @override
  int? get callDeadlineMs => awaitingHumanCall ? _turnDeadlineMs : null;

  /// Online play cannot pause three other humans.
  @override
  bool get paused => false;

  // The dials follow the game as in `GameController`, points early and
  // placement in the final hands, until one is set by hand. Strategy stays
  // on Points: Placement isn't wired up for online play (see [strategy]).
  bool dialsAuto = true;

  int get _handsLeft {
    // Sichuan has no round wind: its hands are simply numbered.
    final played = round.ruleset.isSichuan
        ? _handInWind - 1
        : (round.ruleset.isRiichi
                ? round.roundWind.index * 4
                : (round.roundWind == Wind.east ? 0 : 4)) +
            _handInWind -
            1;
    return max(1, ruleset.handsPerGame(fullGame: hanchan) - played);
  }

  AutoDials get _autoDials {
    final d = autoDials(ruleset,
        minimumPoints: minimumPoints, handsLeft: _handsLeft);
    return (style: d.style, focus: d.focus, strategy: Strategy.points);
  }

  void _pinDials() {
    if (!dialsAuto) return;
    final d = _autoDials;
    _playStyle = d.style;
    _handFocus = d.focus;
    _strategy = d.strategy;
    dialsAuto = false;
  }

  PlayStyle _playStyle = kDefaultPlayStyle;
  @override
  PlayStyle get playStyle => dialsAuto ? _autoDials.style : _playStyle;
  set playStyle(PlayStyle value) {
    _pinDials();
    _playStyle = value;
  }

  @override
  void setPlayStyle(PlayStyle value) {
    if (playStyle == value) return;
    playStyle = value;
    _refreshReport();
    notifyListeners();
  }

  HandFocus _handFocus = kDefaultHandFocus;
  @override
  HandFocus get handFocus => dialsAuto ? _autoDials.focus : _handFocus;
  set handFocus(HandFocus value) {
    _pinDials();
    _handFocus = value;
  }

  @override
  void setHandFocus(HandFocus value) {
    if (handFocus == value) return;
    handFocus = value;
    _refreshReport();
    notifyListeners();
  }

  // Placement isn't wired up for online play yet — same as Hong Kong — so
  // this satisfies [GuideHost] but stays pinned to the reference model.
  Strategy _strategy = kDefaultStrategy;
  @override
  Strategy get strategy => dialsAuto ? _autoDials.strategy : _strategy;
  set strategy(Strategy value) {
    _pinDials();
    _strategy = value;
  }

  @override
  void setStrategy(Strategy value) {
    if (strategy == value) return;
    strategy = value;
    _refreshReport();
    notifyListeners();
  }

  @override
  EfficiencyReport report = EfficiencyReport.waiting();

  CallOption? _humanCallOption;
  @override
  MortalAdvice? get mortalAdvice => null; // offline games only

  @override
  bool get awaitingHumanCall => _humanCallOption != null;
  @override
  CallOption? get humanCallOption => _humanCallOption;
  CallAdvice? _humanCallAdvice;

  @override
  bool get soundOn => Sfx.i.enabled;
  @override
  void setSoundOn(bool value) {
    if (Sfx.i.enabled == value) return;
    Sfx.i.enabled = value;
    if (value) Sfx.i.unlock();
    if (value) _preloadTableVoices();
    notifyListeners();
  }

  // --- server -> client -----------------------------------------------------

  void _preloadTableVoices() {
    if (soundOn) {
      unawaited(Sfx.i.preload(
          characters:
              lobbySeats.map((s) => s.character).whereType<Character>()));
    }
  }

  void _onMessage(Map<String, dynamic> msg) {
    switch (msg['type'] as String?) {
      case 'room_state':
        _applyRoomState(msg);
      case 'state':
      case 'score_reading':
        _enqueueSnapshot(msg, isResult: false);
      case 'round_result':
        _enqueueSnapshot(msg, isResult: true);
      case 'error':
        // A server from before `room_status` existed can't say whether a
        // game is still on. Nothing to show: the lobby just offers no Rejoin
        // banner, and the main menu's Rejoin still tries the game directly.
        if (msg['message'] == 'unknown message type: room_status') return;
        // A rejection for an expired decision must not undo a later discard.
        if (msg['decisionId'] != null && msg['decisionId'] != _decisionId) {
          return;
        }
        lastError = msg['message'] as String?;
        lastErrorCode = msg['code'] as String?;
        // The server turned down the discard already shown as made: put the
        // table back the way the server last described it.
        if (lastErrorCode != 'no_action_expected' && _decisionId == null) {
          _answeredDecision = null;
          if (_roundReady) _updateCallState();
        }
        final last = _lastSnapshot;
        if (_predictedSerial != null && last != null) {
          _applyRoundSnapshot(last, isResult: false);
        }
        if (_pendingRejoin != null) {
          // The only errors a rejoin gets mean that game can't be rejoined.
          _pendingRejoin = null;
          _identity.saveActiveRoom(null);
          lastError = 'That game has ended';
          lastErrorCode = 'game_ended';
        }
        notifyListeners();
      case 'room_status':
        final code = msg['roomCode'] as String?;
        if (code != null && code == _identity.activeRoomCode) {
          if (msg['rejoinable'] == true) {
            rejoinableCode = code;
          } else {
            rejoinableCode = null;
            _identity.saveActiveRoom(null);
          }
          notifyListeners();
        }
      case 'bot_takeover':
        // The server reports its own absolute seat here, but every seat this
        // controller otherwise exposes to the UI (seatLabel/characterForSeat,
        // and everything read off `round`) is local — convert so callers
        // don't need their own special case for this one field.
        final serverSeat = msg['seat'] as int?;
        lastBotTakeoverSeat = serverSeat == null
            ? null
            : ruleset.relativeSeat(serverSeat, mySeat ?? 0);
        notifyListeners();
      case 'player_disconnected':
      case 'player_reconnected':
        notifyListeners();
      case '_connection_lost':
        connectionLost = true;
        _decision = null;
        _humanCallOption = null;
        _autoWinTimer?.cancel();
        _autoDiscardTimer?.cancel();
        notifyListeners();
      case '_reconnected':
        connectionLost = false;
        // The server resends the whole table on reconnect; anything still
        // queued from before the drop is stale.
        _clearReplay();
        _sentReady = false;
        _answeredDecision = null;
        _autoWonKey = null;
        _autoDiscardedTileId = null;
        if (roomCode.isNotEmpty) {
          _send({
            'type': 'reconnect',
            'roomCode': roomCode,
            'guestId': _identity.guestId,
          });
        }
        notifyListeners();
    }
  }

  void _applyRoomState(Map<String, dynamic> msg) {
    roomCode = msg['code'] as String;
    ruleset = Ruleset.values.byName(msg['ruleset'] as String);
    hanchan = msg['hanchan'] as bool;
    // `timerSeconds` / `callBufferSeconds`: a server from before the
    // separate call clock.
    discardSeconds = msg['discardSeconds'] as int? ??
        msg['timerSeconds'] as int? ??
        TimerPace.standard.discardSeconds;
    callSeconds = msg['callSeconds'] as int? ??
        msg['callBufferSeconds'] as int? ??
        TimerPace.standard.callSeconds;
    minimumFaan = HongKongRules.normalizeMinimumFaan(msg['minimumFaan']);
    minimumPoints =
        TaiwaneseRules.normalizeMinimumPoints(msg['minimumPoints']);
    roomPhase = RoomLifecycle.values.byName(msg['phase'] as String);
    _pendingRejoin = null;
    // Remembered while the game is on, so leaving it by accident can be
    // undone from the main menu or the lobby; forgotten once it is over.
    if (roomPhase == RoomLifecycle.playing) {
      rejoinableCode = null;
      _identity.saveActiveRoom(roomCode);
    } else if (roomPhase == RoomLifecycle.ended) {
      _identity.saveActiveRoom(null);
    }
    final yourSeat = msg['yourSeat'] as int?;
    if (yourSeat != null) mySeat = yourSeat;
    lobbySeats = [
      for (final s in msg['seats'] as List)
        LobbySeat.fromJson(s as Map<String, dynamic>)
    ];
    _preloadTableVoices();
    // `Room.resolveCharacter` silently substitutes a different persona when
    // the one requested is already taken by an earlier seat in this room
    // (e.g. two guests both defaulting to the same cached pick). Without
    // this, `myCharacter` — and so the lobby's own "you are ___" picker —
    // kept showing the request instead of what was actually assigned, while
    // every other seat's roster row (and the table, once the game starts)
    // correctly showed the server's real pick: a visible mismatch between
    // what you picked and what you're actually playing as.
    if (mySeat != null) {
      final mine = lobbySeats.where((s) => s.seat == mySeat);
      final assigned = mine.isEmpty ? null : mine.first.character;
      if (assigned != null && assigned != _identity.character) {
        _identity.saveCharacter(assigned);
      }
    }
    notifyListeners();
  }

  void _applyRoundSnapshot(Map<String, dynamic> msg, {required bool isResult}) {
    // The server's word replaces any discard shown ahead of it.
    _predictedSerial = null;
    if (!isResult) _lastSnapshot = msg;
    final seat = msg['yourSeat'] as int;
    final previousRound = _roundReady ? round : null;
    mySeat = seat;
    if (msg['roundId'] != _roundId || !isResult) _sentReady = false;
    _roundId = msg['roundId'] as String?;
    _readScoreClock(msg['reading'] as Map<String, dynamic>?);
    phase = GamePhase.values.byName(msg['gamePhase'] as String);
    if (phase == GamePhase.gameEnd) _identity.saveActiveRoom(null);
    _tablePoints = localTablePoints(
        List<int>.from(msg['tablePoints'] as List), seat,
        ruleset: Ruleset.values.byName(
            (msg['round'] as Map<String, dynamic>)['ruleset'] as String));
    _handInWind = msg['handInWind'] as int;
    _discardSerial = msg['discardSerial'] as int;
    _lastDiscardSeat = msg['lastDiscardSeat'] as int?;
    _lastDiscardTsumogiri = msg['lastDiscardTsumogiri'] as bool;
    _turnDeadlineMs = msg['turnDeadlineMs'] as int?;
    round = buildRoundFromSnapshot(msg['round'] as Map<String, dynamic>,
        mySeat: seat);
    // A freshly dealt hand always follows the previous one's finished
    // snapshot; the dealer only ever stays on the same seat when they kept
    // it (see GameController.rotateAfterRound), so that's a safe stand-in
    // for the "dealerKept" flag the server doesn't send over the wire.
    if (previousRound != null &&
        previousRound.phase == RoundPhase.finished &&
        round.phase != RoundPhase.finished) {
      _dealerRepeat =
          round.dealer == previousRound.dealer ? _dealerRepeat + 1 : 0;
      _answeredDecision = null;
      _autoWonKey = null;
      _autoDiscardedTileId = null;
    }
    _decisionId = msg['decisionId'] as int?;
    final mine = round.seats[kHumanSeat];
    _decision = msg.containsKey('decisionId')
        ? (_decisionId == null ? null : (msg['roundId'], _decisionId))
        : (
            _handInWind,
            round.roundWind,
            round.honba,
            _discardSerial,
            round.phase,
            round.turn,
            mine.drawn?.id,
            round.pendingDiscard?.id,
            round.canFlowerWin(kHumanSeat)
          );
    _roundReady = true;
    _updateCallState();
    _refreshReport();
    if (round.ruleset.isSichuan) {
      _announceSichuanHu(msg['round'] as Map<String, dynamic>, seat,
          catchUp: previousRound == null);
    }
    if (isResult) {
      _playRoundEndSfx();
    } else {
      _playTurnSfx();
      _playCallSfx(previousRound);
      if (!_maybeAutoWin() && !_maybeAutoPass()) _maybeAutoDiscardInRiichi();
    }
    notifyListeners();
  }

  /// Chi/pon/kan have no signal of their own on the wire — unlike a discard
  /// (`discardSerial`/`lastDiscardSeat`), the protocol never says "seat N
  /// just called". Detected instead the same way a reconnecting client would
  /// have to: any seat whose meld count grew between the last snapshot and
  /// this one just completed a call, and the new meld's own kind says which.
  /// `previousRound` is null on the very first snapshot, when every seat is
  /// still empty-handed and nothing has been called yet.
  void _playCallSfx(Round? previousRound) =>
      playCallVoice(previousRound, round, characterForSeat);

  /// Plays the call blip and the caller's spoken line for every seat that
  /// just completed a chi/pon/kan or just declared riichi (riichi has no
  /// meld, so it is spotted by the flag flipping on instead), same as
  /// `GameController`'s handling of a bot's own riichi. A static function
  /// taking [characterForSeat] as a parameter, so it is unit-testable
  /// without a live connection, same as [playRoundEndVoice].
  @visibleForTesting
  static void playCallVoice(
    Round? previousRound,
    Round round,
    Character Function(int seat) characterForSeat,
  ) {
    for (var s = 0; s < 4; s++) {
      if (previousRound != null &&
          !previousRound.seats[s].riichi &&
          round.seats[s].riichi) {
        Sfx.i.play(SfxKind.riichi);
        Sfx.i.voice(VoiceKind.riichi, character: characterForSeat(s));
        CallCallout.i.show(s, 'RIICHI');
      }
      final kind = newMeldKind(previousRound, round, s);
      if (kind == null) continue;
      Sfx.i.play(kind);
      final vk = switch (kind) {
        SfxKind.chi => VoiceKind.chi,
        SfxKind.pon => VoiceKind.pon,
        SfxKind.kan => VoiceKind.kan,
        _ => null, // unreachable: newMeldKind only ever returns these three
      };
      if (vk != null) {
        Sfx.i.voice(vk, character: characterForSeat(s));
        CallCallout.i.show(s, vk.name);
      }
    }
  }

  /// The kind of sfx a newly-completed call at [seat] should play, comparing
  /// [round]'s meld count there against [previousRound]'s — or null if
  /// nothing new was called. Pulled out of [_playCallSfx] as a pure function
  /// so the detection itself is unit-testable without a live connection
  /// (`OnlineGameController` always opens a real [MpClient] in its
  /// constructor, so the class itself cannot be instantiated in a test).
  @visibleForTesting
  static SfxKind? newMeldKind(Round? previousRound, Round round, int seat) {
    final before = previousRound?.seats[seat].melds.length ?? 0;
    final after = round.seats[seat].melds.length;
    if (after <= before) {
      // An added kan (shouminkan) upgrades an existing pon in place, so the
      // meld count stays put — spot it by the kan count going up instead.
      int kans(Round? r) =>
          r?.seats[seat].melds.where((m) => m.kind == MeldKind.kan).length ?? 0;
      return kans(round) > kans(previousRound) ? SfxKind.kan : null;
    }
    return switch (round.seats[seat].melds.last.kind) {
      MeldKind.sequence => SfxKind.chi,
      MeldKind.triplet => SfxKind.pon,
      MeldKind.kan => SfxKind.kan,
      MeldKind.pair => SfxKind.pon, // unreachable: pairs are never exposed
    };
  }

  void _updateCallState() {
    final mine = round.callOptions.where((o) => o.seat == kHumanSeat);
    if (!_canAnswer || mine.isEmpty) {
      _humanCallOption = null;
      _humanCallAdvice = null;
      return;
    }
    final opt = mine.first;
    _humanCallOption = opt;
    _humanCallAdvice = _guidedCallAdvice(opt);
  }

  // New servers identify the outstanding decision for this seat. Older
  // servers repeat snapshots too, so identify their offers by the table state.
  Object? _decision;
  Object? _answeredDecision;
  int? _decisionId;
  String? _roundId;
  ScoreReadingState? scoreReading;
  bool _sentReady = false;

  void _readScoreClock(Map<String, dynamic>? data) {
    scoreReading = data == null
        ? null
        : (
            ready: data['ready'] == true || _sentReady,
            paused: data['paused'] == true,
            holding: data['holding'] == true,
            holdLeft: Duration(milliseconds: data['holdMs'] as int),
            readingLeft: Duration(milliseconds: data['readingMs'] as int),
            receivedAt: DateTime.now(),
          );
  }

  void setScoreHold(bool hold) {
    final clock = scoreReading;
    if (connectionLost ||
        phase != GamePhase.roundEnd ||
        clock == null ||
        clock.ready ||
        _sentReady ||
        clock.holding == hold) {
      return;
    }
    // Freeze the local timer on the tap as well. A tick while Pause is in
    // flight must never submit Ready and cancel the hold on the server.
    if (hold && clock.holdLeft > Duration.zero) {
      scoreReading = (
        ready: false,
        holding: true,
        paused: true,
        holdLeft: clock.holdLeft,
        readingLeft: clock.readingLeft,
        receivedAt: DateTime.now()
      );
      notifyListeners();
    }
    _send({'type': 'score_hold', 'roundId': _roundId, 'hold': hold});
  }

  bool get _canAnswer =>
      !connectionLost && _decision != null && _decision != _answeredDecision;

  void _submitAction(Map<String, dynamic> action) {
    if (!_canAnswer) return;
    _answeredDecision = _decision;
    _humanCallOption = null;
    _humanCallAdvice = null;
    _autoWinTimer?.cancel();
    _autoDiscardTimer?.cancel();
    _send({
      ...action,
      if (_decisionId != null) ...{
        'decisionId': _decisionId,
        'roundId': _roundId
      }
    });
    notifyListeners();
  }

  // --- human input: every action is a network message, never a local
  // mutation of [round] — the next `state`/`round_result` broadcast is the
  // only thing that ever changes it. ------------------------------------

  @override
  void humanDiscard(Tile tile, {bool declareRiichi = false}) {
    if (!_canAnswer ||
        !_roundReady ||
        round.finished ||
        round.turn != kHumanSeat ||
        round.phase != RoundPhase.discarding) {
      return;
    }
    // Match the server's Japanese call and Sichuan void-suit restrictions.
    if ((round.ruleset.isJapanese || round.ruleset.isSichuan) &&
        !round.legalDiscards(kHumanSeat).contains(tile)) {
      return;
    }
    _submitAction({
      'type': 'action',
      'kind': 'discard',
      'tileId': tile.id,
      'riichi': declareRiichi,
    });
    _predictDiscard(tile, declareRiichi: declareRiichi);
  }

  // --- smoothing over the network ------------------------------------------
  //
  // Your own discard is shown the moment you make it, not a round trip
  // later; and when the server's updates arrive in a burst after a lag, each
  // discard in it is replayed in turn instead of the table jumping to the
  // newest one.

  /// The `discardSerial` your shown-ahead discard will have once the server
  /// confirms it; null when nothing is waiting on the server.
  int? _predictedSerial;

  /// The last `state` applied: what a turned-down discard rolls back to.
  Map<String, dynamic>? _lastSnapshot;

  final Queue<({Map<String, dynamic> msg, bool isResult})> _snapshots =
      Queue();

  /// Running for [kReplayGap] after a discard lands; a snapshot bringing the
  /// next discard waits for it.
  Timer? _replayGap;

  /// Takes [tile] from your hand into your pond now, ahead of the server.
  /// Only your own seat changes — never `Round.discard`, which on this copy,
  /// with everyone else's hand hidden, would work out call options from
  /// placeholder tiles. Riichi's stick and voice wait for the server's echo,
  /// which is what announces every other riichi too.
  void _predictDiscard(Tile tile, {required bool declareRiichi}) {
    final s = round.seats[kHumanSeat];
    final i = s.hand.indexWhere((t) => t.id == tile.id);
    if (i < 0) return;
    _lastDiscardTsumogiri = tile.id == s.drawn?.id;
    s.hand.removeAt(i);
    s.drawn = null;
    s.pond.add(tile);
    s.kuikaeForbidden.clear();
    if (declareRiichi) s.riichiPondIndex = s.pond.length - 1;
    // Nobody is to act until the server answers: this hides your turn's
    // buttons and turns away a second tap.
    round.phase = RoundPhase.drawing;
    _discardSerial++;
    _predictedSerial = _discardSerial;
    _lastDiscardSeat = kHumanSeat;
    _lastSfxDiscardSerial = _discardSerial; // the echo doesn't clink again
    Sfx.i.play(SfxKind.discard);
    _startReplayGap();
    _refreshReport();
    notifyListeners();
  }

  void _enqueueSnapshot(Map<String, dynamic> msg, {required bool isResult}) {
    _snapshots.add((msg: msg, isResult: isResult));
    _drainSnapshots();
  }

  /// Applies queued snapshots in order. One that brings a new discard waits
  /// out the gap after the last one, so each is seen landing; anything else
  /// (a call resolving, a draw) goes straight on unless it is queued behind
  /// a discard. On a healthy connection nothing waits: the server spaces
  /// bots' turns wider than the gap, and your own discard's echo brings no
  /// new one.
  void _drainSnapshots() {
    while (_snapshots.isNotEmpty) {
      final next = _snapshots.first;
      final bringsDiscard =
          (next.msg['discardSerial'] as int? ?? 0) > _discardSerial;
      if (bringsDiscard && (_replayGap?.isActive ?? false)) return;
      _snapshots.removeFirst();
      if (next.msg['type'] == 'score_reading') {
        if (phase == GamePhase.roundEnd && next.msg['roundId'] == _roundId) {
          _readScoreClock(next.msg['reading'] as Map<String, dynamic>?);
          notifyListeners();
        }
        continue;
      }
      _applyRoundSnapshot(next.msg, isResult: next.isResult);
      if (bringsDiscard) _startReplayGap();
    }
  }

  /// A long backlog replays faster, so the table catches up.
  void _startReplayGap() {
    _replayGap?.cancel();
    _replayGap = Timer(
        _snapshots.length >= 3 ? kReplayCatchUpGap : kReplayGap,
        _drainSnapshots);
  }

  void _clearReplay() {
    _snapshots.clear();
    _replayGap?.cancel();
    _replayGap = null;
  }

  @override
  void humanTsumo() {
    if (_roundReady && round.turn == kHumanSeat && round.canTsumo(kHumanSeat)) {
      _submitAction({'type': 'action', 'kind': 'tsumo'});
    }
  }

  @override
  void humanPassFlowerWin() {
    if (_roundReady && round.canFlowerWin(kHumanSeat)) {
      _submitAction({'type': 'action', 'kind': 'pass_flower_win'});
    }
  }

  /// Whether the table is waiting on you to name your void suit.
  @override
  bool get awaitingHumanVoidSuit =>
      _roundReady &&
      _canAnswer &&
      round.awaitingVoidSuit &&
      !round.hasDeclaredVoidSuit(kHumanSeat);

  @override
  int get suggestedVoidSuit => SichuanGuide.suggestVoidSuit(
      round.seats[kHumanSeat].hand,
      fallback: round.suggestVoidSuit(kHumanSeat));

  @override
  void humanDeclareVoidSuit(int suit) {
    if (!awaitingHumanVoidSuit || suit < 0 || suit > 2) return;
    _submitAction({'type': 'action', 'kind': 'void_suit', 'suit': suit});
  }

  /// How many of the hand's Hu have been announced with a bubble and a voice
  /// line. A Hu does not end a Sichuan hand, so each is announced as the
  /// snapshot that reports it arrives; the first snapshot after joining (or
  /// rejoining) only catches the count up.
  int _huAnnounced = 0;

  void _announceSichuanHu(Map<String, dynamic> roundJson, int seat,
      {required bool catchUp}) {
    final all = sichuanHuFromSnapshot(roundJson, mySeat: seat);
    if (all.length < _huAnnounced || catchUp) _huAnnounced = all.length;
    for (var i = _huAnnounced; i < all.length; i++) {
      announceSichuanHu(all[i], round.ruleset, characterForSeat(all[i].seat));
    }
    _huAnnounced = all.length;
  }

  @override
  void humanDeclareKyuushu() {
    if (_roundReady && round.canDeclareKyuushu(kHumanSeat)) {
      _submitAction({'type': 'action', 'kind': 'kyuushu'});
    }
  }

  @override
  void humanClosedKan(TileType type) {
    if (_roundReady &&
        round.turn == kHumanSeat &&
        round.phase == RoundPhase.discarding) {
      _submitAction(
          {'type': 'action', 'kind': 'closed_kan', 'tileType': type.name});
    }
  }

  @override
  bool get humanCanKita =>
      _roundReady && round.turn == kHumanSeat && round.canKita(kHumanSeat);

  @override
  void humanKita() {
    if (humanCanKita) _submitAction({'type': 'action', 'kind': 'kita'});
  }

  @override
  void humanAddKan(TileType type) {
    if (_roundReady &&
        round.turn == kHumanSeat &&
        round.phase == RoundPhase.discarding) {
      _submitAction(
          {'type': 'action', 'kind': 'added_kan', 'tileType': type.name});
    }
  }

  @override
  List<TileType> get humanChiRuns {
    final discard = round.pendingDiscard;
    if (_humanCallOption == null || discard == null) return const [];
    return round.chiSequences(kHumanSeat, discard);
  }

  @override
  TileType? get recommendedChiRun => null; // no guide in multiplayer

  @override
  void answerCall(CallType choice, {TileType? chiLow}) {
    if (!_canAnswer || _humanCallOption == null) return;
    if (choice != CallType.none && !_humanCallOption!.types.contains(choice)) {
      return;
    }
    if (choice == CallType.none) {
      _submitAction({'type': 'action', 'kind': 'pass_call'});
    } else {
      final payload = <String, dynamic>{
        'type': 'action',
        'kind': 'call',
        'callType': choice.name,
      };
      if (choice == CallType.chi) {
        final low =
            chiLow ?? _humanCallAdvice?.forAction(GuidedAction.chi)?.meldLow;
        if (low != null) payload['chiLow'] = low.name;
      }
      _submitAction(payload);
    }
  }

  @override
  void continueFromRoundEnd() {
    if (phase != GamePhase.roundEnd || connectionLost || _sentReady) return;
    _sentReady = true;
    final clock = scoreReading;
    if (clock != null) {
      scoreReading = (
        ready: true,
        holding: false,
        paused: clock.paused,
        holdLeft: clock.holdLeft,
        readingLeft: clock.readingLeft,
        receivedAt: clock.receivedAt
      );
      notifyListeners();
    }
    _send(
        {'type': 'continue_round', if (_roundId != null) 'roundId': _roundId});
  }

  /// Online play has no local restart — see [leaveRoom].
  @override
  void newGame() {}

  /// Nothing to take back online: the server's table is shared by everyone
  /// at it.
  @override
  bool get canUndo => false;
  @override
  String? get undoLabel => null;
  @override
  void undo() {}

  // --- convenience getters, identical formulas to GameController's --------

  @override
  bool get isHumanTurn =>
      _canAnswer &&
      _roundReady &&
      round.turn == kHumanSeat &&
      round.phase == RoundPhase.discarding &&
      !round.finished;

  @override
  bool get humanCanTsumo =>
      _roundReady &&
      round.turn == kHumanSeat &&
      round.phase == RoundPhase.discarding &&
      round.canTsumo(kHumanSeat);

  @override
  bool get humanCanRiichi =>
      _roundReady &&
      round.turn == kHumanSeat &&
      round.phase == RoundPhase.discarding &&
      round.canRiichi(kHumanSeat);

  @override
  bool get humanCanDeclareKyuushu =>
      _roundReady && round.canDeclareKyuushu(kHumanSeat);

  @override
  List<TileType> get humanClosedKanTypes => _roundReady &&
          round.turn == kHumanSeat &&
          round.phase == RoundPhase.discarding
      ? round.closedKanTypes(kHumanSeat)
      : const [];

  @override
  List<TileType> get humanAddedKanTypes => _roundReady &&
          round.turn == kHumanSeat &&
          round.phase == RoundPhase.discarding
      ? round.addedKanTypes(kHumanSeat)
      : const [];

  @override
  bool get humanFuriten =>
      _roundReady && !round.finished && round.isFuriten(kHumanSeat);

  @override
  MinimumShortfall get humanMinimumShortfall => _roundReady && !round.finished
      ? round.minimumShortfall(kHumanSeat)
      : MinimumShortfall.none;

  @override
  int? get safetyOpponentSeat => _roundReady ? _threatOpponent()?.seat : null;

  @override
  CallType? get recommendedCall {
    final advice = _humanCallAdvice;
    return advice == null ? null : _callTypeFor(advice.recommended);
  }

  @override
  String? get recommendedCallReason => _humanCallAdvice?.reason;

  @override
  ({TileType type, bool isAdded, ActionAdvice advice})? get kanAdvice {
    if (!_roundReady ||
        round.turn != kHumanSeat ||
        round.phase != RoundPhase.discarding) {
      return null;
    }
    final seat = round.seats[kHumanSeat];
    final riichiOpp = _threatOpponent();
    for (final type in round.closedKanTypes(kHumanSeat)) {
      final advice = _efficiency.adviseClosedKan(
        hand: seat.hand,
        kanType: type,
        visibleCounts34: _visibleCounts(),
        context: _efficiencyValueContext(seat),
        opponentRiichi: riichiOpp != null,
        opponentIsDealer: riichiOpp?.isDealer ?? false,
      );
      return (type: type, isAdded: false, advice: advice);
    }
    for (final type in round.addedKanTypes(kHumanSeat)) {
      final advice = _efficiency.adviseAddedKan(
        hand: seat.hand,
        kanType: type,
        melds: seat.melds,
        visibleCounts34: _visibleCounts(),
        context: _efficiencyValueContext(seat),
        opponentRiichi: riichiOpp != null,
        opponentIsDealer: riichiOpp?.isDealer ?? false,
        opponentDiscards: riichiOpp != null
            ? riichiOpp.allDiscards.map((t) => t.type).toList()
            : const [],
        opponentMelds: riichiOpp?.melds ?? const [],
        passedDiscardsAfterRiichi:
            riichiOpp?.passedDiscardsAfterRiichi.toList() ?? const [],
      );
      return (type: type, isAdded: true, advice: advice);
    }
    return null;
  }

  @override
  String seatLabel(int seat) =>
      labelForLocalSeat(lobbySeats, mySeat ?? 0, seat, ruleset: ruleset);

  /// Falls back to Hubert only for a not-yet-seated lobby slot (before the
  /// server has assigned anyone there) — every seat has a real assignment by
  /// the time a game is actually running.
  @override
  Character characterForSeat(int seat) =>
      characterForLocalSeat(lobbySeats, mySeat ?? 0, seat, ruleset: ruleset);

  /// [seat] here — like every seat number `TableView`/`HandView` ever pass to
  /// [characterForSeat] or [seatLabel] — is a *local* seat, the same rotated
  /// frame `round` itself is built in (`buildRoundFromSnapshot`: "every seat
  /// index remapped ... so the recipient always lands at local seat 0").
  /// [lobbySeats], in contrast, is a straight, unrotated copy of the server's
  /// `room_state` roster, indexed by the real seat number. Converting back to
  /// that real seat before looking it up is what these two functions are
  /// for — skipping it, as this used to, is exactly right when `mySeat`
  /// happens to be seat 0 and silently wrong for the other three seats a
  /// guest can be dealt into: it showed whoever the server calls seat 0 at
  /// every player's own "bottom" position instead of that player themselves.
  ///
  /// Pulled out as static, pure functions (rather than left as private
  /// instance methods) purely so a test can exercise the seat-conversion
  /// math directly, the same way [newMeldKind] and [playRoundEndVoice] are —
  /// `OnlineGameController` itself always opens a real `MpClient` in its
  /// constructor, so it can't be instantiated in a test.
  ///
  /// Under sanma the frame keeps turn order rather than simply rotating (see
  /// [Ruleset.relativeSeat]), so the empty seat stays across from you.
  static LobbySeat? _lobbyEntryForLocalSeat(
      List<LobbySeat> lobbySeats, int mySeat, int localSeat,
      {Ruleset ruleset = Ruleset.riichi}) {
    final serverSeat = ruleset.absoluteSeat(localSeat, mySeat);
    final match = lobbySeats.where((s) => s.seat == serverSeat);
    return match.isEmpty ? null : match.first;
  }

  /// The server sends `tablePoints` by real seat, but [tablePoints] — like
  /// `round` and [seatLabel] — is read in the local frame (you at 0). Left
  /// unrotated, the final standings paired every name but seat 0's with
  /// someone else's score.
  @visibleForTesting
  static List<int> localTablePoints(List<int> serverPoints, int mySeat,
          {Ruleset ruleset = Ruleset.riichi}) =>
      [
        for (var local = 0; local < serverPoints.length; local++)
          serverPoints[ruleset.absoluteSeat(local, mySeat) % serverPoints.length]
      ];

  @visibleForTesting
  static String labelForLocalSeat(
      List<LobbySeat> lobbySeats, int mySeat, int localSeat,
      {Ruleset ruleset = Ruleset.riichi}) {
    final entry = _lobbyEntryForLocalSeat(lobbySeats, mySeat, localSeat,
        ruleset: ruleset);
    final name = entry?.name;
    final serverSeat = ruleset.absoluteSeat(localSeat, mySeat);
    final l10n = currentL10n;
    if (!ruleset.seatIsActive(serverSeat)) return l10n.emptySeatSanma;
    final label = name == null || name.isEmpty
        ? (entry?.isBot ?? false ? l10n.seatBot : l10n.seatNumber(serverSeat + 1))
        : (entry!.isBot ? l10n.seatLabelBot(name) : name);
    return localSeat == 0 ? l10n.seatLabelYou(label) : label;
  }

  @visibleForTesting
  static Character characterForLocalSeat(
      List<LobbySeat> lobbySeats, int mySeat, int localSeat,
      {Ruleset ruleset = Ruleset.riichi}) {
    return _lobbyEntryForLocalSeat(lobbySeats, mySeat, localSeat,
                ruleset: ruleset)
            ?.character ??
        Character.hubert;
  }

  // --- the guide, ported from GameController --------------------------
  //
  // This is a deliberate duplication, not an oversight: it is legitimate
  // here for exactly the reason GameController's version is legitimate for
  // the human seat — every input (`round.seats[kHumanSeat]`'s real hand,
  // plus every other seat's already-public pond/melds/riichi) is information
  // this player is already shown. See flutter_client/lib/game/game_controller.dart
  // for the source of truth if the analysis ever changes; keep both in sync.

  void _refreshReport() {
    if (!_roundReady) {
      report = EfficiencyReport.waiting();
      return;
    }
    if (round.canFlowerWin(kHumanSeat)) {
      report = EfficiencyReport.waiting();
      return;
    }
    if (round.finished ||
        round.turn != kHumanSeat ||
        round.phase != RoundPhase.discarding) {
      final human = round.seats[kHumanSeat];
      final riichiOpp = _threatOpponent();
      if (riichiOpp != null && human.hand.isNotEmpty) {
        report = _efficiency.analyze(
          hand: human.hand,
          visibleCounts34: _visibleCounts(),
          canRiichi: false,
          valueContext: _efficiencyValueContext(human),
          defenseHand: human.hand,
          opponentDiscards: riichiOpp.allDiscards.map((t) => t.type).toList(),
          opponentMelds: riichiOpp.melds,
          passedDiscardsAfterRiichi:
              riichiOpp.passedDiscardsAfterRiichi.toList(),
          opponentRiichi: true,
        );
      } else {
        report = EfficiencyReport.waiting();
      }
      return;
    }

    final human = round.seats[kHumanSeat];
    final riichiOpp = _threatOpponent();
    report = _efficiency.analyze(
      hand: human.hand,
      forbiddenDiscards: human.kuikaeForbidden,
      visibleCounts34: _visibleCounts(),
      canRiichi: round.canRiichi(kHumanSeat),
      valueContext: _efficiencyValueContext(human),
      defenseHand: riichiOpp != null ? human.hand : null,
      opponentDiscards: riichiOpp != null
          ? riichiOpp.allDiscards.map((t) => t.type).toList()
          : const [],
      opponentMelds: riichiOpp?.melds ?? const [],
      passedDiscardsAfterRiichi:
          riichiOpp?.passedDiscardsAfterRiichi.toList() ?? const [],
      opponentRiichi: riichiOpp != null,
      opponentIsDealer: riichiOpp?.isDealer ?? false,
    );
  }

  CallAdvice? _guidedCallAdvice(CallOption opt) {
    final offered = round.pendingDiscard;
    if (offered == null) return null;
    final seat = round.seats[opt.seat];
    final riichiOpp = _threatOpponent();
    return _efficiency.adviseCall(
      hand: seat.hand,
      offered: offered,
      available: _guidedActionsFor(opt.types),
      visibleCounts34: _visibleCounts(),
      context: _efficiencyValueContext(seat),
      opponentDiscards: riichiOpp != null
          ? riichiOpp.allDiscards.map((t) => t.type).toList()
          : const [],
      opponentMelds: riichiOpp?.melds ?? const [],
      passedDiscardsAfterRiichi:
          riichiOpp?.passedDiscardsAfterRiichi.toList() ?? const [],
      opponentRiichi: riichiOpp != null,
      opponentIsDealer: riichiOpp?.isDealer ?? false,
    );
  }

  static Set<GuidedAction> _guidedActionsFor(Set<CallType> types) {
    final out = <GuidedAction>{};
    for (final type in types) {
      switch (type) {
        case CallType.ron:
          out.add(GuidedAction.ron);
        case CallType.chi:
          out.add(GuidedAction.chi);
        case CallType.pon:
          out.add(GuidedAction.pon);
        case CallType.kan:
          out.add(GuidedAction.kan);
        case CallType.none:
          break;
      }
    }
    return out;
  }

  static CallType _callTypeFor(GuidedAction? action) => switch (action) {
        GuidedAction.ron => CallType.ron,
        GuidedAction.pon => CallType.pon,
        GuidedAction.kan => CallType.kan,
        GuidedAction.chi => CallType.chi,
        _ => CallType.none,
      };

  EfficiencyValueContext _efficiencyValueContext(SeatState seat) =>
      EfficiencyValueContext(
        melds: seat.melds,
        roundWind: round.roundWind,
        seatWind: seat.wind,
        isDealer: seat.isDealer,
        inRiichi: seat.riichi,
        wallTilesRemaining: round.wall.remaining,
        doraIndicators: round.wall.doraIndicators(),
        honba: round.honba,
        riichiSticks: round.riichiSticks,
        style: playStyle,
        focus: handFocus,
        strategy: strategy,
        ruleset: ruleset,
        flowers: seat.flowers.map((t) => t.type).toList(),
        minimumFaan: round.minimumFaan,
        minimumPoints: round.minimumPoints,
        voidSuit: seat.voidSuit,
        sichuanRivals: round.ruleset.isSichuan
            ? SichuanRival.of(round, kHumanSeat)
            : const [],
        kita: seat.kita.length,
        goldTypes: round.goldTypes,
        goldLeft: round.ruleset.isFuzhou
            ? FuzhouGuide.goldLeft(round, kHumanSeat)
            : 0,
        fuzhouRivals: round.ruleset.isFuzhou
            ? FuzhouRival.of(round, kHumanSeat)
            : const [],
      );

  SeatState? _threatOpponent() {
    for (final s in round.seats) {
      if (s.seat == kHumanSeat) continue;
      if (ruleset.isChineseStyle
          ? s.melds.where((m) => !m.concealed).length >=
              HongKongGuideTuning.threatSetsFor(ruleset)
          : s.riichi) {
        return s;
      }
    }
    return null;
  }

  List<int> _visibleCounts() {
    final counts = List<int>.filled(34, 0);
    for (final s in round.seats) {
      for (final t in s.pond) {
        counts[t.type.index - 1]++;
      }
      for (final m in s.melds) {
        // An opponent's face-down Taiwanese kong isn't something you've seen.
        if (s.seat != kHumanSeat && round.isHiddenKong(m)) continue;
        for (final t in m.types) {
          counts[t.index - 1]++;
        }
      }
    }
    for (final t in round.seats[kHumanSeat].hand) {
      counts[t.type.index - 1]++;
    }
    for (final ind in round.wall.doraIndicators()) {
      counts[ind.index - 1]++;
    }
    // Sanma: as `GameController._visibleCounts` counts it.
    if (ruleset.isSanma) {
      for (final s in round.seats) {
        for (final t in s.kita) {
          counts[t.type.index - 1]++;
        }
      }
      SanmaRules.countRemovedTiles(counts);
    }
    return counts;
  }

  // --- sound. Round-end wins voice the winning (and, on a big-hand ron, the
  // dealt-into) seat's character line, and chi/pon/kan voice the caller's
  // line right after the plain call blip — all the same as GameController.
  // Every seat here already has a real, displayed persona, so there is
  // nothing mismatched about voicing it. -----------------------------------

  int? _lastSfxDiscardSerial;
  void _playTurnSfx() {
    if (_lastSfxDiscardSerial != null &&
        _discardSerial > _lastSfxDiscardSerial!) {
      Sfx.i.play(SfxKind.discard);
    }
    _lastSfxDiscardSerial = _discardSerial;
  }

  void _playRoundEndSfx() {
    final res = round.result;
    if (res == null) return;
    playRoundEndVoice(res, ruleset, characterForSeat);
  }

  /// Same shape as `GameController._playRoundEndSfx`: every seat here
  /// already has a real, displayed persona (the lobby character picker, the
  /// portraits at the table), so there is nothing "doesn't make sense" about
  /// voicing it the same way offline does — only the source of the character
  /// ([characterForSeat], reading the server's assignment, instead of the
  /// fixed `kSeatCharacters` mapping) differs. A static function, taking that
  /// lookup as a parameter, so it is unit-testable without a live connection
  /// (`OnlineGameController` always opens a real [MpClient] in its
  /// constructor, so the class itself cannot be instantiated in a test).
  @visibleForTesting
  static void playRoundEndVoice(
    RoundResult res,
    Ruleset ruleset,
    Character Function(int seat) characterForSeat,
  ) {
    // Ron on a discard, tsumo on a self-draw — same voice line either
    // ruleset plays under, in parity with riichi, even though Hong Kong's
    // own vocabulary for the two calls them Win / Self-pick.
    final VoiceKind? winLine = switch (res.kind) {
      RoundEndKind.ron => VoiceKind.ron,
      RoundEndKind.tsumo => VoiceKind.tsumo,
      _ => null,
    };
    if (winLine == null) return;
    Sfx.i.play(res.kind == RoundEndKind.ron ? SfxKind.ron : SfxKind.tsumo);

    // The winning seat's character calls it. Mangan or higher chains into the
    // celebratory "yeah"; on a mangan+ ron the discarder then gives a
    // resigned acknowledgement right after.
    for (var wi = 0; wi < res.winners.length; wi++) {
      final seat = res.winners[wi];
      CallCallout.i.show(seat, winLine.name);
      final bigHand =
          wi < res.scores.length && ruleset.isBigHand(res.scores[wi]);
      final winner = characterForSeat(seat);
      // A win off a kong's replacement tile gets its own line where the
      // character has one (Saeko's "Tsumo. Rinshan kaihou.").
      final line = winLine == VoiceKind.tsumo && wi < res.scores.length
          ? tsumoLineFor(res.scores[wi].yaku.map((y) => y.name))
          : winLine;
      if (!bigHand) {
        Sfx.i.voice(line, character: winner);
        continue;
      }
      final steps = <(Character, VoiceKind)>[
        (winner, line),
        (winner, VoiceKind.yeah),
      ];
      if (res.kind == RoundEndKind.ron && res.loser != null) {
        steps.add((characterForSeat(res.loser!), VoiceKind.acquiescement));
      }
      Sfx.i.voiceChain(steps);
    }
  }

  /// Feeds [msg] in as though the server had sent it.
  @visibleForTesting
  void debugReceive(Map<String, dynamic> msg) => _onMessage(msg);

  @override
  void dispose() {
    _autoDiscardTimer?.cancel();
    _autoWinTimer?.cancel();
    _replayGap?.cancel();
    _sub?.cancel();
    _client.close();
    super.dispose();
  }
}
