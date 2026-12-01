/// Scores a posed [Scenario] with the same TileSense guide the live game uses.
///
/// Isolated from [GameController] by construction: no bots, no turn timer, no
/// telemetry, no autoplay, no wall to draw from. It builds a [Round.posed] so
/// the real table / hand / guide widgets have something to render, and then
/// hands the same inputs to the same [EfficiencyEngine].
library;

import 'dart:math' show Random;

import 'package:flutter/foundation.dart';

import '../game/game_controller.dart';
import '../game/guide_host.dart';
import '../game/mortal_advisor.dart';
import '../game/sfx.dart' show Character, kCharacterName;
import '../logic/auto_dials.dart';
import '../logic/efficiency_engine.dart';
import '../logic/fuzhou_guide.dart' show FuzhouGuide, FuzhouRival;
import '../logic/sichuan_value.dart' show SichuanRival;
import 'package:mahjong_core/fuzhou/fuzhou_wall.dart';
import 'package:mahjong_core/sanma/sanma_rules.dart';
import 'package:mahjong_core/sanma/sanma_wall.dart';
import 'package:mahjong_core/sichuan/sichuan_wall.dart';
import 'package:mahjong_core/taiwanese/taiwanese_wall.dart';
import 'package:mahjong_core/hong_kong/hong_kong_wall.dart';
import 'package:mahjong_core/meld.dart';
import 'package:mahjong_core/round.dart';
import 'package:mahjong_core/scoring.dart';
import 'package:mahjong_core/ruleset.dart';
import 'package:mahjong_core/tile.dart';
import 'package:mahjong_core/wall.dart';
import 'scenario.dart';
import 'scenario_mjai.dart';

/// A posed hand that is complete, scored as the win it would be.
class ScenarioWin {
  const ScenarioWin({
    required this.score,
    required this.winTile,
    required this.byTsumo,
    required this.fromOffer,
    this.problem,
  });

  final HandScore score;

  /// The tile that completed the hand.
  final Tile winTile;
  final bool byTsumo;

  /// The win is on the tile on offer rather than one of the hand's own.
  final bool fromOffer;

  /// Why the hand is complete but cannot be declared (no yaku, under the
  /// table's minimum, a void suit still held); null when it wins.
  final String? problem;

  bool get wins => problem == null;
}

class ScenarioController extends ChangeNotifier implements GuideHost {
  /// [seatWind] is the wind you start on (East when null). [askMortal] false
  /// never calls the sidecar, for callers that have no use for its answer.
  ///
  /// [seatCharacters] gives each seat a persona, portrait and name on the
  /// table; without it the seats go by where they sit.
  ///
  /// [scoreWins] has a complete hand scored as the win it is (see [win]) and
  /// stands the guide down for it. Only the Hand Builder wants that: the daily
  /// quiz poses complete hands too, and asks what to discard from them.
  ScenarioController(
      {Wind? seatWind,
      bool askMortal = true,
      this.scoreWins = false,
      List<Character>? seatCharacters,
      @visibleForTesting MortalAdvisor? mortal})
      : _seatCharacters = seatCharacters,
        _mortal = !askMortal
            ? null
            : mortal ??
                (kMortalUrl.isEmpty ? null : MortalAdvisor(kMortalUrl)) {
    if (seatWind != null) scenario.seatWind = seatWind;
    rebuild();
  }

  final MortalAdvisor? _mortal;
  final List<Character>? _seatCharacters;
  final bool scoreWins;

  // Bumped by every edit, so a reply to a table since changed is dropped.
  int _mortalAsk = 0;
  bool _disposed = false;

  final Scenario scenario = Scenario();
  final _efficiency = EfficiencyEngine();

  @override
  late Round round;

  @override
  EfficiencyReport report = EfficiencyReport.waiting();

  /// Why the guide has nothing to say, when it has nothing to say.
  String? blockedReason;

  /// The posed hand scored as a win, when it is a complete hand (14 tiles, or
  /// 13 plus an offered tile it can ron). Null otherwise.
  ScenarioWin? win;

