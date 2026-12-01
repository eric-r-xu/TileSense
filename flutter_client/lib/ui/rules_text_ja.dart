/// Japanese rules text, following [EnRulesText] section for section. Riichi
/// and Hong Kong count 翻, Taiwanese 台, MCR and Sichuan 番, as on the score
/// screen.
library;

import 'package:mahjong_core/ruleset.dart';

import 'rules_content.dart';
import 'rules_text.dart';

class JaRulesText extends RulesText {
  const JaRulesText();

  // 複数のルールで共通する文。
  static const _drawDiscard = '1枚ツモって1枚捨てます。';
  static const _hold13 = 'ツモの合間は13枚を持ちます。';
  static const _winFirst = '和了の宣言が最優先です。';
  static const _priority = '和了はカン・ポンより、カン・ポンはチーより優先されます。';
  static const _lastDiscard = '最後の捨て牌は和了る場合だけ取れます。';
  static const _multiWin = '同じ捨て牌で複数人が和了れます。';
  static const _hiddenKongs = '暗槓は局の終わりまで伏せたままです。';
  static const _dealerStays = '親が和了るか流局なら親は続投し、それ以外は親が移ります。';
  static const _listedBelow = 'すべての役を下に掲載しています。';
  static const _openPdf = '詳しくはPDFをご覧ください。';

  @override
  List<RuleSection> riichi({required bool sanma}) => [
        RuleSection(
            'setup',
            '牌と目標',
            sanma
                ? const [
                    '3人で108枚を使い、二〜八萬は抜きます。',
                    '対面は空席です。',
                    _hold13,
                    '4面子1雀頭で和了ります。',
                    '七対子と国士無双は特殊な和了形です。',
                    '持ち点は35,000点です。',
                  ]
                : const [
                    '4人で、赤五を含む136枚を使います。',
                    _hold13,
                    '4面子1雀頭で和了ります。',
                    '面子は同じ色の連続した数牌3枚か同じ牌3枚で、槓子は同じ牌4枚です。',
                    '七対子と国士無双は特殊な和了形です。',
                    '持ち点は25,000点です。',
                  ]),
        RuleSection(
            'calls',
            'ツモ・打牌・鳴き',
            sanma
                ? const [
                    _drawDiscard,
                    'ポンとカンはできますが、チーはできません。',
                    'ポン直後は別の種類の牌を捨てる必要があり、その前にカンや北抜きはできません。',
                    'カンすると王牌から嶺上牌をツモります。',
                    'ポンや明槓で副露となり、つけられる役が変わります。',
                  ]
                : const [
                    _drawDiscard,
                    'チーは上家の捨て牌で順子を、ポンは刻子を、カンは槓子を作ります。',
                    'ポン・チー直後の同じ牌の打牌（喰い替え）はできません。',
                    'チー直後は、使った2枚で順子になるもう一方の牌も捨てられません。',
                    _winFirst,
                    'カンすると王牌から嶺上牌をツモります。',
                    'チー・ポン・明槓で副露となり、つけられる役が変わります。',
                  ]),
        const RuleSection('winning', '和了と役の最低条件', [
          '自分のツモで和了ればツモ、捨て牌で和了ればロンです。',
          '役が1つ以上必要で、ドラだけでは和了れません。',
          '役以外に最低点の条件はなく、最小の和了は1翻で、30符のロンなら1,000点（親は1,500点）です。',
          '常に役を持つには、門前でリーチを目指すか、三元牌・場風・自風の刻子を集めましょう。',
        ]),
        RuleSection(
            'furiten',
            'フリテン：ロンできない場合',
            [
              'フリテン中は和了牌でロンできませんが、ツモ和了はできます。',
              'テンパイでフリテンのとき、卓上にフリテンと表示されます。',
              '捨てる前に、待ち牌が自分の捨て牌にないか確認しましょう。',
            ],
            nameHeading: '種類',
            valueHeading: '続く期間',
            entries: [
              RuleEntry('捨て牌フリテン', '待ちが変わるまで',
                  '待ち牌の1つが自分の捨て牌にあります（${sanma ? '他家にポン・カンされた牌も含む。三麻にチーはありません' : '他家に鳴かれた牌も含む'}）。回避：捨てる前に待ちと自分の捨て牌を照らし合わせ、必要なら待ちを変えましょう。例では6筒を先に捨てています。',
                  alias: 'Discard furiten',
                  example: sanma
                      ? '123s 456s 789s 99m 45p → 3p 6p'
                      : '123m 456m 789s 99p 45p → 3p 6p'),
              RuleEntry('同巡フリテン', '次のツモまで',
                  '和了牌を見逃しました（自分の意思でも、役がなくても同じです）。回避：ロンできるときはロンし、待つ前に役があるか確認しましょう。例では6筒を見逃しています。',
                  alias: 'Temporary furiten',
                  example: sanma
                      ? '111m 567p 345s 99s 78p → 6p 9p'
                      : '234m 567p 345s 99s 78p → 6p 9p'),
              RuleEntry('リーチ後フリテン', 'その局の終わりまで',
                  'リーチ後に和了牌を見逃したため、その局の終わりまで続きます。回避：和了牌が出たら必ずロンし、リーチ前に待ちが自分の捨て牌にないか確認しましょう。例では${sanma ? '5筒' : '5萬'}を見逃しています。',
                  alias: 'Riichi furiten',
                  example: sanma
                      ? '111m 456s 789s 55s 46p → 5p'
                      : '123m 456p 789s 55s 46m → 5m'),
            ]),
        const RuleSection('riichi', 'リーチとドラ', [
          '門前で聴牌し持ち点が足りていれば、リーチを宣言して1,000点の供託を払います。',
          '以後は手牌が固定され、認められたカン以外はツモ牌をそのまま捨てます。',
          '役とドラが翻を加え、符は手の形を表します。',
          'ドラ表示牌がボーナス牌を示し、赤五も翻を加えます。',
          'リーチで和了ると裏ドラもめくります。',
        ]),
        if (sanma)
          const RuleSection('kita', '北抜き', [
            '自分の番に北を抜いて1翻のボーナスとし、補充牌をツモります。',
            'ドラ・裏ドラ表示牌が北を指せば、その分も加算します。',
            'リーチ後は、ツモったばかりの北だけを抜けます。',
            '北抜きは一発と第一巡の役を消します。',
            '抜いた北はロンできますが、槍槓ではありません。',
            '北抜きとカンの補充は合わせて8回までです。',
            '一萬の表示牌なら九萬がドラになり、その逆も同じです。',
          ]),
        RuleSection(
            'payments',
            '点数と支払い',
            sanma
                ? const [
                    '翻と符で点数が決まり、点数表の上に満貫以上と役満があります。',
                    'ロンは放銃者が払います。',
                    '複数ロンでは、積み棒と供託のリーチ棒を放銃者からツモ順で最も近い和了者だけが受け取ります。',
                    'ツモは2人の相手が4人打ちと同じ額を払い、空席の分は誰も払いません（ツモ損）。',
                    '流局時は、不聴者が聴牌者に計2,000点を払います。',
                    '流局時、門前で捨て牌がすべて幺九牌かつ一度も鳴かれていなければ流し満貫です（暗槓可・聴牌不要）。',
                    '成立者ごとに聴牌料の代わりに満貫ツモ相当を精算します。',
                    '本場分は加算せず、リーチ棒は持ち越し、本場は1つ増えます。',
                    '親は聴牌している場合に限り連荘です。',
                    '流し満貫もツモ損で、親は計8,000点、子は計6,000点を受け取り、北抜きでは成立資格を失いません。',
                    '途中流局は九種九牌のみです。',
                  ]
                : const [
                    '翻と符で点数が決まり、点数表の上に満貫以上と役満があります。',
                    'ロンは放銃者が払い、ツモは全員が払います（親の負担が大きい）。',
                    '本場は支払いに加算され、複数ロンでは積み棒と供託のリーチ棒を放銃者からツモ順で最も近い和了者だけが受け取ります。',
                    '流局時は、不聴者が聴牌者に計3,000点を払います。',
                    '流局時、門前で捨て牌がすべて幺九牌かつ一度も鳴かれていなければ流し満貫です（暗槓可・聴牌不要）。',
                    '成立者ごとに聴牌料の代わりに満貫ツモ相当を精算します。',
                    '本場分は加算せず、リーチ棒は持ち越し、本場は1つ増えます。',
                    '親は聴牌している場合に限り連荘です。',
                    'まれな符の扱いと一部のダブル役満は簡略化しています。',
                  ]),
        RuleSection(
            'game',
            '親と対局の長さ',
            sanma
                ? const [
                    '半荘は東場と南場の各3局、東風戦は3局です。',
                    '親の連荘で延長されることがあります。',
                  ]
                : const [
                    '半荘は東場と南場の各4局、東風戦は4局です。',
                    '鳴きや槓が入らず、全員の第一打が同じ風牌なら四風連打で流局します。',
                    '四枚目へのロンが優先されます。',
                    '南4局で親が流れた時点で誰も30,000点に達していなければ西入します。',
                    '西場では親が流れた時点で誰かが30,000点以上なら終了し、未到達でも西4局で親が流れれば終了します。',
                    '西4局を含め、連荘を優先します。',
                    '親が和了るか、流局時に聴牌していれば連荘です。',
                  ]),
        RuleSection('source', 'この概要について', [
          'TileSenseのルールの早見表で、上の一覧は採点で数えるすべての役・符・満貫以上を網羅しています。',
          if (sanma) '三麻はJapanese Mahjong Wikiの三麻の解説に基づいています。',
          '詳しくは外部資料をご覧ください。',
        ]),
      ];

