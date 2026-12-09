import 'package:flutter_test/flutter_test.dart';
import 'package:mahjong_core/mjai.dart';
import 'package:mahjong_core/round.dart';
import 'package:mahjong_core/ruleset.dart';
import 'package:mahjong_core/tile.dart';
import 'package:tilesense/game/game_controller.dart';
import 'package:tilesense/game/guide_host.dart';
import 'package:tilesense/game/mortal_advisor.dart';
import 'package:tilesense/game/sfx.dart';

import 'helpers.dart';

/// Mortal without a sidecar: records which seats ask, and answers [reply]
/// (or throws, when [reply] is null).
class _FakeMortal extends MortalAdvisor {
  _FakeMortal([this.reply]) : super('http://unused');
  final Map<String, Object?>? reply;
  final asked = <int>{};
  final hanchans = <bool>{};
  final players = <int>{};

  @override
  Future<Map<String, Object?>> ask(int seat, List<MjaiEvent> events,
      {bool hanchan = true}) async {
    asked.add(seat);
    hanchans.add(hanchan);
    players.add((events.first['tehais'] as List).length);
    return reply ?? (throw StateError('sidecar down'));
  }
}

/// Mortal that, for your seat, always cuts the tile just drawn and passes
/// every call: play no guide would copy move for move.
class _TsumogiriMortal extends MortalAdvisor {
  _TsumogiriMortal() : super('http://unused');
  final asked = <int>{};

  @override
  Future<Map<String, Object?>> ask(int seat, List<MjaiEvent> events,
      {bool hanchan = true}) async {
    asked.add(seat);
    final last = events.last;
    if (last['type'] == 'tsumo' && last['actor'] == seat) {
      return {
        'reaction': {
          'type': 'dahai',
          'actor': seat,
          'pai': last['pai'],
          'tsumogiri': true,
        },
      };
    }
    return {'reaction': null};
  }
}