  /// What a 13-tile hand waits on, when it is tenpai.
  List<TileType> waits = const [];

  /// The dials a live game would play at this point, as [autoDials] picks
  /// them: the hand is read off the round and seat wind as a hanchan in which
  /// you dealt first (East 1), as single player seats you. Past South 4 is
  /// overtime, one hand at a time.
  AutoDials get _autoDials => autoDials(ruleset,
      minimumPoints: scenario.minimumPoints,
      handsLeft: scenario.handsLeft);

  // The builder has no dials of its own — it plays what the guide would.
  @override
  PlayStyle get playStyle => _styleOverride ?? _autoDials.style;

  PlayStyle? _styleOverride;

  /// Reads the table under [style] instead of the one the guide would pick,
  /// or under its own when null. The daily quiz uses it to keep only the
  /// Hong Kong tables every style answers the same way.
  void overrideStyle(PlayStyle? style) {
    if (_styleOverride == style) return;
    _styleOverride = style;
    rebuild();
  }

  @override
  void setPlayStyle(PlayStyle value) {}

  @override
  HandFocus get handFocus => _autoDials.focus;

  @override
  void setHandFocus(HandFocus value) {}

  // Points unless the table has scores to weigh: the builder has no score
  // inputs, so there Placement would have nothing to work on; the daily quiz
  // poses scores and plays the last hands for placement, as a game does.
  @override
  Strategy get strategy =>
      scenario.hasScores ? _autoDials.strategy : Strategy.points;

  @override
  void setStrategy(Strategy value) {}

  Ruleset get ruleset => scenario.ruleset;

  /// Switches the posed table's rules. The tiles are cleared: dora, riichi
  /// and flowers mean nothing under the other game. The dials follow the
  /// rules on their own (see [_autoDials]).
  void setRuleset(Ruleset value) {
    if (scenario.ruleset == value) return;
    scenario.ruleset = value;
    scenario.clear();
    rebuild();
  }

  // A posed table never animates a discard.
  @override
  int get discardSerial => 0;
  @override
  int? get lastDiscardSeat => null;
  @override
  bool get lastDiscardTsumogiri => false;

  @override
  int get handInWind => scenario.dealer + 1;
  @override
  int get honba => scenario.honba;
  // The builder poses a single static hand — there is no dealer-repeat
  // streak to show.
  @override
  int get dealerRepeat => 0;
  @override
  int? get turnDeadlineMs => null;
  // The builder has no characters: its table draws no portraits, and seats
  // go by where they sit. [GuideHost] still asks for a character, which
  // nothing here shows.
  @override
  Character characterForSeat(int seat) =>
      (_seatCharacters ?? kSeatCharacters)[seat];
  @override
  String seatLabel(int seat) => _seatCharacters == null || seat == kHumanSeat
      ? kScenarioSeatNames[seat]
      : kCharacterName[_seatCharacters[seat]]!;

  @override
  bool get humanFuriten =>
      scenario.hand.isNotEmpty && round.isFuriten(kHumanSeat);

  @override
  MinimumShortfall get humanMinimumShortfall => scenario.hand.isNotEmpty
      ? round.minimumShortfall(kHumanSeat)
      : MinimumShortfall.none;

  @override
  CallOption? humanCallOption;
  CallAdvice? _callAdvice;

  /// The guide's verdict on the offered tile, when there is one to answer.
  CallAdvice? get callAdvice => _callAdvice;

  @override
  MortalAdvice? mortalAdvice;