  @override
  List<RuleSection> hongKong(String minimum) => [
        const RuleSection('setup', '牌と目標', [
          '4人で、花牌・季節牌8枚を含む144枚を使います。',
          _hold13,
          '4面子1雀頭、七対子、十三幺で和了ります。',
          '花牌は晒して山の後ろから補充し（カンの補充も同じ）、王牌はありません。',
        ]),
        const RuleSection('calls', 'ツモ・打牌・鳴き', [
          _drawDiscard,
          'チーは上家からだけ順子を取り、ポンは刻子、カンは槓子を作ります。',
          _priority,
          '加槓は搶槓できますが、暗槓はできません。',
          _multiWin,
          _lastDiscard,
        ]),
        RuleSection('winning', '和了と最低翻数', [
          minimum,
          '最低翻数に届かない手は和了れません。',
          '0翻なら、役のない完成形（鶏糊）でも和了れます。',
          '自摸には翻が付くので、ロンでは足りない手もツモなら和了れることがあります。',
          'リーチやフリテンはありません。',
        ]),
        const RuleSection(
            'minimum',
            '最低翻数の選び方',
            [
              '最低翻数は対局前に決め、全員が同じ条件で打ちます。',
              '上げるほど、安い手より役のしっかりした手が有利になります。',
            ],
            nameHeading: '最低翻数',
            valueHeading: '向いている場面',
            entries: [
              RuleEntry(
                  '0翻', '学習', '完成形ならどんな手でも和了れ、役のない鶏糊も有効です。最も早く終わり、始めやすい設定です。'),
              RuleEntry('1翻', 'カジュアル', '何か1つ役が必要です。例：三元牌の刻子や自摸。'),
              RuleEntry('2翻', '堅実', '平凡な手では和了れず、役を1〜2個狙う必要があります。'),
              RuleEntry('3翻', '本格',
                  '本格的な対局でよく使われる最低翻数です。自摸の翻も数えるので、ロンで1翻足りない手もツモなら和了れます。'),
            ]),
        const RuleSection('scoring', '翻と花牌', [
          '独立した役は翻を足し、上位の役は下位の役に置き換わります。',
          '花牌・季節牌でもボーナスが付きます。',
          '7枚目か8枚目の花牌を晒すと、補充前に花和了（3翻か8翻）を選べます。',
          _listedBelow,
        ]),
        const RuleSection('payments', '支払い', [
          '0〜13翻の点数：1、2、4、8、16、24、32、48、64、96、128、192、256、384点で、それ以上も384点です。',
          'ロン：放銃者だけが各和了者に2倍を払います。',
          '自摸：相手全員が点数を払います。',
          '流局では点数は動かず、親の倍付けや積み棒もありません。',
        ]),
        const RuleSection('game', '親と対局の長さ', [
          _dealerStays,
          '東場と南場（予定8局）または東風戦（4局）で、連荘の分だけ延びます。',
          'チップがマイナスになっても対局は終わりません。',
        ]),
        const RuleSection('source', 'この概要について', [
          'danmaの香港麻雀ルールシート第1.0版に基づき、放銃者全額払いの新式を採用しています。',
          _openPdf,
        ]),
      ];

