/// Marks which discards in `assets/quiz/daily.json` were tsumogiri, and
/// re-asks Mortal about each riichi puzzle with those marks, since Mortal is
/// told how every seat's discards were really cut, yours included. The ponds
/// were drawn at random, so the marking is made up, but it is seeded from each
/// puzzle's id and so always the same. Run from flutter_client/ as a test, like
/// `build_quiz.dart`:
///
///     QUIZ_MORTAL_URL=http://127.0.0.1:8790 \
///         flutter test tools/backfill_tsumogiri.dart
///
/// A puzzle's stored marking is tried first, then up to [_tries] new ones, and
/// the first that leaves Mortal agreeing with the stored answer is kept along
/// with Mortal's fresh ranking. Hong Kong puzzles have no Mortal and are only
/// marked when they have no marking yet. A riichi puzzle no marking suits is
/// left as it was and listed, because dropping it would shift the daily
/// rotation; QUIZ_DROP_UNRESOLVED=1 drops it instead. QUIZ_OUT moves the file.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:tilesense/game/mortal_advisor.dart';
import 'package:tilesense/logic/daily_quiz.dart';

import 'quiz_generator.dart';

const _tries = 30;

/// A hash that does not change between runs, unlike [String.hashCode].
int _seedOf(String id) =>
    id.codeUnits.fold(17, (h, c) => (h * 31 + c) & 0x7fffffff);

QuizTable _marked(QuizTable t, List<Set<int>> marks) => QuizTable.fromJson({
      ...t.toJson(),
      if (marks.any((s) => s.isNotEmpty))
        'tsumogiri': [
          for (final s in marks) (s.toList()..sort()),
        ],
    });

void main() {
  test('backfill tsumogiri', () async {
    final env = Platform.environment;
    final out = File(env['QUIZ_OUT'] ?? 'assets/quiz/daily.json');
    final puzzles = [
      for (final p in (jsonDecode(out.readAsStringSync())
          as Map<String, Object?>)['puzzles']! as List)
        p as Map<String, Object?>,
    ];
    final url = env['QUIZ_MORTAL_URL'];
    final needsMortal = puzzles.any((p) =>
        (p['table']! as Map)['tsumogiri'] == null &&
        ((p['table']! as Map)['ruleset'] ?? 'riichi') == 'riichi');
    if (needsMortal && (url == null || url.isEmpty)) {
      fail('Set QUIZ_MORTAL_URL to the Mortal sidecar, e.g. '
          'http://127.0.0.1:8790');
    }
    final ask = needsMortal ? askSidecar(MortalAdvisor(url!).advise) : null;

    var changed = 0, kept = 0;
    final unresolved = <String>[];
    final result = <Map<String, Object?>>[];
    for (final json in puzzles) {
      final puzzle = QuizPuzzle.fromJson(json);
      final t = puzzle.table;
      final lengths = [for (final p in t.ponds) p.length];
      final rng = Random(_seedOf(puzzle.id));
      final stored = (json['table']! as Map)['tsumogiri'] != null;

      if (!puzzle.ruleset.isRiichi || ask == null) {
        if (stored) {
          result.add(json);
          kept++;
        } else {
          result.add(QuizPuzzle(
            id: puzzle.id,
            table: _marked(t, chooseTsumogiri(lengths, t.riichiAt, rng)),
            choices: puzzle.choices,
            answer: puzzle.answer,
            mortalRanks: puzzle.mortalRanks,
            margin: puzzle.margin,
            riichiOption: puzzle.riichiOption,
          ).toJson());
          changed++;
        }
        continue;
      }

      QuizTable? table;
      var ranks = puzzle.mortalRanks;
      for (var i = 0; i <= _tries && table == null; i++) {
        final candidate = i == 0 && stored
            ? t
            : _marked(t, chooseTsumogiri(lengths, t.riichiAt, rng));
        final c = candidate.pose();
        final advice =
            await ask(c.scenario, call: puzzle.kind == QuizKind.call);
        final theirs = advice == null
            ? null
            : mortalChoice(advice,
                kind: puzzle.kind,
                kanTile: puzzle.kind == QuizKind.discard
                    ? kanOnOffer(c)?.tile
                    : null);
        c.dispose();
        if (theirs == puzzle.answer) {
          table = candidate;
          ranks = advice!.ranks;
        }
      }
      if (table == null) {
        unresolved.add(puzzle.id);
        if (env['QUIZ_DROP_UNRESOLVED'] != '1') result.add(json);
        continue;
      }
      result.add(QuizPuzzle(
        id: puzzle.id,
        table: table,
        choices: puzzle.choices,
        answer: puzzle.answer,
        mortalRanks: ranks,
        margin: puzzle.margin,
        riichiOption: puzzle.riichiOption,
      ).toJson());
      changed++;
    }

    // ignore: avoid_print
    print('re-checked $changed, kept $kept, unresolved ${unresolved.length}: '
        '${unresolved.join(' ')}');
    out.writeAsStringSync(const JsonEncoder.withIndent(' ').convert({
      'version': 1,
      'puzzles': result,
    }));
  }, timeout: Timeout.none);
}
