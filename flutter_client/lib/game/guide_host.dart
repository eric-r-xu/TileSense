/// The read-only surface the table and the TileSense guide panel render from.
///
/// Two things implement it: the live [GameController], and the scenario
/// builder's controller. Keeping the widgets on this interface rather than on
/// [GameController] is what lets the builder reuse the real table and the real
/// guide without inheriting a running game — no bots, no turn timer, no
/// telemetry, no autoplay.
library;

import 'package:flutter/foundation.dart';

import '../logic/efficiency_engine.dart';
import 'package:mahjong_core/round.dart';
import 'package:mahjong_core/tile.dart';
import 'mortal_advisor.dart' show MortalAdvice;
import 'sfx.dart' show Character;

/// A hanchan/game's lifecycle, independent of any one round's [RoundPhase] —
/// shared by the live game and the online game so neither has to redefine it.
enum GamePhase { playing, roundEnd, gameEnd }

/// The server's reading clock for one online result, as seen by this seat.
typedef ScoreReadingState = ({
  bool ready,
  bool paused,
  bool holding,
  Duration holdLeft,
  Duration readingLeft,
  DateTime receivedAt,
});

/// Who Auto-Play follows for your seat under riichi: the TileSense guide (the
/// default), or the Mortal bot, which falls back to the guide for any
/// decision it can't answer. It also decides which of the two orders the
/// guide panel's rows.
enum AutoplayBrain {
  tilesense('TileSense'),
  mortal('Model');

  const AutoplayBrain(this.label);
  final String label;
}

abstract class GuideHost implements Listenable {
  /// The table state being rendered.
  Round get round;

  /// The guide's current read of the human seat.
  EfficiencyReport get report;

  /// How hard the guide pushes. Exposed on the interface — rather than only on
  /// [GameController] — so the guide panel can carry its own copy of the dial
  /// and stay in sync with whatever else sets it (the app bar in the live game,
  /// the tool bar in the scenario builder).
  PlayStyle get playStyle;
  void setPlayStyle(PlayStyle value);

  /// Which hand the guide chases when two are worth the same — the second,
  /// independent dial. Carried on the interface for the same reason
  /// [playStyle] is: the panel and whatever else sets it stay in sync.
  HandFocus get handFocus;
  void setHandFocus(HandFocus value);

  /// Points or placement — the third, independent dial. Riichi only; see
  /// [Strategy].
  Strategy get strategy;
  void setStrategy(Strategy value);

  /// True while the human seat has a call (chi/pon/kan/ron) to answer.
  bool get awaitingHumanCall;
  CallOption? get humanCallOption;
  CallType? get recommendedCall;
  String? get recommendedCallReason;

  /// The kan the guide would take right now, if any.
  ({TileType type, bool isAdded, ActionAdvice advice})? get kanAdvice;

  /// What Mortal would do in your seat, for the panel's "Mortal decision"
  /// column; null hides the column (no MORTAL_URL, not riichi, not offline).
  MortalAdvice? get mortalAdvice;

  /// The opponent the safety scores refer to — null when nobody is in riichi.
  int? get safetyOpponentSeat;

  bool get humanFuriten;

  /// Whether the human seat is tenpai but no wait reaches the table's
  /// minimum off a discard — drives the under-minimum badge beside FURITEN.
  MinimumShortfall get humanMinimumShortfall;

  /// Discard animation cues: [discardSerial] ticks once per discard, and the
  /// other two describe that discard. A static table (the scenario builder)
  /// holds the serial at 0 so nothing ever animates.
  int get discardSerial;
  int? get lastDiscardSeat;
  bool get lastDiscardTsumogiri;

  /// Header stats: which hand of the round wind, and the honba count.
  int get handInWind;
  int get honba;

  /// Hong Kong only: how many hands in a row the current dealer has kept the
  /// seat (a win, or any exhaustive draw). Hong Kong scoring has no honba
  /// bonus, so this is a display-only counter shown in its place — riichi
  /// keeps using [honba] instead.
  int get dealerRepeat;

  /// Wall-clock deadline (epoch ms) for whoever [Round.turn] is to discard,
  /// or null when nobody's turn clock is running. Only the online table has
  /// one — offline play never rushes the human, and the scenario builder has
  /// no turn loop at all — so both report null and only the table's active
  /// placard, which already knows whose turn it is, needs to care.
  int? get turnDeadlineMs;