  @override
  List<RuleSection> taiwanese(String minimum) => [
        const RuleSection('setup', '牌と目標', [
          '4人で、花牌・季節牌を含む144枚を使います。',
          'ツモの合間は16枚を持ちます。',
          '17枚（手牌16枚＋和了牌）で和了り、5面子1雀頭か、異なる7対子と刻子1つです。',
          'カンも1面子と数えます。',
          '花牌は自動で晒して補充します。',
        ]),
        const RuleSection('calls', 'ツモ・打牌・鳴き', [
          _drawDiscard,
          'チーは上家から順子を取り、ポンとカンは同じ牌を取ります。',
          _winFirst,
          _hiddenKongs,
          'リーチ・ドラ・赤五のボーナスはありません。',
          _lastDiscard,
        ]),
        RuleSection('winning', '和了と最低台数', [
          minimum,
          '最低台数はTileSense独自のハウスルールで、届かない手は和了れません。',
          '和了れる捨て牌を見逃すと、次の自分のツモまでその待ちでは和了れません。',
          '自分の過去の捨て牌によるリーチ式のフリテンはありません。',
        ]),
        const RuleSection(
            'minimum',
            '最低台数の選び方',
            [
              'TileSenseの点数は台湾の台より高めなので、同じ最低台数でも見た目より厳しくなります。',
              '自摸の点も数えるので、1点足りない手もツモなら和了れます。',
            ],
            nameHeading: '最低台数',
            valueHeading: '向いている場面',
            entries: [
              RuleEntry('1台', '台湾式に近い', '完成形ならほとんどの手が和了れます。台湾の多くの対局と同じ考え方です。'),
              RuleEntry('3台', '堅実', '平凡な手では和了れず、役を1〜2個狙います。'),
              RuleEntry('5台', '厳しめ（初期値）',
                  '元のシートの数字で、TileSense独自のハウスルールです。最も厳しく、しっかりした役が必要です。'),
            ]),
        const RuleSection('scoring', '加算式の台と花牌', [
          '香港式の倍々の表ではなく、固定の台（元のシートの点数）を足します。',
          '花牌のボーナスも最低台数に数えます。',
          '花牌8枚で特別な花和了になります。',
          _listedBelow,
        ]),
        const RuleSection('payments', '支払いと連荘ボーナス', [
          '自摸：相手全員が全額を払います。',
          'ロン：放銃者だけが払います。',
          '連荘ボーナス：直前までの親の連続和了が0、1、2、3回以上なら＋0、2、4、6台。',
          '親の和了か親の放銃で適用され、流局でリセットされます。',
        ]),
        const RuleSection('game', '親と対局の長さ', [
          _dealerStays,
          '東場と南場、または短い東風戦で、連荘の分だけ延びます。',
        ]),
        const RuleSection('source', 'この概要について', [
          'サンディエゴ麻雀クラブの台湾麻雀パンフレット（Nathanael J. Reynolds作）に基づき、TileSenseの設定可能な最低台数を加えています。',
        ]),
      ];

  @override
  List<RuleSection> mcr() => const [
        RuleSection('setup', '牌と目標', [
          '4人で、花牌8枚を含む144枚を使います。',
          _hold13,
          '4面子1雀頭か、七対・十三幺・組合龍などの特殊形で和了ります。',
          '同じ牌4枚を対子2つと数えられます。',
          '花牌は常に晒して補充し、王牌はありません。',
        ]),
        RuleSection('calls', 'ツモ・打牌・鳴き', [
          'チーは上家からだけできます。',
          _priority,
          'チーやポンをした手番にはカンできません。',
          _hiddenKongs,
          _lastDiscard,
          '同じ捨て牌に複数人が和了を宣言したら、放銃者の下家から最も近い人だけが和了ります。',
        ]),
        RuleSection('winning', '最低8番', [
          '和了には花牌を除いて8番以上が必要で、7番＋花牌では届きません。',
          'ほかに番種がない手は無番和（8番）です。',
          '作りながら数えましょう：8番以上の番種は単独で成立し、小さい番種は合計で8番にします。',
          'リーチ・フリテン・本場はありません。',
        ]),
        RuleSection('scoring', '81の番種と不計', [
          '81の番種すべてと組み合わせの原則を考慮し、合法な最高点を選びます。',
          '重なる番種や含まれる番種は足せないことがあります。',
          '花牌は最低点を満たした後にだけ1枚1番加わります。',
          'すべての番種と、同時に数えない番種を下に掲載しています。',
        ]),
        RuleSection('payments', '支払い', [
          '自摸：相手全員がF＋8点を払います（Fは花牌込みの番数）。',
          'ロン：放銃者がF＋8点、ほかの2人が8点ずつ払います。',
          '流局では点数は動かず、持ち点は0から始まりマイナスにもなります。',
        ]),
        RuleSection('game', '親と対局の長さ', [
          '和了でも流局でも、毎局親が移ります。',
          'フルゲームは各場4局の計16局、練習は東場の4局です。',
        ]),
        RuleSection('source', 'この概要について', [
          '世界麻将組織（WMO）の「麻将競技規則」に基づいています。',
          '大会運営や審判の罰則は対象外です。',
          _openPdf,
        ]),
      ];

