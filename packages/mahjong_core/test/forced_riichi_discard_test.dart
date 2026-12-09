import 'package:mahjong_core/mahjong_core.dart';
import 'package:test/test.dart';

import 'sanma/helpers.dart';

void main() {
  const hand = '111p 456p 789s 234s 5z';

  for (final ruleset in [Ruleset.riichi, Ruleset.sanma]) {
    test('only a forced riichi draw is fast-tracked in ${ruleset.name}', () {
      final round = ruleset == Ruleset.sanma
          ? fixture()
          : Round(
              seed: 1,
              dealer: 0,
              roundWind: Wind.east,
              startingPoints: List.filled(4, 25000));
      setHand(round, 0, hand, drawn: '9p');
      expect(round.forcedRiichiDiscard(0), isNull);
      round.seats[0].riichi = true;
      expect(round.forcedRiichiDiscard(0), same(round.seats[0].drawn));
      setHand(round, 0, hand, drawn: '1p');
      expect(round.closedKanTypes(0), contains(TileType.pin1));
      expect(round.forcedRiichiDiscard(0), isNull);
      setHand(round, 0, hand, drawn: '5z');
      expect(round.canTsumo(0), isTrue);
      expect(round.forcedRiichiDiscard(0), isNull);
      setHand(round, 0, hand, drawn: '4z');
      expect(round.forcedRiichiDiscard(0),
          ruleset == Ruleset.sanma ? isNull : same(round.seats[0].drawn));
    });
  }
}
