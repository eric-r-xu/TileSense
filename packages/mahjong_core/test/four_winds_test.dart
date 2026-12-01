import 'package:mahjong_core/mahjong_core.dart';
import 'package:test/test.dart';

void main() {
  Round deal(int seed) => Round(
      seed: seed,
      dealer: 0,
      roundWind: Wind.south,
      riichiSticks: 2,
      honba: 1,
      startingPoints: List.filled(4, 25000));

  void discard(Round round, TileType type) {
    final seat = round.turn;
    round.discard(
        seat, round.legalDiscards(seat).firstWhere((t) => t.type == type));
    if (round.phase == RoundPhase.callOffer) round.resolveCalls({});
  }

  for (final (wind, seed) in [
    (TileType.ton, 710),
    (TileType.nan, 580),
    (TileType.shaa, 313),
    (TileType.pei, 2125)
  ]) {
    test('four opening ${wind.name} discards abort with no payment', () {
      final round = deal(seed);
      for (var i = 0; i < 4; i++) {
        expect(round.finished, isFalse);
        discard(round, wind);
      }
      expect(round.result!.kind, RoundEndKind.abortiveDraw);
      expect(round.result!.pointDeltas.values, everyElement(0));
      expect(round.riichiSticks, 2);
    });
  }

  test('a different fourth discard leaves the hand in play', () {
    final round = deal(710);
    for (var i = 0; i < 3; i++) {
      discard(round, TileType.ton);
    }
    discard(
        round, round.legalDiscards(3).firstWhere((t) => !t.type.isWind).type);
    expect(round.finished, isFalse);
  });

  test('matching dragons are ordinary discards', () {
    final round = deal(135);
    for (var i = 0; i < 4; i++) {
      discard(round, TileType.haku);
    }
    expect(round.finished, isFalse);
  });

  test('a concealed kan interrupts four otherwise identical first discards',
      () {
    // A real deal with one North in every seat and four 1-sou for the dealer.
    final round = deal(18693);
    round.closedKan(0, TileType.sou1);
    if (round.phase == RoundPhase.callOffer) round.resolveCalls({});
    for (var i = 0; i < 4; i++) {
      discard(round, TileType.pei);
    }
    expect(round.finished, isFalse);
  });
}