  @override
  List<RuleSection> sichuan() => const [
        RuleSection('setup', '牌と目標', [
          '4人で数牌108枚を使い、字牌と花牌はありません。',
          _hold13,
          '4面子1雀頭か七対子で和了り、同じ牌4枚を対子2つと数えられます。',
          '赤五や王牌はなく、カンの補充は山の後ろから引きます。',
        ]),
        RuleSection('void', '定缺（捨てる色を決める）', [
          '対局前に、捨てる色を1つ選びます。',
          'その色が手牌か副露にある間は和了れません。',
          '流局時にその色が手牌に残っていると、大きなペナルティになります。',
          '選んだ色は最初の捨て牌で相手に分かります。',
        ]),
        RuleSection('calls', '鳴きと続行', [
          'ポンとカンはできますがチーはできず、手牌の中の順子は構いません。',
          '和了った人は抜け、残りの人が続けます。',
          _multiWin,
          '3人が和了るか山が尽きると局が終わります。',
          _lastDiscard,
        ]),
        RuleSection('winning', '和了と見逃し', [
          '最低番数・リーチ・本場はありません。',
          'どんな完成形でも、役のない1点の手でも和了れるので、早く小さく上がるのも立派な選択肢です。',
          '和了を見逃すと、自分の手番までその牌を他家から和了れず、ほかの捨て牌もより高くならない限り和了れません。',
        ]),
        RuleSection('scoring', '番と支払い', [
          '手の点数：0、1、2、3番以上でそれぞれ1、2、4、8点。',
          '対々和と根（同じ牌4枚）1つごとに1番、清一色と七対子は2番、ほかに状況役もあります。',
          'ロン：放銃者が各和了者に手の点数を払います。',
          '自摸：まだ対局中の相手が手の点数＋1点ずつ払います。',
        ]),
        RuleSection('settlement', 'カンと流局時の精算', [
          '暗槓：対局中の相手から2点ずつ。',
          '明槓：放銃者から2点。',
          '加槓：対局中の相手から1点ずつで、ツモったばかりの牌でしかできません。',
          '搶槓されたり直後の捨て牌で和了られたりすると、カンの支払いは取り消されます。',
          '最後まで残って聴牌していない人は、カンの支払いを受け取れません。',
          '山が尽きたら、不聴の人が聴牌の人それぞれに、その待ちの最高点を払います。',
        ]),
        RuleSection('game', '親と対局の長さ', [
          '持ち点は0から始まり、練習は4局、フルゲームは8局で、場風はありません。',
          '最初に和了った人が次の親で、同じ捨て牌で複数人なら放銃者が親です。',
          '誰も和了らなければ親は続投します。',
        ]),
        RuleSection('source', 'この概要について', [
          'mahjongpictureguide.comの四川血戦ルール早見表に基づき、シートにない点はTileSenseの精算と手番の決め方で補っています。',
          _openPdf,
        ]),
      ];

  @override
  List<RuleSection> fuzhou() => const [
        RuleSection('setup', '牌と目標', [
          '4人で144枚：数牌3種、風牌、三元牌、そして花牌・季節牌8枚を使います。',
          'ツモの合間は16枚を持ちます。',
          '17枚（手牌16枚＋和了牌）で、5組の面子と雀頭を作って和了します。',
          '風牌・三元牌・花牌・季節牌はすべて花牌です。',
          '手にしたらすぐ脇に出し、牌山の末尾から1枚補充します。',
          '牌山の最後の18枚は引かず、残りを引き終えたら流局です。',
        ]),
        RuleSection('gold', '金牌', [
          '花牌の補充が終わったら、親が取り置いた牌の最後の1枚をめくります。',
          'これが金牌です。',
          'めくった牌そのものは目印で、誰も持てません。',
          '金牌は同じ種類の残り3枚です（4枚ではありません）。',
          '金牌はワイルドです。',
          '手牌の任意の牌の代わりになり、1枚ごとに1点です。',
          '花牌・季節牌がめくれたときは、数字に関係なく、残り7枚の花牌・季節牌がすべて金牌になります（各1枚ずつなので7枚）。',
          '風牌・三元牌がめくれたときは、同じ種類の残り3枚が金牌です。',
          '花牌がめくれても、風牌・三元牌は金牌になりません。',
          '金牌はチー・ポン・カンに使えず、捨てても誰も取れません。',
          '金牌を捨てると、その局はツモ和了のみになります。',
          '搶金：金牌をめくった時点で16枚が聴牌なら、誰かがツモる前に即和了できます。',
        ]),
        RuleSection('calls', '鳴き', [
          'ポンとカンは誰からでも、チーは上家からだけ取れます。',
          _lastDiscard,
          '1つの捨て牌で和了れるのは1人だけで、放銃者に近い順です。',
          _priority,
        ]),
        RuleSection('winning', '和了', [
          '最低点・リーチ・フリテンはなく、完成形なら和了できます。',
          '親の第一ツモでのツモ和了は天和、子が親の第一打で和了すると地和です。',
        ]),
        RuleSection('scoring', '点数計算', [
          '支払い＝（基本点5＋花＋金＋連荘＋槓）×2＋特殊役の点。',
          '花は1枚1点で、4枚そろい（花4種、季節4種、または同じ風牌・三元牌4枚）ごとに6点加わります。',
          '槓は明槓1点、暗槓2点です。',
          '特殊役は2倍にしたあとで加算します。',
          '金の3つの役は重なりません。',
          'ロンは放銃者のみ、ツモは他の3人が同じ点数を払います。',
        ]),
        RuleSection('game', '親と対局の長さ', [
          '持ち点は各500点から始まります。',
          '親は和了すると続投し、連荘ごとにその手が1点加わります。',
          '他の人の和了や流局では親が移ります。',
          'フルゲームは東・南の8局、練習は4局です。',
        ]),
        RuleSection('source', 'この概要について', [
          'Mahjong Pros の「福州麻雀入門ガイド」に基づきます。',
          'ガイド内で食い違う点は表を優先し、平胡は10点です。',
        ]),
      ];

  @override
  String hongKongDefaultMinimum(int faan, List<int> choices) =>
      '標準の最低翻数：$faan翻（対局前に${choices.join('・')}翻から選べます）。';
  @override
  String hongKongTableMinimum(int faan) => 'この卓の最低翻数：$faan翻。';
  @override
  String taiwaneseDefaultMinimum(int tai, List<int> choices) =>
      '標準の最低台数：$tai台（対局前に${choices.join('・')}台から選べます）。';
  @override
  String taiwaneseTableMinimum(int tai) => 'この卓の最低台数：$tai台。';