void main() {
  /// Seat 1 on its turn holding [hand] and having drawn [drawn].
  Round turnFor(String hand, String drawn) {
    final game = GameController(seed: 4);
    addTearDown(game.dispose);
    final round = game.round;
    final tile = parseTiles(drawn).single;
    round.seats[1]
      ..hand = [...parseTiles(hand), tile]
      ..drawn = tile
      ..melds = [];
    round.turn = 1;
    round.phase = RoundPhase.discarding;
    return round;
  }

  Map<String, Object?> dahai(String pai, {bool tsumogiri = false}) =>
      {'type': 'dahai', 'actor': 1, 'pai': pai, 'tsumogiri': tsumogiri};

  group('MortalMove.turn', () {
    test('cuts the tile Mortal names, and the drawn one when it says so', () {
      final round = turnFor('123m 456m 789m 11p 45s', '9s');
      final cut = MortalMove.turn({'reaction': dahai('1m')}, round, 1);
      expect(cut.discard!.type, TileType.man1);
      expect(cut.riichi, isFalse);
      final drawn = MortalMove.turn(
          {'reaction': dahai('9s', tsumogiri: true)}, round, 1);
      expect(drawn.discard, same(round.seats[1].drawn));
    });

    test('a riichi plays the discard the sidecar paired with it', () {
      final round = turnFor('123m 456m 789m 11p 45s', '9s');
      final move = MortalMove.turn({
        'reaction': {'type': 'reach', 'actor': 1},
        'riichi_discard': dahai('9s'),
      }, round, 1);
      expect(move.riichi, isTrue);
      expect(move.discard!.type, TileType.sou9);
    });

    test('a move the table does not offer is refused', () {
      final round = turnFor('123m 456m 789m 11p 45s', '9s');
      expect(() => MortalMove.turn({'reaction': dahai('C')}, round, 1),
          throwsStateError);
      expect(() => MortalMove.turn({'reaction': null}, round, 1),
          throwsStateError);
    });
  });

  group('MortalMove.call', () {
    /// Seat 0 discards 4m to seat 1, who holds 35m (a chi) and 44m (a pon).
    Round callFor() {
      final game = GameController(seed: 4);
      addTearDown(game.dispose);
      final round = game.round;
      final fed = parseTiles('4m').single;
      round.seats[1]
        ..hand = parseTiles('35m 44m 789m 11p 45s 9s')
        ..drawn = null
        ..melds = [];
      round.seats[0]
        ..hand = [...parseTiles('123p 456p 789p 111s 2s'), fed]
        ..drawn = fed;
      round.turn = 0;
      round.phase = RoundPhase.discarding;
      round.discard(0, fed);
      return round;
    }

    test('a chi names its run by the lowest tile', () {
      final round = callFor();
      final call = MortalMove.call({
        'reaction': {'type': 'chi', 'actor': 1, 'target': 0, 'pai': '4m',
          'consumed': ['3m', '5m']},
      }, round, 1, {CallType.chi, CallType.pon});
      expect(call.call, CallType.chi);
      expect(call.chiLow, TileType.man3);
    });

    test('no reaction is a pass; a call not offered is refused', () {
      final round = callFor();
      expect(MortalMove.call({'reaction': null}, round, 1, {CallType.pon}).call,
          CallType.none);
      expect(
          () => MortalMove.call({
                'reaction': {'type': 'pon', 'actor': 1}
              }, round, 1, {CallType.chi}),
          throwsStateError);
    });
  });

  group('routing', () {
    const seats = [
      Character.orderic,
      Character.saeko,
      Character.hubert,
      Character.astaroth,
    ];

    /// Plays [game] until [hands] hands have ended, failing if it stalls.
    Future<void> playHands(WidgetTester tester, GameController game,
        {int hands = 1}) async {
      game
        ..setFastMode(true)
        ..setAutoplay(true);
      var ended = 0;
      for (var i = 0; i < 3000 && ended < hands; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        if (game.phase != GamePhase.playing) {
          ended++;
          if (game.phase == GamePhase.roundEnd) game.continueFromRoundEnd();
        }
      }
      expect(ended, hands, reason: 'the game stalled');
    }

    testWidgets('a forced riichi discard takes 300 ms and skips Mortal',
        (tester) async {
      final mortal = _FakeMortal();
      final game = GameController(seed: 7, seatCharacters: seats, mortal: mortal);
      try {
        game.togglePause();
        await tester.pump(const Duration(seconds: 2));
        final round = game.round;
        final hand = parseTiles('111p 456p 789s 234s E 9p');
        final drawn = hand.last;
        round.seats[1]
          ..hand = hand
          ..drawn = drawn
          ..riichi = true;
        round.turn = 1;
        round.phase = RoundPhase.discarding;
        game.togglePause();
        await tester.pump(const Duration(milliseconds: 299));
        expect(round.seats[1].allDiscards, isEmpty);
        await tester.pump(const Duration(milliseconds: 1));
        expect(round.seats[1].allDiscards.single, same(drawn));
        expect(mortal.asked, isNot(contains(1)));
      } finally {
        game.dispose();
      }
    });

    testWidgets('every bot asks Mortal, and a failing Mortal falls back',
        (tester) async {
      Sfx.i.enabled = false;
      final mortal = _FakeMortal(); // always fails: SimpleBot plays her
      final game =
          GameController(seed: 7, seatCharacters: seats, mortal: mortal);
      try {
        await playHands(tester, game);
        // Seat 0 is you: the guide column asks about your first turn. Every
        // bot (seats 1-3) asks, whoever it shows: Saeko on this Mortal, the
        // others on the fine-tune, which this app was not built with, so it
        // is this Mortal that answers for them too.
        expect(mortal.asked.difference({kHumanSeat}), {1, 2, 3});
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }
    });

    testWidgets('an East-only game tells Mortal it ends after East',
        (tester) async {
      Sfx.i.enabled = false;
      final mortal = _FakeMortal();
      final game = GameController(
          seed: 7, seatCharacters: seats, mortal: mortal, hanchan: false);
      try {
        await playHands(tester, game);
        expect(mortal.hanchans, {false});
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }
    });

    testWidgets('a hanchan tells Mortal it is one', (tester) async {
      Sfx.i.enabled = false;
      final mortal = _FakeMortal();
      final game =
          GameController(seed: 7, seatCharacters: seats, mortal: mortal);
      try {
        await playHands(tester, game);
        expect(mortal.hanchans, {true});
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }
    });

    testWidgets('an unplayable reply also falls back, without stalling',
        (tester) async {
      Sfx.i.enabled = false;
      final mortal = _FakeMortal({'reaction': null});
      final game =
          GameController(seed: 7, seatCharacters: seats, mortal: mortal);
      try {
        await playHands(tester, game);
        // Seat 0 is you: the guide column asks about your first turn. Every
        // bot (seats 1-3) asks, whoever it shows: Saeko on this Mortal, the
        // others on the fine-tune, which this app was not built with, so it
        // is this Mortal that answers for them too.
        expect(mortal.asked.difference({kHumanSeat}), {1, 2, 3});
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }
    });

    testWidgets('sanma asks the sanma Mortal with mjai seats 0-2',
        (tester) async {
      Sfx.i.enabled = false;
      final mortal = _FakeMortal();
      // Seat 2 is sanma's empty seat; Saeko sits on the left, seat 3, and
      // Grant on the right, seat 1: both bots play the sanma Mortal.
      final game = GameController(
          seed: 7,
          seatCharacters: const [
            Character.orderic,
            Character.grant,
            Character.hubert,
            Character.saeko,
          ],
          mortal: mortal,
          ruleset: Ruleset.sanma);
      try {
        expect(game.mortalAvailable, isTrue);
        await playHands(tester, game);
        // You are mjai seat 0; the bots' seats 1 and 3 are mjai seats 1 and 2.
        expect(mortal.asked.difference({kHumanSeat}), {1, 2});
        expect(mortal.players, {3});
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }
    });

    testWidgets('Saeko stays on SimpleBot under Hong Kong rules',
        (tester) async {
      Sfx.i.enabled = false;
      final mortal = _FakeMortal();
      final game = GameController(
          seed: 7,
          seatCharacters: seats,
          mortal: mortal,
          ruleset: Ruleset.hongKong);
      try {
        await playHands(tester, game);
        expect(mortal.asked, isEmpty);
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }
    });
  });

  group('Auto-Play on the Mortal bot', () {
    /// Plays your seat on Auto-Play for [turns] of your discards, returning
    /// how many of them were the tile just drawn.
    Future<(int, int)> playYourTurns(WidgetTester tester, GameController game,
        {int turns = 8}) async {
      game
        ..setFastMode(true)
        ..setAutoplay(true);
      var mine = 0, cutDrawn = 0;
      var seen = game.round.seats[kHumanSeat].allDiscards.length;
      for (var i = 0; i < 4000 && mine < turns; i++) {
        final drawn = game.round.seats[kHumanSeat].drawn;
        await tester.pump(const Duration(milliseconds: 50));
        if (game.phase != GamePhase.playing) {
          if (game.phase == GamePhase.roundEnd) game.continueFromRoundEnd();
          seen = game.round.seats[kHumanSeat].allDiscards.length;
          continue;
        }
        final discards = game.round.seats[kHumanSeat].allDiscards;
        if (discards.length > seen) {
          mine++;
          if (drawn != null && discards.last.id == drawn.id) cutDrawn++;
          seen = discards.length;
        }
      }
      return (mine, cutDrawn);
    }

    testWidgets("plays Mortal's moves for your seat", (tester) async {
      Sfx.i.enabled = false;
      final mortal = _TsumogiriMortal();
      final game = GameController(seed: 9, mortal: mortal)
        ..setAutoplayBrain(AutoplayBrain.mortal);
      try {
        final (mine, cutDrawn) = await playYourTurns(tester, game);
        expect(mine, 8);
        expect(cutDrawn, mine, reason: 'every discard was Mortal\'s');
        expect(mortal.asked, contains(kHumanSeat));
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }
    });

    testWidgets('falls back to the guide when Mortal fails', (tester) async {
      Sfx.i.enabled = false;
      final game = GameController(seed: 9, mortal: _FakeMortal())
        ..setAutoplayBrain(AutoplayBrain.mortal);
      try {
        final (mine, cutDrawn) = await playYourTurns(tester, game);
        expect(mine, 8, reason: 'the guide kept playing your seat');
        expect(cutDrawn, lessThan(mine),
            reason: 'the guide, not a tsumogiri bot, chose the discards');
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }
    });

    testWidgets('mortalParts hands Mortal only the decisions it names',
        (tester) async {
      Sfx.i.enabled = false;
      final mortal = _TsumogiriMortal();
      final game = GameController(seed: 9, mortal: mortal)
        ..mortalParts = {MortalPart.discard};
      try {
        final (mine, cutDrawn) = await playYourTurns(tester, game);
        expect(mine, 8);
        expect(cutDrawn, mine, reason: 'every discard was Mortal\'s');
        expect(mortal.asked, contains(kHumanSeat));
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }

      final callsOnly = GameController(seed: 9, mortal: _TsumogiriMortal())
        ..mortalParts = {MortalPart.calls};
      try {
        final (mine, cutDrawn) = await playYourTurns(tester, callsOnly);
        expect(mine, 8);
        expect(cutDrawn, lessThan(mine),
            reason: 'the guide, not Mortal, chose the discards');
      } finally {
        callsOnly.dispose();
        Sfx.i.enabled = true;
      }
    });

    testWidgets('with TileSense chosen, Auto-Play never asks Mortal to move',
        (tester) async {
      Sfx.i.enabled = false;
      final mortal = _TsumogiriMortal();
      final game = GameController(seed: 9, mortal: mortal);
      try {
        final (mine, cutDrawn) = await playYourTurns(tester, game);
        expect(mine, 8);
        expect(cutDrawn, lessThan(mine));
      } finally {
        game.dispose();
        Sfx.i.enabled = true;
      }
    });
  });
}