  /// Idle while the table can't be read yet; failed when no history fits it.
  void _askMortal() {
    final ask = ++_mortalAsk;
    if (_mortal == null || !ruleset.isRiichi) {
      mortalAdvice = null;
      return;
    }
    if (!scenario.isValid ||
        (!scenario.isDiscardRead && scenario.offered == null)) {
      mortalAdvice = MortalAdvice.idle;
      return;
    }
    final events = scenarioMjaiEvents(scenario);
    if (events == null) {
      mortalAdvice = MortalAdvice.failed;
      return;
    }
    mortalAdvice = MortalAdvice.thinking;
    _mortal
        .advise(events, call: !scenario.isDiscardRead)
        .then((advice) => advice, onError: (Object e) {
      debugPrint('Mortal advice unavailable: $e');
      return MortalAdvice.failed;
    }).then((advice) {
      if (_disposed || ask != _mortalAsk) return;
      mortalAdvice = advice;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  @override
  bool get awaitingHumanCall => humanCallOption != null;

  @override
  CallType? get recommendedCall => switch (_callAdvice?.recommended) {
        GuidedAction.ron => CallType.ron,
        GuidedAction.kan => CallType.kan,
        GuidedAction.pon => CallType.pon,
        GuidedAction.chi => CallType.chi,
        _ => CallType.none,
      };

  @override
  String? get recommendedCallReason => _callAdvice?.reason;

  @override
  ({TileType type, bool isAdded, ActionAdvice advice})? kanAdvice;

  @override
  int? get safetyOpponentSeat => _threatOpponent()?.seat;

  /// Whoever is in riichi, or in Hong Kong whoever has exposed three or more
  /// sets — the same threat the live game defends against.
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

  /// Re-pose the table and re-score it. Called after every edit.
  void rebuild() {
    round = _poseRound();
    _askMortal();
    humanCallOption = null;
    _callAdvice = null;
    kanAdvice = null;
    blockedReason = null;
    win = null;
    waits = const [];

    final problems = scenario.problems();
    if (problems.isNotEmpty) {
      report = EfficiencyReport.waiting();
      blockedReason = problems.first;
      notifyListeners();
      return;
    }

    win = scoreWins ? _scoreWin() : null;
    if (win?.wins ?? false) {
      // A hand that has already won has no discard to choose: the score is
      // the answer, so the guide stands down (and a Mortal reply to the
      // earlier ask is dropped).
      _mortalAsk++;
      mortalAdvice = null;
      report = EfficiencyReport.waiting();
      notifyListeners();
      return;
    }

    final riichiOpp = _threatOpponent();
    final oppDiscards = riichiOpp == null
        ? const <TileType>[]
        : [for (final t in riichiOpp.pond) t.type];
    final passed = riichiOpp == null
        ? const <TileType>[]
        : scenario.passedAfterRiichi(riichiOpp.seat).toList();
    final oppMelds = riichiOpp?.melds ?? const <Meld>[];
    final visible = scenario.visibleCounts34();
    // Sanma's 2-8 man are not in the wall: none are left to draw.
    if (ruleset.isSanma) SanmaRules.countRemovedTiles(visible);
    final human = round.seats[kHumanSeat];
    final context = EfficiencyValueContext(
      melds: human.melds,
      roundWind: scenario.roundWind,
      seatWind: human.wind,
      isDealer: human.isDealer,
      inRiichi: human.riichi,
      wallTilesRemaining: scenario.wallRemaining,
      doraIndicators: scenario.dora,
      honba: scenario.honba,
      riichiSticks: scenario.riichiSticks,
      style: playStyle,
      focus: handFocus,
      strategy: strategy,
      tablePoints: scenario.points,
      mySeat: kHumanSeat,
      handsRemaining: scenario.handsLeft,
      ruleset: ruleset,
      flowers: human.flowers.map((t) => t.type).toList(),
      kita: human.kita.length,
      minimumFaan: scenario.minimumFaan,
      minimumPoints: scenario.minimumPoints,
      voidSuit: human.voidSuit,
      sichuanRivals:
          ruleset.isSichuan ? SichuanRival.of(round, kHumanSeat) : const [],
      goldTypes: round.goldTypes,
      goldLeft:
          ruleset.isFuzhou ? FuzhouGuide.goldLeft(round, kHumanSeat) : 0,
      fuzhouRivals:
          ruleset.isFuzhou ? FuzhouRival.of(round, kHumanSeat) : const [],
    );

    if (scenario.isDiscardRead) {
      report = _efficiency.analyze(
        hand: human.hand,
        visibleCounts34: visible,
        canRiichi: _canRiichi(human),
        valueContext: context,
        defenseHand: riichiOpp != null ? human.hand : null,
        opponentDiscards: oppDiscards,
        passedDiscardsAfterRiichi: passed,
        opponentRiichi: riichiOpp != null,
        opponentIsDealer: riichiOpp?.isDealer ?? false,
        opponentMelds: oppMelds,
      );
      kanAdvice =
          _kanAdvice(human, context, visible, oppDiscards, passed, oppMelds);
      notifyListeners();
      return;
    }

    // 13 concealed tiles: the read is "should I call this tile?", so it needs
    // a tile on offer to answer.
    final offered = scenario.offered;
    if (offered == null) {
      report = EfficiencyReport.waiting();
      waits = round.waitsFor(kHumanSeat);
      blockedReason = waits.isEmpty
          ? 'Set the tile an opponent just discarded to get a '
              'call recommendation, or add a 14th tile for a discard read.'
          : 'Tenpai, waiting on ${waits.map((t) => t.code).join(' ')}. Add '
              'one as your 14th tile, or set it on offer, to score the win.';
      notifyListeners();
      return;
    }

    final types = <CallType>{
      if (round.canRon(kHumanSeat, offered)) CallType.ron,
      if (round.canPon(kHumanSeat, offered)) CallType.pon,
      if (round.canOpenKan(kHumanSeat, offered)) CallType.kan,
      if (round.canChi(kHumanSeat, offered)) CallType.chi,
    };
    if (types.isEmpty) {
      report = EfficiencyReport.waiting();
      blockedReason = 'Your hand cannot call ${offered.type.code} from '
          '${seatLabel(scenario.offeredFrom)}.';
      notifyListeners();
      return;
    }

    humanCallOption = CallOption(kHumanSeat, types);
    _callAdvice = _efficiency.adviseCall(
      hand: human.hand,
      offered: offered,
      available: {
        for (final t in types)
          if (_guidedFor(t) case final a?) a,
      },
      visibleCounts34: visible,
      context: context,
      opponentDiscards: oppDiscards,
      passedDiscardsAfterRiichi: passed,
      opponentRiichi: riichiOpp != null,
      opponentIsDealer: riichiOpp?.isDealer ?? false,
      opponentMelds: oppMelds,
    );
    // Keep a defensive read on screen next to the call advice.
    report = _efficiency.analyze(
      hand: [...human.hand, offered],
      visibleCounts34: visible,
      canRiichi: false,
      valueContext: context,
      defenseHand: riichiOpp != null ? human.hand : null,
      opponentDiscards: oppDiscards,
      passedDiscardsAfterRiichi: passed,
      opponentRiichi: riichiOpp != null,
      opponentIsDealer: riichiOpp?.isDealer ?? false,
      opponentMelds: oppMelds,
    );
    notifyListeners();
  }

  /// The posed hand as a win, or null when it is not a complete hand: your
  /// own tiles with a winning tile picked out of them ([Scenario.winType], the
  /// last one placed unless chosen), or 13 tiles that win on the tile on
  /// offer. A complete hand of your own that cannot be declared carries its
  /// [ScenarioWin.problem].
  ScenarioWin? _scoreWin() {
    final hand = scenario.hand;
    final Tile winTile;
    final bool tsumo;
    final bool fromOffer;
    if (scenario.isDiscardRead) {
      if (hand.isEmpty) return null;
      winTile = hand.lastWhere((t) => t.type == scenario.winType,
          orElse: () => hand.last);
      tsumo = scenario.winByTsumo;
      fromOffer = false;
    } else {
      final offered = scenario.offered;
      // A furiten hand cannot ron whatever it is worth, and a Gold on offer
      // can't be claimed at all.
      if (offered == null ||
          round.isFuriten(kHumanSeat) ||
          (ruleset.isFuzhou && round.isGold(offered.type))) {
        return null;
      }
      winTile = offered;
      tsumo = false;
      fromOffer = true;
    }

    final human = round.seats[kHumanSeat];
    final japanese = ruleset.isJapanese;
    // The situations a posed table can't know are read off the scenario for
    // the scoring, then put back.
    final (wasRiichi, wasIppatsu, wasReplacement) =
        (human.riichi, human.ippatsu, human.replacementDraw);
    final riichi =
        japanese && human.closed && (human.riichi || scenario.riichi);
    human.riichi = riichi;
    human.ippatsu = riichi && scenario.ippatsu;
    human.replacementDraw = japanese && tsumo && scenario.rinshan;
    final HandScore? score;
    try {
      score = round.scorePosedWin(kHumanSeat, winTile,
          isTsumo: tsumo, chankan: japanese && !tsumo && scenario.chankan);
    } finally {
      human.riichi = wasRiichi;
      human.ippatsu = wasIppatsu;
      human.replacementDraw = wasReplacement;
    }
    if (score == null) return null;

    String? problem;
    if (!score.valid) {
      problem = ruleset.isTaiwanese
          ? 'it is under the ${scenario.minimumPoints}-tai minimum'
          : japanese
              ? 'it has no yaku'
              : 'it does not score enough to win';
    } else if (ruleset.isHongKong && score.faan < scenario.minimumFaan) {
      problem = 'it is ${score.faan} faan, under the '
          '${scenario.minimumFaan}-faan minimum';
    } else if (ruleset.isSichuan &&
        human.voidSuit != null &&
        [...hand, if (fromOffer) winTile]
            .any((t) => t.type.isSuit && t.type.suit == human.voidSuit)) {
      problem = 'it still holds the suit you gave up';
    }
    // A tile on offer that does not win is the call question the guide
    // answers (pon, chi, pass), not a hand to explain.
    if (fromOffer && problem != null) return null;
    return ScenarioWin(
        score: score,
        winTile: winTile,
        byTsumo: tsumo,
        fromOffer: fromOffer,
        problem: problem);
  }

  static GuidedAction? _guidedFor(CallType t) => switch (t) {
        CallType.ron => GuidedAction.ron,
        CallType.chi => GuidedAction.chi,
        CallType.pon => GuidedAction.pon,
        CallType.kan => GuidedAction.kan,
        CallType.none => null,
      };

  /// Riichi needs a closed hand (concealed kans are fine) and a live wall.
  bool _canRiichi(SeatState s) =>
      ruleset.isJapanese &&
      !s.riichi &&
      s.closed &&
      scenario.wallRemaining >= 4;

  ({TileType type, bool isAdded, ActionAdvice advice})? _kanAdvice(
    SeatState human,
    EfficiencyValueContext context,
    List<int> visible,
    List<TileType> oppDiscards,
    List<TileType> passed,
    List<Meld> oppMelds,
  ) {
    final riichiOpp = _threatOpponent() != null;
    for (final type in round.closedKanTypes(kHumanSeat)) {
      return (
        type: type,
        isAdded: false,
        advice: _efficiency.adviseClosedKan(
          hand: human.hand,
          kanType: type,
          visibleCounts34: visible,
          context: context,
          opponentRiichi: riichiOpp,
        ),
      );
    }
    for (final type in round.addedKanTypes(kHumanSeat)) {
      return (
        type: type,
        isAdded: true,
        advice: _efficiency.adviseAddedKan(
          hand: human.hand,
          kanType: type,
          melds: human.melds,
          visibleCounts34: visible,
          context: context,
          opponentRiichi: riichiOpp,
          opponentDiscards: oppDiscards,
          passedDiscardsAfterRiichi: passed,
          opponentMelds: oppMelds,
        ),
      );
    }
    return null;
  }

  /// Build the [Round] the table widgets render, straight from [scenario].
  Round _poseRound({TileWall? playWall}) {
    final r = Round.posed(
      dealer: scenario.dealer,
      roundWind: scenario.roundWind,
      honba: scenario.honba,
      riichiSticks: scenario.riichiSticks,
      wall: playWall ??
          (ruleset.isSanma
              ? SanmaWall.posed(
                  remaining: scenario.wallRemaining.clamp(0, scenario.maxWall),
                  dora: scenario.dora,
                )
              : ruleset.isSichuan
                  ? SichuanWall.posed(
                      remaining:
                          scenario.wallRemaining.clamp(0, scenario.maxWall))
                  : ruleset.isFuzhou
                      ? FuzhouWall.posed(
                          remaining:
                              scenario.wallRemaining.clamp(0, scenario.maxWall),
                          gold: scenario.dora.isEmpty
                              ? null
                              : Tile(-100, scenario.dora.first))
                      : ruleset.isChineseStyle
                          ? HongKongWall.posed(
                              remaining: scenario.wallRemaining
                                  .clamp(0, scenario.maxWall))
                          : Wall.posed(
                              remaining: scenario.wallRemaining
                                  .clamp(0, scenario.maxWall),
                              dora: scenario.dora,
                            )),
      startingPoints: scenario.hasScores || ruleset.isSanma
          ? List.of(scenario.points)
          : List.filled(4, ruleset.startingPoints),
      ruleset: ruleset,
      minimumFaan: scenario.minimumFaan,
      minimumPoints: scenario.minimumPoints,
    );
    if (ruleset.isFuzhou && scenario.dora.isNotEmpty) {
      r.goldIndicator = Tile(-100, scenario.dora.first);
      r.goldTypes = scenario.goldTypes;
    }
    for (var i = 0; i < 4; i++) {
      final src = scenario.seats[i];
      final dst = r.seats[i];
      dst.goldDiscarded =
          ruleset.isFuzhou && src.pond.any((t) => r.isGold(t.type));
      dst.pond = List.of(src.pond);
      dst.allDiscards.addAll(src.pond);
      dst.melds = List.of(src.melds);
      dst.flowers = List.of(src.flowers);
      dst.kita = List.of(src.kita);
      dst.riichi = src.riichi;
      dst.riichiPondIndex = src.riichiPondIndex;
      dst.tsumogiriPond.addAll(src.tsumogiriAt);
      // A seat's void suit shows on the table once it is named; the guide
      // reads an opponent's only because the builder says it has been shown.
      dst.voidSuit = src.voidSuit;
      dst.voidRevealed = src.voidSuit != null;
      dst.out = src.out;
      dst.huOrder = src.out ? i + 1 : 0;
      dst.passedDiscardsAfterRiichi.addAll(scenario.passedAfterRiichi(i));
    }
    r.seats[kHumanSeat].hand = List.of(scenario.hand);
    // Opponents' concealed tiles are unknown to the guide; show face-down
    // backs at the right count so the table reads correctly.
    for (var i = 1; i < 4; i++) {
      // Sanma's empty seat across holds no hand.
      final concealed = !ruleset.seatIsActive(i)
          ? 0
          : ruleset.concealedHandSize - scenario.seats[i].melds.length * 3;
      r.seats[i].hand = [
        for (var k = 0; k < concealed; k++)
          Tile(-1000 - i * 20 - k, TileType.blank),
      ];
    }
    r.pendingDiscard = scenario.offered;
    r.pendingDiscardSeat = scenario.offeredFrom;
    // The offered tile is the cut itself, so it lands last in that pond;
    // otherwise the table pulses whatever tile the seat cut before it.
    final offered = scenario.offered;
    if (offered != null) r.seats[scenario.offeredFrom].pond.add(offered);
    return r;
  }

  /// A round to play the posed hand out on, under whichever rules the table
  /// is posed for: the posed table with real tiles in the opponents' hands
  /// and a wall of the tiles nobody has seen, trimmed to
  /// [Scenario.wallRemaining]. The same [rng] seed always deals the same wall,
  /// which is what lets a play-out be replayed.
  Round buildPlayRound(Random rng) {
    final r = ruleset;
    final counts = scenario.visibleCounts34();
    var id = 1000;

    // Every tile this game has that nobody has seen yet.
    //
    // Riichi and Sanma play one red five per suit; the one in each suit not
    // already on the table is among the tiles left (the first of that kind).
    final plain = <Tile>[
      for (var t = 0; t < (r.isSichuan ? 27 : 34); t++)
        if (!r.isSanma || SanmaRules.inWall(typeFrom34(t)))
          for (var k = counts[t]; k < kCopiesPerTile; k++)
            Tile(id++, typeFrom34(t),
                aka: k == counts[t] &&
                    r.isJapanese &&
                    typeFrom34(t).isSuit &&
                    typeFrom34(t).number == 5 &&
                    !scenario.akaUsed(typeFrom34(t))),
    ];
    final flowers = <Tile>[
      if (r.isChineseStyle && !r.isSichuan)
        for (final t in TileType.values.where((t) => t.isBonus))
          if (!scenario.seats.any((s) => s.flowers.any((f) => f.type == t)))
            Tile(id++, t),
    ];
    plain.shuffle(rng);

    // Opponents are dealt ordinary tiles; any flower stays in the wall for
    // someone to draw and expose.
    final hands = <int, List<Tile>>{};
    for (final i in r.activeSeats) {
      if (i == kHumanSeat) continue;
      final n = r.concealedHandSize - scenario.seats[i].melds.length * 3;
      hands[i] = plain.sublist(plain.length - n);
      plain.length -= n;
    }
    final pool = [...plain, ...flowers]..shuffle(rng);

    // The wall: the live tiles the scenario asked for, plus the hidden part
    // of the dead wall where the rules keep one.
    final dora = scenario.dora;
    final TileWall wall;
    if (r.isSanma) {
      // 14 dead tiles: the replacement draws, and the rest as dora/ura pairs.
      final pairs = (14 - SanmaRules.replacementDraws) ~/ 2;
      final replacements = [
        for (var i = 0; i < SanmaRules.replacementDraws; i++) pool.removeLast(),
      ];
      final indicators = <Tile>[];
      for (var i = 0; i < pairs; i++) {
        indicators.add(i < dora.length && dora[i] != TileType.blank
            ? Tile(-100 - i, dora[i])
            : pool.removeLast());
        indicators.add(pool.removeLast());
      }
      _trim(pool, scenario.wallRemaining);
      wall = SanmaWall.fromTiles(
          live: pool,
          replacements: replacements,
          indicators: indicators,
          // As many showing as were posed, up to the pairs the dead wall has.
          revealed: dora.length.clamp(1, pairs));
    } else if (r.isChineseStyle) {
      _trim(pool, scenario.wallRemaining);
      wall = r.isSichuan
          ? SichuanWall.fromTiles(pool)
          : r.isFuzhou
              ? FuzhouWall.fromTiles(pool,
                  gold: dora.isEmpty ? null : Tile(-100, dora.first))
              : r.isTaiwanese
                  ? TaiwaneseWall.fromTiles(pool)
                  : HongKongWall.fromTiles(pool);
    } else {
      _trim(pool, scenario.wallRemaining + 14 - dora.length.clamp(0, 5));
      wall = Wall.playable(unseen: pool, dora: dora, rng: rng);
    }

    final round = _poseRound(playWall: wall);
    for (final e in hands.entries) {
      round.seats[e.key].hand = sortByType(e.value);
    }
    for (var i = 0; i < 4; i++) {
      if (!r.seatIsActive(i)) round.seats[i].hand = [];
    }
    if (r.isSichuan) {
      // Every seat has named its void suit by now; those the builder left
      // blank take the one the guide would.
      for (final s in round.seats) {
        s.voidSuit ??= round.suggestVoidSuit(s.seat);
      }
    }
    round.beginPosedPlay();
    return round;
  }

  static void _trim(List<Tile> pool, int keep) {
    if (pool.length > keep) pool.length = keep < 0 ? 0 : keep;
  }

  /// Apply an edit and re-score in one step.
  void edit(void Function(Scenario s) change) {
    change(scenario);
    rebuild();
  }
}