  @override
  String groupTitle(String id) => switch (id) {
        'yaku' => '役一覧',
        'yakuman' => '役満',
        'dora' => 'ドラとボーナスの翻',
        'fu' => '符',
        'limits' => '満貫以上',
        'faan' => '役一覧',
        'tai' => '台数一覧',
        'sichuanFan' => '番種一覧',
        'fuzhouPoints' => '点数一覧',
        _ => '${id.substring(3)}番の番種',
      };

  @override
  List<String> groupIntro(String id) => switch (id) {
        'yaku' => const [
            '和了には役が1つ以上必要で、ドラだけでは数えません。',
            '関連する役が両方成り立つときは、上位の役が下位の役に置き換わります。',
          ],
        'yakuman' => const [
            '役満は1つにつき基本点8,000点で、複合します。',
            '天和・地和・人和・四槓子は実装していません。',
          ],
        'dora' => const ['ボーナスの翻は役がある手にだけ付き、役満には加算しません。'],
        'fu' => const ['符は手の形を表し、合計してから切り上げます。'],
        'limits' => const [
            '基本点は 符×2^(翻＋2) で、以下の満貫以上に引き上げます。',
            'ロンは基本点の4倍、親へは6倍です。',
            'ツモでは親が2倍・子が1倍、親の和了なら全員が2倍を払います。',
            'それぞれ100点単位に切り上げます。',
          ],
        'faan' => const ['独立した役は足し合わせ、13翻を超える分も表示しますが、支払いは13翻が上限です。'],
        'tai' => const [
            '台は足し合わせ、段階のある役は最も高いものだけを数えます。',
            'シートにあるリーチ（10台）と搶花（20台）は実装していません。',
          ],
        'sichuanFan' => const ['番は足し合わせ、0、1、2、3番以上でそれぞれ1、2、4、8点を払います。'],
        'fuzhouPoints' => const [
            '最初の項目は足し合わせて2倍にし、特殊役は2倍のあとで加算します。',
            '金雀・三金倒・金龍は重ならず、最も高いものだけが数えられます。',
          ],
        'mcr88' => const [
            '規則の付録1にある81の番種すべてで、採点は合法な最高点を選びます。',
            '「不計」の後の番種は含まれているため重ねて数えません。',
          ],
        _ => const [],
      };

  @override
  String get nameHeading => '名称';
  @override
  String get valueHeading => '点数';
  @override
  String get exampleHeading => '牌の例';

  @override
  String value(ValueUnit unit, ScoringPattern p) {
    final each = p.each ? '各' : '';
    return switch (unit) {
      ValueUnit.han when p.yakuman > 0 => p.yakuman == 1 ? '役満' : 'ダブル役満',
      ValueUnit.han when p.closedOnly => '${p.value}翻（門前のみ）',
      ValueUnit.han when p.open != null => '${p.value}翻（鳴き${p.open}翻）',
      ValueUnit.han || ValueUnit.faan => '$each${p.value}翻',
      ValueUnit.tai => '$each${p.value}台',
      ValueUnit.fan || ValueUnit.mcrFan => '$each${p.value}番',
      ValueUnit.fu => p.value == 0 ? '' : '${p.value}符',
      ValueUnit.basicPoints => '基本点${groupDigits(p.value)}点',
      ValueUnit.points => '${p.value}点$each',
    };
  }

  @override
  Map<String, String> get readerNames => const {
        'yakuhaiDragon': '役牌（三元牌）',
        'hkDragonPung': '三元牌の刻子',
        'hkSeatFlower': '自分の花牌・季節牌',
        'fuBase': '副底',
        'fuClosedRon': '門前ロン',
        'fuTsumo': 'ツモ',
        'fuPinfu': '平和',
        'fuChiitoitsu': '七対子',
        'fuOpenSimpleTriplet': '中張牌の明刻',
        'fuClosedSimpleTriplet': '中張牌の暗刻',
        'fuOpenHonorTriplet': '幺九牌の明刻',
        'fuClosedHonorTriplet': '幺九牌の暗刻',
        'fuKan': '槓子',
        'fuValuePair': '役牌の雀頭',
        'fuWait': '嵌張・辺張・単騎待ち',
        'fuRounding': '切り上げ',
      };

  @override
  String mcrExcludes(List<String> names) => '不計：${names.join('、')}。';

  @override
  Map<String, String> notes(Ruleset ruleset) => switch (ruleset) {
        Ruleset.riichi || Ruleset.sanma => _riichi,
        Ruleset.hongKong => _hongKong,
        Ruleset.taiwanese => _taiwanese,
        Ruleset.mcr => _mcr,
        Ruleset.sichuan => _sichuan,
        Ruleset.fuzhou => _fuzhou,
      };

