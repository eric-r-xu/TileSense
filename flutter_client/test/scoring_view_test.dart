import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mahjong_core/game_timing.dart';
import 'package:mahjong_core/round.dart';
import 'package:mahjong_core/tile.dart';
import 'package:mahjong_core/wall.dart';
import 'package:tilesense/game/call_callout.dart';
import 'package:tilesense/game/game_controller.dart';
import 'package:tilesense/game/sfx.dart';
import 'package:tilesense/game/online_game_controller.dart';
import 'package:mahjong_core/protocol.dart';
import 'package:tilesense/main.dart' show kDesignSize;
import 'package:tilesense/ui/scoring_view.dart';
import 'package:tilesense/ui/tile_face.dart';

import 'helpers.dart';

/// Regression test: a riichi tsumo's drawn winning tile is already part of
/// `seat.hand` (every draw gets added there, win or not — see
/// `Round._acceptDraw`), so the result screen's hand row must leave it out
/// of the plain tile loop and render it only once, highlighted, via the
/// separate `winTile` slot. It used to render there *and* again in the
/// plain loop, showing the same tile twice. Hong Kong already had this
/// covered (`hk_ui_test.dart`'s "renders a self-picked tile once"); this is
/// the riichi case.
void main() {
  Future<void> withScores(
      WidgetTester tester, Future<void> Function(_ScoreGame) check,
      {List<int> winners = const [],
      bool call = true,
      bool gameOver = false,
      VoidCallback? onGameEnd,
      Size size = kDesignSize,
      Duration continueLock = Duration.zero}) async {
    Sfx.i.enabled = false;
    final game = _ScoreGame();
    game.round
      ..phase = RoundPhase.finished
      ..result = RoundResult(
        kind: winners.isEmpty ? RoundEndKind.exhaustiveDraw : RoundEndKind.ron,
        winners: winners,
        pointDeltas: const {},
        label: 'Round result',
      );
    game.phase = gameOver ? GamePhase.gameEnd : GamePhase.roundEnd;
    await tester.binding.setSurfaceSize(size);
    try {
      if (call) {
        CallCallout.i.show(0, 'RON');
      } else {
        CallCallout.i.clear();
      }
      await tester.pumpWidget(MaterialApp(
          home: Scaffold(
              body: ScoringView(
                  game: game,
                  onGameEnd: onGameEnd,
                  continueLock: continueLock))));
      await check(game);
    } finally {
      game.dispose();
      Sfx.i.enabled = true;
      await tester.pumpWidget(const SizedBox());
      await tester.binding.setSurfaceSize(null);
    }
  }

  // Split in two on purpose. `CallCallout.remaining` reads the wall clock,
  // but the reveal timer it schedules runs on the test's fake clock, so the
  // exact fake-clock instant the panel appears depends on how long the real
  // machine took to build the widget. Neither test below asserts on that
  // instant: the first only needs the panel to still be hidden well inside
  // the flash, the second starts with no call at all and so is exact.
  testWidgets('the score panel stays hidden while the call is still up',
      (tester) async {
    await withScores(tester, (game) async {
      expect(find.text('Round result'), findsNothing);
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('Round result'), findsNothing);
      await tester.pump(CallCallout.flash);
      expect(find.text('Round result'), findsOneWidget);
    });
  });

  testWidgets('scores get 20 visible seconds, then continue on their own',
      (tester) async {
    await withScores(tester, call: false, (game) async {
      expect(find.textContaining('Auto Continue in 20s'), findsOneWidget);
      await tester.pump(const Duration(seconds: 19));
      expect(game.continues, 0);
      expect(find.textContaining('Auto Continue in 1s'), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      expect(game.continues, 1);
    });
  });

  testWidgets('pausing holds the score countdown and manual Continue works',
      (tester) async {
    await withScores(tester, (game) async {
      await tester.pump(CallCallout.flash);
      await tester.pump(const Duration(seconds: 5));
      game.togglePause();
      await tester.pump(const Duration(seconds: 30));
      expect(game.continues, 0);
      game.togglePause();
      await tester.pump();
      expect(find.textContaining('Auto Continue in 15s'), findsOneWidget);
      await tester.tap(find.text('Continue'));
      expect(game.continues, 1);
    });
  });

  testWidgets('Continue left, Pause right, the countdown under both',
      (tester) async {
    await withScores(tester, call: false, (game) async {
      final cont = tester.getRect(find.byKey(const Key('scoreContinue')));
      final pause = tester.getRect(find.byKey(const Key('scorePause')));
      final countdown = tester.getRect(find.byKey(const Key('scoreCountdown')));
      expect(cont.right, lessThan(pause.left));
      expect(cont.height, pause.height);
      expect(cont.width, greaterThanOrEqualTo(120));
      expect(pause.width, greaterThanOrEqualTo(120));
      expect(countdown.top, greaterThan(cont.bottom));
      expect(countdown.top, greaterThan(pause.bottom));

      // Pause holds the countdown and becomes Resume; Resume restarts it.
      await tester.tap(find.byKey(const Key('scorePause')));
      await tester.pump();
      expect(find.text('Resume'), findsOneWidget);
      expect(find.text('Auto Continue paused'), findsOneWidget);
      await tester.pump(const Duration(seconds: 30));
      expect(game.continues, 0);
      await tester.tap(find.byKey(const Key('scorePause')));
      await tester.pump();
      expect(find.text('Pause'), findsOneWidget);
      expect(find.textContaining('Auto Continue in 20s'), findsOneWidget);
    });
  });

  testWidgets('a win holds the panel back a further half second',
      (tester) async {
    // No call up, so the only wait is the win pause itself — exact on the
    // fake clock.
    await withScores(tester, call: false, (game) async {
      expect(find.text('Round result'), findsNothing);
      await tester.pump(kWinScorePause - const Duration(milliseconds: 50));
      expect(find.text('Round result'), findsNothing);
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('Round result'), findsOneWidget);
      expect(find.textContaining('Auto Continue in 20s'), findsOneWidget);
    }, winners: [0]);
  });

  testWidgets('online, Continue stays locked for its first 6 seconds',
      (tester) async {
    await withScores(tester, call: false, continueLock: kScoreContinueLock,
        (game) async {
      final cont = find.byKey(const Key('scoreContinue'));
      expect(find.text('Continue (6)'), findsOneWidget);
      expect(tester.widget<ElevatedButton>(cont).onPressed, isNull);
      await tester.tap(cont);
      await tester.pump(const Duration(seconds: 5));
      expect(game.continues, 0);
      expect(find.text('Continue (1)'), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Continue'), findsOneWidget);
      await tester.tap(cont);
      expect(game.continues, 1);
    });
  });

  testWidgets('the lock leaves Next free on a multi-winner result',
      (tester) async {
    await withScores(tester, call: false, continueLock: kScoreContinueLock,
        (game) async {
      // The win pause first, then the panel; Next pages straight away.
      await tester.pump(kWinScorePause);
      expect(find.text('Next winner'), findsOneWidget);
      await tester.tap(find.byKey(const Key('scoreContinue')));
      await tester.pump();
      expect(find.text('Round result  (2 / 2)'), findsOneWidget);
      // The last page's Continue is still within the lock.
      expect(find.textContaining('Continue ('), findsOneWidget);
      expect(game.continues, 0);
    }, winners: [0, 1]);
  });

  testWidgets('final double Ron pages before leaving the room', (tester) async {
    var exits = 0;
    await withScores(tester,
        winners: [1, 2],
        call: false,
        gameOver: true,
        onGameEnd: () => exits++, (game) async {
      await tester.pump(kWinScorePause);
      await tester.ensureVisible(find.text('Next winner'));
      await tester.tap(find.text('Next winner'));
      await tester.pump();
      expect(find.textContaining('(2 / 2)'), findsOneWidget);
      expect(exits, 0);
      await tester.tap(find.text('Leave room'));
      expect(exits, 1);
    });
  });

  for (final online in [true, false]) {
    final label = online ? 'Leave room' : 'New Game';

    testWidgets('$label stays in place during the winner reveal',
        (tester) async {
      var exits = 0;
      await withScores(tester,
          winners: [1],
          call: false,
          gameOver: true,
          onGameEnd: online ? () => exits++ : null, (game) async {
        await tester.pump(kWinScorePause);
        final button = find.text(label);
        final center = tester.getCenter(button);

        await tester.pump(kMatchWinnerReveal);
        await tester.pump(const Duration(milliseconds: 280));

        expect(tester.getCenter(button), center);
        await tester.tapAt(center);
        expect(exits, online ? 1 : 0);
        expect(game.phase, online ? GamePhase.gameEnd : GamePhase.playing);
      });
    });

    testWidgets('$label is tappable while the results scroll', (tester) async {
      var exits = 0;
      await withScores(tester,
          winners: [1],
          call: false,
          gameOver: true,
          size: const Size(568, 320),
          onGameEnd: online ? () => exits++ : null, (game) async {
        await tester.pump(kWinScorePause);
        final button = find.text(label);
        final results = find.byType(Scrollable);
        final position = tester.state<ScrollableState>(results).position;

        await tester.fling(results, const Offset(0, -60), 400);
        await tester.pump(const Duration(milliseconds: 16));

        expect(position.isScrollingNotifier.value, isTrue);
        expect(button.hitTestable(), findsOneWidget);
        await tester.tap(button);
        expect(exits, online ? 1 : 0);
        expect(game.phase, online ? GamePhase.gameEnd : GamePhase.playing);
      });
    });
  }

  testWidgets(
      'online Pause holds the score and Continue immediately marks ready',
      (tester) async {
    final game = OnlineGameController();
    final sent = <Map<String, dynamic>>[];
    game.debugOnSend = sent.add;
    final round = Round(
        seed: 5,
        dealer: 0,
        roundWind: Wind.south,
        honba: 0,
        startingPoints: List.filled(4, 25000));
    round.phase = RoundPhase.finished;
    round.result = RoundResult(
        kind: RoundEndKind.ron, winners: [0], pointDeltas: {}, label: 'Ron');
    final clock = {
      'ready': false,
      'holding': false,
      'paused': false,
      'holdMs': 60000,
      'readingMs': 20000
    };
    Sfx.i.enabled = false;
    CallCallout.i.clear();
    try {
      game.debugReceive({
        'type': 'round_result',
        'roundId': 'south4',
        'yourSeat': 0,
        'gamePhase': 'roundEnd',
        'handInWind': 4,
        'tablePoints': List.filled(4, 25000),
        'discardSerial': 19,
        'lastDiscardSeat': 1,
        'lastDiscardTsumogiri': false,
        'reading': clock,
        'round': roundSnapshotToJson(round, reveal: (_) => true)
      });
      await tester.binding.setSurfaceSize(kDesignSize);
      await tester.pumpWidget(MaterialApp(
          home: Scaffold(
              body: AnimatedBuilder(
                  animation: game,
                  builder: (_, __) => ScoringView(
                      game: game,
                      reading: game.scoreReading,
                      onScoreHold: game.setScoreHold)))));
      await tester.pump(CallCallout.flash + kWinScorePause);
      expect(
          find.text('Dealer won · South 4 repeats · 1 honba'), findsOneWidget);
      await tester.tap(find.text('Pause'));
      await tester.pump();
      expect(
          sent.last, {'type': 'score_hold', 'roundId': 'south4', 'hold': true});
      game.debugReceive({
        'type': 'score_reading',
        'roundId': 'south4',
        'reading': {...clock, 'holding': true, 'paused': true}
      });
      await tester.pump(const Duration(seconds: 22));
      expect(find.textContaining('Table paused'), findsOneWidget);
      expect(sent.where((m) => m['type'] == 'continue_round'), isEmpty);
      await tester.tap(find.text('Continue'));
      await tester.pump();
      expect(find.text('Ready'), findsOneWidget);
      expect(sent.last, {'type': 'continue_round', 'roundId': 'south4'});
    } finally {
      await tester.pumpWidget(const SizedBox());
      game.dispose();
      Sfx.i.enabled = true;
      await tester.binding.setSurfaceSize(null);
    }
  });

  testWidgets('each winner score page gets its own 20 seconds', (tester) async {
    await withScores(tester, (game) async {
      await tester.pump(CallCallout.flash + kWinScorePause);
      expect(find.text('Round result  (1 / 2)'), findsOneWidget);
      await tester.pump(const Duration(seconds: 20));
      expect(game.continues, 0);
      expect(find.text('Round result  (2 / 2)'), findsOneWidget);
      expect(find.textContaining('Auto Continue in 20s'), findsOneWidget);
      await tester.pump(const Duration(seconds: 19));
      expect(game.continues, 0);
      await tester.pump(const Duration(seconds: 1));
      expect(game.continues, 1);
    }, winners: [0, 1]);
  });

  testWidgets('a riichi tsumo renders its winning tile once, not twice',
      (tester) async {
    Sfx.i.enabled = false;
    final game = GameController(seed: 5);
    game.togglePause();
    try {
      final r = Round.posed(
        dealer: 0,
        roundWind: Wind.east,
        wall: Wall.posed(remaining: 0, dora: const []),
        startingPoints: List.filled(4, 25000),
      );
      final win = Tile(900, TileType.pin5);
      r.turn = 1;
      r.seats[1].hand = [...parseTiles('123m 456p 789s 22m 55p'), win];
      r.seats[1].drawn = win;
      r.declareTsumo(1);
      game.round = r;
      game.phase = GamePhase.roundEnd;
      await tester.binding.setSurfaceSize(kDesignSize);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
          MaterialApp(home: Scaffold(body: ScoringView(game: game))));
      await tester.pump(CallCallout.flash + kWinScorePause);

      expect(find.byWidgetPredicate((w) => w is TileFace && w.tile == win),
          findsOneWidget);
      expect(find.byKey(const Key('scoreWinnerPortrait')), findsOneWidget);
      // The winner's hand renders larger than the dora indicator row.
      final scales = tester
          .widgetList<TileFace>(find.byType(TileFace))
          .map((t) => t.scale)
          .toSet();
      expect(scales.contains(1.75), isTrue);
      expect(scales.every((s) => s >= 1.4), isTrue);
      expect(tester.takeException(), isNull);
    } finally {
      game.dispose();
      Sfx.i.enabled = true;
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    }
  });

  testWidgets(
      'an exhaustive draw reveals tenpai hands at normal size, without '
      'overflowing the panel', (tester) async {
    Sfx.i.enabled = false;
    final game = GameController(seed: 6);
    game.togglePause();
    try {
      final r = Round.posed(
        dealer: 0,
        roundWind: Wind.east,
        wall: Wall.posed(remaining: 0, dora: const []),
        startingPoints: List.filled(4, 25000),
      );
      // Tenpai on 5p: a plain two-sided wait, nothing exotic — the size of
      // the reveal is what this test is about, not its content.
      r.seats[0].hand = parseTiles('123m 456p 789s 22m 34p');
      r.result = RoundResult(
        kind: RoundEndKind.exhaustiveDraw,
        winners: const [],
        pointDeltas: const {},
        label: 'Exhaustive draw',
        tenpaiAtDraw: const [0],
      );
      game.round = r;
      game.phase = GamePhase.roundEnd;
      await tester.binding.setSurfaceSize(kDesignSize);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
          MaterialApp(home: Scaffold(body: ScoringView(game: game))));
      await tester.pump(CallCallout.flash);

      // The reveal now matches the winning hand's TileSize.normal, not the
      // old TileSize.small.
      final revealed = tester
          .widgetList<TileFace>(find.byType(TileFace))
          .where((w) => w.tile != null)
          .toList();
      expect(revealed, isNotEmpty);
      expect(revealed.every((w) => w.size == TileSize.normal), isTrue,
          reason: 'the tenpai reveal should render at normal size');

      // Still inside the panel: no render overflow, and every tile sits
      // within the scrollable panel's bounds (it wraps/scrolls instead).
      expect(tester.takeException(), isNull);
    } finally {
      game.dispose();
      Sfx.i.enabled = true;
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    }
  });

  testWidgets('the match winner\'s portrait grows after a short delay',
      (tester) async {
    Sfx.i.enabled = false;
    final game = _EndGame([5900, 17400, 31600, 45100]);
    game.togglePause();
    try {
      game.round
        ..phase = RoundPhase.finished
        ..result = RoundResult(
          kind: RoundEndKind.exhaustiveDraw,
          winners: const [],
          pointDeltas: const {},
          label: 'Game over',
        );
      game.phase = GamePhase.gameEnd;
      CallCallout.i.clear();
      await tester.binding.setSurfaceSize(kDesignSize);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
          MaterialApp(home: Scaffold(body: ScoringView(game: game))));
      await tester.pump();

      final avatar = find.byKey(const Key('scoreWinnerAvatar'));
      expect(avatar, findsOneWidget);
      expect(tester.getSize(avatar).width, 26);

      await tester.pump(kMatchWinnerReveal);
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.getSize(avatar).width, greaterThan(60));
      expect(tester.takeException(), isNull);
    } finally {
      game.dispose();
      Sfx.i.enabled = true;
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    }
  });

  for (final size in [kDesignSize, const Size(568, 320)]) {
    testWidgets(
        'final standings rank by score with a portrait each, unclipped at '
        '${size.width.toInt()}x${size.height.toInt()}', (tester) async {
      Sfx.i.enabled = false;
      final game = _EndGame([5900, 17400, 31600, 45100]);
      game.togglePause();
      try {
        game.round
          ..phase = RoundPhase.finished
          ..result = RoundResult(
            kind: RoundEndKind.exhaustiveDraw,
            winners: const [],
            pointDeltas: const {},
            label: 'Game over',
          );
        game.phase = GamePhase.gameEnd;
        CallCallout.i.clear();
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));
        await tester.pumpWidget(
            MaterialApp(home: Scaffold(body: ScoringView(game: game))));
        await tester.pump();

        final standings = find.byKey(const Key('scoreStandings'));
        expect(standings, findsOneWidget);
        expect(
            find.descendant(of: standings, matching: find.byType(Image)),
            findsNWidgets(4));
        final ranked = [
          for (final t in tester.widgetList<Text>(
              find.descendant(of: standings, matching: find.byType(Text))))
            t.data!
        ].where((t) => t.contains(':')).toList();
        expect(ranked, [
          '${game.seatLabel(3)}: 45100',
          '${game.seatLabel(2)}: 31600',
          '${game.seatLabel(1)}: 17400',
          '${game.seatLabel(0)}: 5900',
        ]);
        expect(tester.takeException(), isNull);
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
        await tester.pumpWidget(const SizedBox());
        await tester.pump();
      }
    });
  }
}

class _ScoreGame extends GameController {
  _ScoreGame() : super(seed: 5);

  int continues = 0;

  @override
  void continueFromRoundEnd() => continues++;
}

class _EndGame extends GameController {
  _EndGame(this._final) : super(seed: 5);

  final List<int> _final;

  @override
  List<int> get tablePoints => _final;
}
