import 'dart:async';
import 'package:test/test.dart';
import 'package:tilesense_mp/score_reading.dart';

void main() {
  const long = Duration(minutes: 1);

  test('all connected humans can ready immediately, including while holding',
      () async {
    final score = ScoreReading(long, long, () {});
    addTearDown(score.finish);
    score.setHolding(0, true);
    score.ready(1, [0, 1]);
    score.ready(1, [0, 1]);
    expect(score.stateFor(0)['paused'], isTrue);
    expect(score.stateFor(1)['ready'], isTrue);
    score.ready(0, [0, 1]);
    await score.done.timeout(const Duration(seconds: 1));
  });

  test('last hold releases on disconnect and the remaining ready seat advances',
      () async {
    final score = ScoreReading(long, long, () {});
    addTearDown(score.finish);
    score.setHolding(0, true);
    score.setHolding(1, true);
    score.setHolding(0, false);
    expect(score.stateFor(0)['paused'], isTrue);
    score.ready(0, [0, 1]);
    score.disconnect(1, [0]);
    await score.done.timeout(const Duration(seconds: 1));
  });

  test('a hold freezes the reading clock and resumes automatically at the cap',
      () async {
    final resumed = Completer<void>();
    late final ScoreReading score;
    score = ScoreReading(
        const Duration(milliseconds: 100), const Duration(milliseconds: 200),
        () {
      if (score.stateFor(0)['holdMs'] == 0 && !resumed.isCompleted)
        resumed.complete();
    });
    addTearDown(score.finish);
    score.setHolding(0, true);
    final frozen = score.stateFor(0)['readingMs'];
    await Future<void>.delayed(const Duration(milliseconds: 40));
    expect(score.stateFor(0)['readingMs'], frozen);
    score.setHolding(1, true);
    await resumed.future.timeout(const Duration(seconds: 2));
    score.setHolding(1, true);
    expect(score.stateFor(1)['paused'], isFalse);
    await score.done.timeout(const Duration(seconds: 2));
  });
}