  static const _riichi = {
    'Riichi': '門前で聴牌したら1,000点を払って宣言し、以後は手牌が固定されます。',
    'Double Riichi': '鳴きやカンが入る前の、最初の捨て牌でのリーチ。リーチと置き換わります。',
    'Ippatsu': 'リーチ後、鳴きやカンが入らずに一巡以内に和了ること。',
    'Menzen Tsumo': '門前でのツモ和了。',
    'Pinfu': '4つの順子、役牌でない雀頭、両面待ち。',
    'Iipeiko': '同じ色の同じ順子が2つ。',
    'Haitei Raoyue': '山の最後の牌でツモ和了。',
    'Houtei Raoyui': '最後の捨て牌でロン和了。',
    'Rinshan Kaihou': '王牌からの補充牌で和了。',
    'Chankan': '他家の加槓の牌でロン和了。',
    'Tanyao': '幺九牌を一切含まない。鳴いても成立します。',
    'yakuhaiDragon': '三元牌の刻子か槓子。',
    'Round Wind': '場風の刻子か槓子。',
    'Seat Wind': '自風の刻子か槓子。場風と同じなら2翻。',
    'Sanshoku Doujun': '3色で同じ順子。',
    'Ittsu': '同じ色の123・456・789。',
    'Chanta': 'すべての面子と雀頭に幺九牌を含み、順子が1つ以上ある。',
    'Chiitoitsu': '異なる7つの対子で、常に25符。TileSenseではドラだけを加え、リーチ・ツモ・断幺九・染め手は数えません。',
    'Toitoi': '4つの刻子か槓子。',
    'Sanankou': '暗刻3つ。ロンで完成した刻子は明刻扱いです。',
    'Sanshoku Doukou': '3色で同じ数字の刻子。',
    'Sankantsu': '槓子3つ（明槓・暗槓を問わず）。',
    'Honroutou': '幺九牌だけで4つの刻子と雀頭。対々和も付きます。',
    'Shousangen': '三元牌の刻子2つと三元牌の雀頭。三元牌の刻子それぞれの役も付きます。',
    'Junchan': 'すべての面子と雀頭に一か九を含み、字牌なし。混全帯幺九と置き換わります。',
    'Honitsu': '1色と字牌だけ。',
    'Ryanpeikou': '同じ順子の組が2つ。一盃口と置き換わります。',
    'Chinitsu': '1色だけ。混一色と置き換わります。',
    'Kokushi Musou': '幺九牌13種を1枚ずつと、そのうち1種をもう1枚。',
    'Suuankou': '暗刻4つ。単騎待ちでもダブル役満にはなりません。',
    'Daisangen': '三元牌3種すべての刻子。',
    'Shousuushii': '風牌の刻子3つと風牌の雀頭。',
    'Daisuushii': '風牌4種すべての刻子。',
    'Tsuuiisou': '字牌だけ。七対子形も含みます。',
    'Chinroutou': '一と九の数牌だけ。',
    'Ryuuiisou': '二・三・四・六・八索と發だけ。發はなくても構いません。',
    'Chuuren Poutou': '門前で同じ色の1112345678999にその色の1枚。九面待ちでもダブル役満にはなりません。',
    'Dora': 'ドラ表示牌の次の牌1枚ごと。',
    'Ura Dora': '裏ドラ表示牌について同様。リーチで和了ったときだけ数えます。',
    'Aka Dora': '赤五1枚ごと。',
    'Kita': '抜いた北1枚ごと。表示牌が北を指せばさらに加算。',
    'fuBase': '平和と七対子を除くすべての手の基本。',
    'fuClosedRon': '門前で捨て牌から和了。',
    'fuTsumo': 'ツモ和了。平和には付きません。',
    'fuPinfu': 'ロンで30符、ツモで20符。',
    'fuChiitoitsu': '固定で、切り上げません。',
    'fuOpenSimpleTriplet': '鳴いた二〜八の刻子。',
    'fuClosedSimpleTriplet': '二〜八の暗刻。ロンで完成した刻子は明刻扱いです。',
    'fuOpenHonorTriplet': '鳴いた一・九・字牌の刻子。',
    'fuClosedHonorTriplet': '一・九・字牌の暗刻。',
    'fuKan': '同じ刻子の4倍で、8・16・32符。',
    'fuValuePair': '三元牌・場風・自風の雀頭。場風と自風を兼ねれば4符。',
    'fuWait': '和了牌が両面待ちとしても取れる場合は付きません。',
    'fuRounding': '10符単位に切り上げます。副露した手のロンで副底しかない場合も30符です。',
    'Mangan': '5翻、または符が多く基本点が2,000点に達する手。切り上げ満貫はありません。',
    'Haneman': '6〜7翻。',
    'Baiman': '8〜10翻。',
    'Sanbaiman': '11〜12翻。',
    'Kazoe Yakuman': '通常の役とドラで13翻以上。',
    'Yakuman': '役満1つあたり。複数は複合します。',
  };

  static const _hongKong = {
    'Self-Pick': '自分のツモで和了。',
    'Win by Kong Replacement': 'カンの補充牌で自摸和了。自摸と置き換わります。',
    'Double Kong Replacement': '最初の補充牌で再びカンし、その補充牌で和了。ほかの自摸の役と置き換わります。',
    'Concealed Hand': '晒した副露なし。暗槓は門前を崩しません。ロン和了でも数えます。',
    'Robbing the Kong': '明刻に加えられた牌で和了。',
    'Moon Under the Sea': '山の最後の牌か最後の捨て牌で和了。',
    'All Sequences': '4つの順子。',
    'All Triplets': '4つの刻子か槓子。',
    'All Concealed Triplets': '暗刻4つ。自摸か、雀頭を完成させるロン。対々糊と置き換わります。',
    'All Quadruplets': '槓子4つ。刻子系の役と置き換わります。',
    'hkDragonPung': '三元牌の刻子か槓子。',
    'Small Three Dragons': '三元牌の刻子2つと三元牌の雀頭。三元牌の刻子の役と置き換わります。',
    'Big Three Dragons': '三元牌3種すべての刻子。三元牌の刻子の役と置き換わります。',
    'Seat Wind': '自風（門風）の刻子か槓子。',
    'Round Wind': '場風（圏風）の刻子か槓子。両方を兼ねれば2翻。',
    'Small Four Winds': '風牌の刻子3つと風牌の雀頭。門風・圏風の役と置き換わります。',
    'Big Four Winds': '風牌4種すべての刻子。門風・圏風の役と置き換わります。',
    'Mixed Flush': '1色と字牌だけ。',
    'Full Flush': '1色だけ。混一色と置き換わります。',
    'Mixed Terminals': '幺九牌だけ。対々糊を含みます。暗刻4つや槓子4つと重なるときは、上乗せ分（5か10）だけを加えます。',
    'All Terminals': '一と九だけ。対々糊を含みます。',
    'All Honours': '字牌だけ。対々糊を含みます。',
    'Seven Pairs': '異なる7つの対子（有効にしている選択ルール）。染め手や字一色と複合します。',
    'Nine Gates': '門前で同じ色の1112345678999にその色の1枚。',
    'Thirteen Orphans': '幺九牌13種を1枚ずつと、そのうち1種をもう1枚。',
    'Blessing of Heaven': '親が配牌で和了。',
    'Blessing of Earth': '鳴きが入る前に、親の最初の捨て牌で和了。',
    'Blessing of Man': '鳴きが入る前の、子の最初の自摸和了。',
    'No Flowers or Seasons': '花牌を1枚も晒していない。',
    'hkSeatFlower': '自分の席の番号の花牌：東1、南2、西3、北4。',
    'All Flowers': '花牌4枚すべて。自分の花牌の役に加算。',
    'All Seasons': '季節牌4枚すべて。自分の季節牌の役に加算。',
    'Seven Flowers': '7枚目の花牌を晒したときに選べる即時和了。ほかの役は数えません。',
    'Eight Flowers': '花牌8枚すべてを晒したときに選べる即時和了。ほかの役は数えません。',
    'Chicken Hand': '役のない完成形。最低0翻のときだけ和了れます。',
  };

