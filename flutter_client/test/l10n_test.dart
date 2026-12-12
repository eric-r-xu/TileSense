import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:mahjong_core/round.dart' show CallType;
import 'package:mahjong_core/ruleset.dart';
import 'package:mahjong_core/tile.dart';
import 'package:tilesense/l10n/app_language.dart';
import 'package:tilesense/l10n/l10n.dart';
import 'package:tilesense/l10n/mahjong_terms.dart';

/// The language setting, the ARB files, and the mahjong vocabulary: every
/// name `mahjong_core` can put on screen has every language.
void main() {
  final en = lookupAppLocalizations(AppLanguage.english.locale);
  final others = [
    for (final l in AppLanguage.values)
      if (l != AppLanguage.english) lookupAppLocalizations(l.locale)
  ];

  group('the language a first visit gets', () {
    AppLanguage of(List<Locale> locales) => AppLanguage.fromLocales(locales);
    test('follows the browser, Chinese by script or region', () {
      expect(of(const [Locale('ja', 'JP')]), AppLanguage.japanese);
      expect(of(const [Locale('zh', 'TW')]), AppLanguage.traditionalChinese);
      expect(of(const [Locale('zh', 'HK')]), AppLanguage.traditionalChinese);
      expect(of(const [Locale('zh', 'MO')]), AppLanguage.traditionalChinese);
      expect(
          of(const [Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')]),
          AppLanguage.traditionalChinese);
      expect(of(const [Locale('zh', 'CN')]), AppLanguage.simplifiedChinese);
      expect(of(const [Locale('zh', 'SG')]), AppLanguage.simplifiedChinese);
      expect(of(const [Locale('zh')]), AppLanguage.simplifiedChinese);
      expect(of(const [Locale('hi', 'IN')]), AppLanguage.hindi);
      expect(of(const [Locale('es', 'MX')]), AppLanguage.spanish);
      expect(of(const [Locale('es')]), AppLanguage.spanish);
      expect(of(const [Locale('pt', 'BR')]), AppLanguage.portuguese);
      expect(of(const [Locale('pt', 'PT')]), AppLanguage.portuguese);
      expect(of(const [Locale('en', 'GB')]), AppLanguage.english);
    });

    test('takes the first preference we have, else English', () {
      expect(of(const [Locale('fr'), Locale('ja')]), AppLanguage.japanese);
      expect(of(const [Locale('fr'), Locale('de')]), AppLanguage.english);
      expect(of(const []), AppLanguage.english);
    });
  });

  test('an explicit pick is remembered and beats the browser', () {
    final store = <String, String>{};
    AppLanguageController make() => AppLanguageController(
          read: (k) => store[k],
          write: (k, v) => store[k] = v,
          browserLocales: () => const [Locale('ja')],
        );
    expect(make().value, AppLanguage.japanese, reason: 'nothing picked yet');
    make().select(AppLanguage.traditionalChinese);
    expect(make().value, AppLanguage.traditionalChinese,
        reason: 'the pick survives a reload, over the browser');
    store[AppLanguageController.storageKey] = 'klingon';
    expect(make().value, AppLanguage.japanese,
        reason: 'an unknown saved value falls back to the browser');
  });

  test('every language has every key, with no placeholder it can not fill',
      () {
    Map<String, dynamic> arb(String locale) => jsonDecode(
            File('lib/l10n/app_$locale.arb').readAsStringSync())
        as Map<String, dynamic>;
    Set<String> keys(Map<String, dynamic> a) =>
        {for (final k in a.keys) if (!k.startsWith('@')) k};
    Set<String> holes(String s) =>
        {for (final m in RegExp(r'\{(\w+)\}').allMatches(s)) m[1]!};
    final template = arb('en');
    for (final locale in ['ja', 'zh', 'zh_Hant', 'hi', 'es', 'pt']) {
      final other = arb(locale);
      expect(keys(other), keys(template), reason: locale);
      for (final k in keys(template)) {
        expect(holes(other[k] as String).difference(holes(template[k] as String)),
            isEmpty,
            reason: '$locale $k');
        expect((other[k] as String).trim(), isNotEmpty, reason: '$locale $k');
      }
    }
  });

  group('mahjong vocabulary', () {
    test('suited tiles and call runs use each language\'s own suit names', () {
      for (final (locale, singles, runs) in [
        (
          const Locale('en'),
          ['5 Characters', '5 Dots', '5 Bamboo'],
          ['345 Characters', '345 Dots', '345 Bamboo']
        ),
        (const Locale('ja'), ['5萬', '5筒', '5索'], ['345萬', '345筒', '345索']),
        (const Locale('zh'), ['5万', '5筒', '5条'], ['345万', '345筒', '345条']),
        (
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
          ['5萬', '5筒', '5條'],
          ['345萬', '345筒', '345條']
        ),
        (
          const Locale('es'),
          ['5 Caracteres', '5 Círculos', '5 Bambú'],
          ['345 Caracteres', '345 Círculos', '345 Bambú']
        ),
        (
          const Locale('pt'),
          ['5 Caracteres', '5 Círculos', '5 Bambus'],
          ['345 Caracteres', '345 Círculos', '345 Bambus']
        ),
      ]) {
        final l10n = lookupAppLocalizations(locale);
        for (var suit = 0; suit < 3; suit++) {
          final code = 'mps'[suit];
          expect(l10n.tileDisplayName(typeFrom34(suit * 9 + 4)), singles[suit]);
          expect(l10n.tileCodeDisplayName('5$code'), singles[suit]);
          expect(l10n.tileCodeDisplayName('345$code'), runs[suit]);
        }
        expect(l10n.tileCodeDisplayName('invalid'), 'invalid');
        expect(l10n.tileCodeDisplayName('E'), 'E');
      }
    });

    test('English call words are exactly the ruleset\'s own', () {
      for (final r in Ruleset.values) {
        expect(en.callLabel(CallType.chi, r), r.chiLabel);
        expect(en.callLabel(CallType.pon, r), r.ponLabel);
        expect(en.callLabel(CallType.kan, r), r.kanLabel);
        expect(en.callLabel(CallType.ron, r), r.ronLabel);
        expect(en.tsumoLabel(r), r.tsumoLabel);
        expect(en.rulesetName(r), r.label);
        expect(en.rulesetFlagLabel(r), r.flagLabel);
      }
    });

    test('every other language has its own word for every call, per ruleset',
        () {
      for (final l in others) {
        for (final r in Ruleset.values) {
          for (final t in [
            CallType.chi,
            CallType.pon,
            CallType.kan,
            CallType.ron
          ]) {
            expect(_translated(l, en.callLabel(t, r), l.callLabel(t, r)), isTrue,
                reason: '${l.localeName} $t $r');
          }
          expect(_translated(l, en.tsumoLabel(r), l.tsumoLabel(r)), isTrue,
              reason: '${l.localeName} tsumo $r');
        }
      }
      // Within Chinese, Hong Kong and Taiwanese keep their own words.
      final zh = lookupAppLocalizations(AppLanguage.simplifiedChinese.locale);
      expect(zh.callLabel(CallType.chi, Ruleset.hongKong), '上');
      expect(zh.callLabel(CallType.chi, Ruleset.taiwanese), '吃');
      expect(zh.callLabel(CallType.ron, Ruleset.hongKong), '食糊');
      expect(zh.callLabel(CallType.ron, Ruleset.taiwanese), '胡');
    });

    /// Every scoring-name literal in a `mahjong_core` source file: the first
    /// argument of `YakuResult(` / `add(`, and both sides of a ternary there.
    Set<String> namesIn(String path) {
      final src = File('../packages/mahjong_core/lib/$path').readAsStringSync();
      final names = <String>{};
      for (final call in RegExp(r"(?:YakuResult|add)\((?:const\s+)?([^;]*?),\s*\w")
          .allMatches(src)) {
        for (final lit in RegExp(r"'([^'$]+)'").allMatches(call[1]!)) {
          names.add(lit[1]!);
        }
      }
      return names;
    }

    for (final (ruleset, path) in [
      (Ruleset.riichi, 'scoring.dart'),
      (Ruleset.hongKong, 'hong_kong/hong_kong_scoring.dart'),
      (Ruleset.taiwanese, 'taiwanese/taiwanese_scoring.dart'),
    ]) {
      test('every ${ruleset.name} scoring name is translated', () {
        final names = namesIn(path);
        expect(names.length, greaterThan(25), reason: 'the scan found them');
        for (final name in names) {
          expect(en.scoringName(name, ruleset), name);
          for (final l in others) {
            expect(_translated(l, name, l.scoringName(name, ruleset)), isTrue,
                reason: '${l.localeName}: "$name" (${ruleset.name})');
          }
        }
      });
    }

    test('names built from a tile are translated too', () {
      for (final l in others) {
        expect(l.scoringName('Yakuhai (East)', Ruleset.riichi),
            isNot(contains('East')));
        expect(l.scoringName('Red Dragon Pung', Ruleset.hongKong),
            isNot(contains('Dragon')));
        expect(l.scoringName('Plum', Ruleset.hongKong), isNot('Plum'));
      }
      expect(en.scoringName('Yakuhai (East)', Ruleset.riichi), 'Yakuhai (East)');
      expect(en.scoringName('Red Dragon Pung', Ruleset.hongKong),
          'Red Dragon Pung');
    });

    test('every round result title and limit name is translated', () {
      final round = File('../packages/mahjong_core/lib/round.dart')
          .readAsStringSync();
      final labels = {
        for (final m in RegExp(r"'([A-Z][^'$]*)'")
            .allMatches(round.substring(round.indexOf('label:'))))
          if (_resultTitles.contains(m[1])) m[1]!
      };
      expect(labels, _resultTitles, reason: 'round.dart still uses them all');
      for (final label in labels) {
        expect(en.resultLabel(label, Ruleset.riichi), label);
        for (final l in others) {
          expect(_translated(l, label, l.resultLabel(label, Ruleset.riichi)),
              isTrue,
              reason: '${l.localeName}: $label');
        }
      }
      for (final limit in [
        'Mangan',
        'Haneman',
        'Baiman',
        'Sanbaiman',
        'Kazoe Yakuman',
        'Yakuman',
        '2× Yakuman',
        '13+ faan cap',
      ]) {
        expect(en.limitName(limit), limit);
        for (final l in others) {
          expect(_translated(l, limit, l.limitName(limit)), isTrue,
              reason: '${l.localeName}: $limit');
        }
      }
    });

    test('a name the core adds later shows in English, never blank', () {
      for (final l in [en, ...others]) {
        expect(l.scoringName('Brand New Yaku', Ruleset.riichi),
            'Brand New Yaku');
      }
    });
  });
}

/// Spanish and Portuguese write the Japanese and Chinese terms players already
/// use (yaku, calls, limits) in Latin letters, exactly as English does, so
/// only these may match English there; every other name must be translated.
/// The CJK and Devanagari languages must differ from English everywhere.
const _loanwords = {
  'Riichi', 'Ippatsu', 'Menzen Tsumo', 'Haitei Raoyue', 'Houtei Raoyui',
  'Rinshan Kaihou', 'Chankan', 'Kita', 'Tanyao', 'Shousangen', 'Pinfu',
  'Iipeiko', 'Ryanpeikou', 'Chiitoitsu', 'Toitoi', 'Sanankou', 'Sankantsu',
  'Sanshoku Doujun', 'Sanshoku Doukou', 'Ittsu', 'Honroutou', 'Honitsu',
  'Chinitsu', 'Chanta', 'Junchan', 'Dora', 'Ura Dora', 'Aka Dora',
  'Kokushi Musou', 'Suuankou', 'Daisangen', 'Daisuushii', 'Shousuushii',
  'Tsuuiisou', 'Chinroutou', 'Ryuuiisou', 'Chuuren Poutou', 'Nagashi Mangan',
  'Ron', 'Tsumo', 'Mangan', 'Haneman', 'Baiman', 'Sanbaiman',
  'Kazoe Yakuman', 'Yakuman',
  // Call words: chi/pon/kan/ron/tsumo, and the Cantonese and Hokkien chow,
  // pung, kong and hu.
  'Chi', 'Pon', 'Kan', 'Chow', 'Pung', 'Kong', 'Hu',
};

bool _translated(AppLocalizations l, String english, String shown) =>
    shown != english ||
    ((l.localeName == 'es' || l.localeName == 'pt') &&
        _loanwords.contains(english));

const _resultTitles = {
  'Kyuushu Kyuuhai — nine terminals/honors',
  'Exhaustive Draw',
  'Multiple Wins',
  'Robbing a Kong',
  'Win on Discard',
  'Multiple Ron',
  'Chankan',
  'Ron',
  'Self Draw',
  'Tsumo',
};