  /// The name shown for a seat in the UI — the fixed bot personas offline, a
  /// guest's display name (or "Bot" once taken over) online.
  String seatLabel(int seat);

  /// Which persona (portrait + voice) a seat renders as. Offline this is the
  /// fixed `kSeatCharacters` mapping; online it's whatever the seat's player
  /// picked (or the server assigned a bot), kept in sync across every client
  /// by the room roster itself.
  Character characterForSeat(int seat);
}

/// The turn-driving surface on top of [GuideHost]: everything the hand bar
/// and the between-round scoring panel need to act on the human seat's turn,
/// not just render the table. [GameController] (offline, three [SimpleBot]
/// opponents) and `OnlineGameController` (a WebSocket connection to the
/// multiplayer server) both implement it; the scenario builder does not — it
/// has no turn loop for these methods to act on.
abstract class TableGameHost implements GuideHost {
  bool get isHumanTurn;

  /// Wall-clock deadline (epoch ms) for answering the call (chi / pon / kan /
  /// ron) currently offered to the human, or null when no call is pending or
  /// no clock is running. Drives the countdown beside the call buttons; when
  /// it runs out the call is passed.
  int? get callDeadlineMs;
  bool get humanCanTsumo;
  bool get humanCanRiichi;
  List<TileType> get humanClosedKanTypes;
  List<TileType> get humanAddedKanTypes;

  /// Nine kinds of terminals/honors, on your own first uninterrupted draw —
  /// available to any seat, not just the dealer, riichi only.
  bool get humanCanDeclareKyuushu;

  void humanDiscard(Tile tile, {bool declareRiichi});
  void humanTsumo();
  void humanClosedKan(TileType type);
  void humanAddKan(TileType type);
  void humanPassFlowerWin();
  void humanDeclareKyuushu();

  /// Sanma: whether you may set a North aside as nukidora now, and doing so
  /// (see [Round.declareKita]). Never true outside sanma.
  bool get humanCanKita;
  void humanKita();

  /// Sichuan: whether the table is waiting for you to name your void suit,
  /// and naming it (0 man, 1 pin, 2 sou). Never true outside Sichuan.
  bool get awaitingHumanVoidSuit;
  void humanDeclareVoidSuit(int suit);

  /// The suit the guide would give up from your hand.
  int get suggestedVoidSuit;

  /// Answers the pending call. [chiLow] names which run a chi takes when
  /// several are possible (see [humanChiRuns]); left null it is the guide's
  /// best run, or the first one the hand can make.
  void answerCall(CallType choice, {TileType? chiLow});

  /// The lowest tile of every run the pending discard could be chowed into —
  /// 3456m offered 5m gives 345m, 456m and 567m. Empty when no call is pending.
  List<TileType> get humanChiRuns;

  /// The run the guide would chi, when it is recommending a chi at all.
  TileType? get recommendedChiRun;

  bool get soundOn;
  void setSoundOn(bool value);

  /// Declare ron/tsumo on your own the moment one is legal, instead of
  /// waiting for the button. On by default; toggled from the hand bar.
  bool get autoWin;
  void setAutoWin(bool value);

  /// Pass on every meld call (chi/pon/kan) another player's discard offers
  /// you, instead of waiting for the buttons. An offer that includes a ron is
  /// never passed: that is left to [autoWin], or to you. Off by default;
  /// toggled from the hand bar.
  bool get autoPass;
  void setAutoPass(bool value);

  /// Who Auto-Play follows; see [AutoplayBrain]. Only offered while
  /// [mortalAvailable].
  AutoplayBrain get autoplayBrain;
  void setAutoplayBrain(AutoplayBrain value);

  /// Whether Mortal can play here: riichi, offline, in an app built with
  /// MORTAL_URL.
  bool get mortalAvailable;

  GamePhase get phase;
  bool get paused;
  List<int> get tablePoints;

  /// Deals the next hand once the score panel has finished paging through a
  /// round's results.
  void continueFromRoundEnd();

  /// Abandons the game in progress and starts a fresh one. Online play has no
  /// use for this — leaving is "leave room" instead — so `OnlineGameController`
  /// implements it as a no-op.
  void newGame();

  /// Whether [undo] would take back one of your decisions this hand, and a
  /// short name for that decision ("5 Man", "Pon", "Pass") for the button.
  /// Solo play only: the online table belongs to everyone at it, so
  /// `OnlineGameController` never offers one.
  bool get canUndo;
  String? get undoLabel;
  void undo();
}