  static const _taiwanese = {
    'Self-Drawn': '自分のツモで和了。門前清自摸と重ねて数えます。',
    'Concealed Hand': '門前でロン和了。',
    'Fully Concealed Hand': '門前で自摸和了。門前清の代わりに数えます。',
    'Value Honor': '三元牌の刻子・槓子1つごと、および自風の刻子・槓子。',
    'Flower Tile': '晒した花牌・季節牌1枚ごと（番号を問わず）。',
    'No Flower Tiles': '花牌・季節牌なし。',
    'No Honors': '字牌なし。',
    'No Flower or Honor Tiles': 'どちらもなし。上の2つと置き換わります。',
    'Melded Kong': '明槓・加槓1つごと。',
    'Concealed Kong': '暗槓1つごと。',
    'Two Concealed Pungs': '暗刻か暗槓が2つ。捨て牌で完成した刻子は暗刻ではありません。',
    'Three Concealed Pungs': '3つ。二暗刻と置き換わります。',
    'Four Concealed Pungs': '4つ。下位の段階と置き換わります。',
    'Five Concealed Pungs': '5つ。下位の段階と置き換わります。',
    'Single Wait': '和了牌で雀頭が完成。',
    'Closed Wait': '和了牌が順子の真ん中（4-5-6の5など）。',
    'Robbing the Kong': '明刻に加えられた牌で和了。',
    'Last Tile Draw': '山の最後の牌で自摸和了。',
    'Win Within 5 Discards': '和了時に場の捨て牌が5枚未満。',
    'Win Within 5 to 10 Discards': '場の捨て牌が5〜9枚。上の役があればそちらを数えます。',
    'Pure Straight': '同じ色の123・456・789。',
    'All Pungs': '刻子か槓子が5つ。',
    'All Chows': '順子5つで、花牌なし、雀頭が字牌でない。',
    'All Chows with Flowers or Honors': '順子5つで、花牌があるか雀頭が字牌。平胡と置き換わります。',
    'Melded Hand': '5つの面子すべてを鳴いて、ロンで和了。',
    'Little Three Dragons': '三元牌の刻子2つと三元牌の雀頭。',
    'Big Three Dragons': '三元牌3種すべての刻子。小三元と三元牌の役牌と置き換わります。',
    'Little Three Winds': '風牌の刻子2つと風牌の雀頭。',
    'Big Three Winds': '風牌の刻子3つ。小三風と置き換わります。',
    'Little Four Winds': '風牌の刻子3つと風牌の雀頭。大三風と置き換わります。',
    'Big Four Winds': '風牌4種すべての刻子。下位の風牌の段階と置き換わります。',
    'Half Flush': '1色と字牌だけ。',
    'Full Flush': '1色だけ。混一色と置き換わります。',
    'Seven Pairs and a Pung': '異なる7つの対子と刻子1つ。17枚の特殊形です。',
    'Blessings of Heaven': '親が最初の17枚で和了。',
    'Blessings of Earth': '子が親の最初の捨て牌で和了。',
    'All Flowers': '花牌8枚すべて。即時和了で、ほかの役は数えません。',
  };

  static const _mcr = {
    'Big Four Winds': '風牌4種すべての刻子か槓子。',
    'Big Three Dragons': '三元牌3種すべての刻子か槓子。',
    'All Green': '二・三・四・六・八索と發だけ。',
    'Nine Gates': '門前で同じ色の1112345678999を持ち、その色のどの牌でも和了。',
    'Four Kongs': '槓子4つ（明槓・暗槓を問わず）。',
    'Seven Shifted Pairs': '同じ色で数字が連続する7つの対子（2〜8など）。',
    'Thirteen Orphans': '幺九牌13種を1枚ずつと、そのうち1種をもう1枚。',
    'All Terminals': '一と九だけ。',
    'Little Four Winds': '風牌の刻子か槓子3つと風牌の雀頭。',
    'Little Three Dragons': '三元牌の刻子か槓子2つと三元牌の雀頭。',
    'All Honors': '字牌だけ。',
    'Four Concealed Pungs': '暗刻か暗槓4つ。',
    'Pure Terminal Chows': '同じ色の123を2組と789を2組、同じ色の5の雀頭。',
    'Quadruple Chow': '同じ色の同じ順子4つ。',
    'Four Pure Shifted Pungs': '同じ色で数字が連続する刻子か槓子4つ。',
    'Four Shifted Chows': '同じ色で、1つずつか2つずつずれた順子4つ。',
    'Three Kongs': '槓子3つ。',
    'All Terminals and Honors': '一・九・字牌だけで、刻子と雀頭、または七対の形。',
    'Seven Pairs': '7つの対子。同じ牌4枚を2組と数えられます。',
    'Greater Honors and Knitted Tiles':
        '字牌7種すべてと、147・258・369の組合龍（色はそれぞれ別）から7枚。対子なし。',
    'All Even Pungs': '二・四・六・八の刻子か槓子と、同じく偶数の雀頭。',
    'Full Flush': '1色だけ。',
    'Pure Triple Chow': '同じ色の同じ順子3つ。',
    'Pure Shifted Pungs': '同じ色で数字が連続する刻子か槓子3つ。',
    'Upper Tiles': '七・八・九だけ。',
    'Middle Tiles': '四・五・六だけ。',
    'Lower Tiles': '一・二・三だけ。',
    'Pure Straight': '同じ色の123・456・789。',
    'Three-Suited Terminal Chows': '2色でそれぞれ123と789、残りの1色で5の雀頭。',
    'Pure Shifted Chows': '同じ色で、1つずつか2つずつずれた順子3つ。',
    'All Fives': 'すべての面子と雀頭に5を含む。',
    'Triple Pung': '3色で同じ数字の刻子か槓子。',
    'Three Concealed Pungs': '暗刻か暗槓3つ。',
    'Lesser Honors and Knitted Tiles': '字牌と、147・258・369の組合龍から、異なる単独の牌14枚。',
    'Knitted Straight': '147・258・369をそれぞれ別の色で揃え、残りは1面子と雀頭。',
    'Upper Four': '六・七・八・九だけ。',
    'Lower Four': '一・二・三・四だけ。',
    'Big Three Winds': '風牌3種の刻子か槓子。',
    'Mixed Straight': '123・456・789を3色に1つずつ。',
    'Reversible Tiles': '上下逆さでも同じ形の牌だけ：一二三四五八九筒、二四五六八九索、白。',
    'Mixed Triple Chow': '3色で同じ順子。',
    'Mixed Shifted Pungs': '3色に1つずつ、数字が連続する刻子か槓子。',
    'Chicken Hand': '花牌を除いて、ほかに番種がない手。',
    'Last Tile Draw': '山の最後の牌で自摸和了。',
    'Last Tile Claim': '最後の捨て牌で和了。',
    'Out with Replacement Tile': 'カンの補充牌で自摸和了。',
    'Robbing the Kong': '他家が明刻に加えた牌で和了。',
    'Two Concealed Kongs': '暗槓2つ。',
    'All Pungs': '刻子か槓子4つと雀頭。',
    'Half Flush': '1色と字牌だけ。',
    'Mixed Shifted Chows': '3色に1つずつ、1つずつずれた順子。',
    'All Types': '萬子・索子・筒子・風牌・三元牌がすべてある。',
    'Melded Hand': 'すべての面子を鳴き、雀頭を完成させる捨て牌で和了。',
    'Two Dragon Pungs': '三元牌の刻子か槓子2つ。',
    'Outside Hand': 'すべての面子と雀頭に幺九牌を含む。',
    'Fully Concealed': '鳴きなしで自摸和了。',
    'Two Melded Kongs': '明槓2つ。',
    'Last Tile': 'ほかの3枚が見えている牌の、最後の1枚で和了。',
    'Dragon Pung': '三元牌の刻子か槓子。',
    'Prevalent Wind': '圏風（場風）の刻子か槓子。',
    'Seat Wind': '門風（自風）の刻子か槓子。',
    'Concealed Hand': '鳴きなしでロン和了。',
    'All Chows': '順子4つと数牌の雀頭。',
    'Tile Hog': '同じ牌4枚をカンせずに使う。',
    'Double Pung': '2色で同じ数字の刻子か槓子。',
    'Two Concealed Pungs': '暗刻か暗槓2つ。',
    'Concealed Kong': '暗槓1つ。',
    'All Simples': '幺九牌なし。',
    'Pure Double Chow': '同じ色の同じ順子2つ。',
    'Mixed Double Chow': '2色で同じ順子。',
    'Short Straight': '同じ色で、6つ連続する数字になる順子2つ。',
    'Two Terminal Chows': '同じ色の123と789。',
    'Pung of Terminals or Honors': '一・九、または門風でも圏風でもない風牌の刻子か槓子。',
    'Melded Kong': '明槓1つ。',
    'One Voided Suit': '3色のうち1色がない。',
    'No Honors': '字牌なし。',
    'Edge Wait': '12の3、または89の7で和了（唯一の待ち）。',
    'Closed Wait': '順子の真ん中の牌で和了（唯一の待ち）。',
    'Single Wait': '雀頭の牌で和了（唯一の待ち）。',
    'Self-Drawn': '自分のツモで和了。',
    'Flower Tiles': '花牌1枚ごと。最低8番の判定後に加えます。',
    mcrMixedKongs: '明槓1つと暗槓1つ。',
  };

  static const _sichuan = {
    'Root': '手の中の同じ牌4枚1組ごと（カンかどうかを問わず、七対子も含む）。',
    'All Pungs': '刻子か槓子4つと雀頭。',
    'Full Flush': '1色だけ。',
    'Seven Pairs': '7つの対子。同じ牌4枚を2組と数えられます。',
    'Golden Single Wait': '4つの面子を晒し、和了牌で雀頭が完成。対々和を含みます。',
    'Win after Kong': 'カンの補充牌で自摸和了。',
    'Robbing the Kong': '明刻に加えられた牌で和了。',
    'Shoot after Kong': 'カンした人が直後に捨てた牌で和了。',
    'Under the Sea': '山の最後の牌、またはその後の捨て牌で和了。',
  };

  static const _fuzhou = {
    'Base Points': 'どの手も5点から始まります。',
    'Flower Points': '脇に出した花牌・季節牌・風牌・三元牌1枚ごと。',
    'Full Bloom': '4枚そろい：花4種、季節4種、または同じ風牌・三元牌4枚。花点と重なります。',
    'Gold Points': '和了形に含まれる金牌1枚ごと。',
    'Dealer Continuation': '親の連荘1回につき1点。',
    'Open Kong': '捨て牌を使った槓。',
    'Concealed Kong': '自分で引いた4枚で作った槓。',
    'All Sequences': '順子5組と雀頭。金牌が代わりになれます。',
    'One Flower': '脇に出した花牌がちょうど1枚。',
    'Golden Pair': '雀頭が金牌2枚。',
    'Three Gold Knockdown': '和了形に金牌が3枚。',
    'Golden Dragon': '金牌3枚で1つの刻子。',
    'Robbing the Gold': '金牌がめくれた時点で聴牌：誰かが引く前に和了します。',
    'Blessing of Earth': '子が親の第一打で和了。',
    'Blessing of Heaven': '親が第一ツモで和了。',
  };
}
