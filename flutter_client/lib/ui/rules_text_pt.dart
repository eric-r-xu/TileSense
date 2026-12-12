/// Portuguese (Brazilian) rules text, following [EnRulesText] section for
/// section. Mahjong terms (han, fu, faan, tai, fan, chow, pung, kong, yaku,
/// dora…) are kept as on the score screen; everything else is translated.
library;

import 'package:mahjong_core/ruleset.dart';

import 'rules_content.dart';
import 'rules_text.dart';

class PtRulesText extends RulesText {
  const PtRulesText();

  // Lines several variants share.
  static const _drawDiscard = 'Compre uma peça e depois descarte uma.';
  static const _hold13 = 'Mantenha 13 peças entre as compras.';
  static const _winFirst = 'Uma reivindicação de vitória vence qualquer outra.';
  static const _priority = 'Vencer tem prioridade sobre kong ou pung, que têm sobre chow.';
  static const _lastDiscard =
      'O último descarte só pode ser reivindicado para vencer.';
  static const _multiWin =
      'Vários jogadores podem vencer com o mesmo descarte.';
  static const _hiddenKongs =
      'Os kongs ocultos ficam virados para baixo até o fim da mão.';
  static const _dealerStays =
      'O dealer continua após a própria vitória ou um empate; caso contrário, a vez de dealer passa adiante.';
  static const _listedBelow = 'Cada padrão está listado abaixo.';
  static const _openPdf = 'Abra o PDF para a referência completa.';

  @override
  List<RuleSection> riichi({required bool sanma}) => [
        RuleSection(
            'setup',
            'As peças e o objetivo',
            sanma
                ? const [
                    'Três jogadores, 108 peças: os caracteres de 2 a 8 são removidos.',
                    'O assento da frente fica vazio.',
                    _hold13,
                    'Vença com quatro combinações e um par.',
                    'Sete Pares e Treze Órfãos são formas vencedoras especiais.',
                    'Comece com 35.000 pontos.',
                  ]
                : const [
                    'Quatro jogadores, 136 peças, incluindo os cincos vermelhos.',
                    _hold13,
                    'Vença com quatro combinações e um par.',
                    'Uma combinação é três peças de um naipe em sequência, ou três peças idênticas; um kan é quatro.',
                    'Sete Pares e Treze Órfãos são formas vencedoras especiais.',
                    'Comece com 25.000 pontos.',
                  ]),
        RuleSection(
            'calls',
            'Comprar, descartar e chamar',
            sanma
                ? const [
                    _drawDiscard,
                    'Pon e kan são permitidos; chi não.',
                    'Depois de um pon, descarte uma peça de outro tipo antes de declarar um kan ou separar um Norte.',
                    'Um kan compra uma peça de reposição da muralha morta.',
                    'Pon e kan aberto deixam a mão aberta, o que muda os yaku que ela pode pontuar.',
                  ]
                : const [
                    _drawDiscard,
                    'Chi pega uma sequência do jogador anterior a você; pon pega uma trinca, kan uma quadra.',
                    'Depois de um chi ou pon, você não pode descartar de imediato o tipo de peça chamado (kuikae).',
                    'Depois de um chi, a peça alternativa que completa a mesma sequência de duas peças também é proibida.',
                    _winFirst,
                    'Um kan compra uma peça de reposição da muralha morta.',
                    'Chi, pon e kan aberto deixam a mão aberta, o que muda os yaku que ela pode pontuar.',
                  ]),
        const RuleSection('winning', 'Vencer e o mínimo de yaku', [
          'Tsumo vence com a sua própria compra; ron vence com um descarte.',
          'Você precisa de pelo menos um yaku; dora sozinhos não bastam.',
          'Não há outro mínimo de pontos além disso: a menor vitória é de 1 han, que vale 1.000 pontos com 30 fu num ron (1.500 para o dealer).',
          'Para ter sempre um yaku, mantenha a mão fechada para o riichi, ou junte um pung de dragão, do vento da rodada ou do vento do seu assento.',
        ]),
        RuleSection(
            'furiten',
            'Furiten: quando você não pode fazer ron',
            [
              'O furiten bloqueia o ron nas suas peças vencedoras, mas você ainda pode vencer por tsumo.',
              'A mesa mostra FURITEN quando a sua mão pronta está em furiten.',
              'Antes de cada descarte, confira se nenhuma das suas esperas está entre os seus próprios descartes.',
            ],
            nameHeading: 'Tipo',
            valueHeading: 'Dura',
            entries: [
              RuleEntry('Furiten por descarte', 'Enquanto a espera durar',
                  'Uma peça que você espera está entre os seus próprios descartes, mesmo que outro jogador a tenha levado${sanma ? ' (com pon ou kan; o sanma não tem chi)' : ''}. Evite: antes de descartar, compare suas esperas com seus descartes e mude a espera se for preciso. Aqui o 6 de círculos foi descartado antes.',
                  alias: 'Discard furiten',
                  example: sanma
                      ? '123s 456s 789s 99m 45p → 3p 6p'
                      : '123m 456m 789s 99p 45p → 3p 6p'),
              RuleEntry('Furiten temporário', 'Até a sua próxima compra',
                  'Você deixou passar uma peça vencedora, por escolha ou porque a mão não tinha yaku. Evite: faça ron quando puder e confirme que a sua mão tem um yaku antes de esperar. Aqui você deixou passar o 6 de círculos.',
                  alias: 'Temporary furiten',
                  example: sanma
                      ? '111m 567p 345s 99s 78p → 6p 9p'
                      : '234m 567p 345s 99s 78p → 6p 9p'),
              RuleEntry('Furiten por riichi', 'O resto da mão',
                  'Você deixou passar uma peça vencedora depois de declarar riichi, então dura até o fim da mão. Evite: sempre faça ron numa peça vencedora e, antes de declarar riichi, confira que nenhuma espera está nos seus descartes. Aqui você deixou passar o 5 de ${sanma ? 'círculos' : 'caracteres'}.',
                  alias: 'Riichi furiten',
                  example: sanma
                      ? '111m 456s 789s 55s 46p → 5p'
                      : '123m 456p 789s 55s 46m → 5m'),
            ]),
        const RuleSection('riichi', 'Riichi e dora', [
          'Com uma mão fechada e pronta e pontos suficientes, declare riichi e pague um depósito de 1.000 pontos.',
          'A mão fica então travada: descarte cada peça que comprar, exceto nos kans permitidos.',
          'Yaku e dora somam han; os fu refletem a forma da mão.',
          'Os indicadores de dora marcam peças de bônus, e os cincos vermelhos também somam han.',
          'Uma vitória com riichi também revela os ura dora.',
        ]),
        if (sanma)
          const RuleSection('kita', 'Kita: separar o Norte', [
            'No seu turno, separe um Norte por 1 han de bônus e compre uma peça de reposição.',
            'Indicadores de dora e ura que apontam para o Norte somam mais.',
            'Depois do riichi, só um Norte recém-comprado pode ser separado.',
            'O kita cancela o ippatsu e os bônus do primeiro turno.',
            'Os oponentes podem fazer ron no Norte; isso não é roubar um kan.',
            'Kita e kans compartilham oito compras de reposição.',
            'Um indicador de 1 de caracteres faz do 9 de caracteres um dora, e vice-versa.',
          ]),
        RuleSection(
            'payments',
            'Pontuações e pagamentos',
            sanma
                ? const [
                    'Han e fu definem os pontos; mãos limite e yakuman ficam acima da tabela.',
                    'No ron, quem descartou paga.',
                    'No ron múltiplo, o honba e os depósitos de riichi vão só para o vencedor mais próximo na ordem de turno depois de quem descartou.',
                    'No tsumo, os dois oponentes pagam a parte de quatro jogadores; ninguém cobre o assento vazio (perda de tsumo).',
                    'Num empate por esgotamento, os jogadores não prontos pagam aos prontos 2.000 pontos no total.',
                    'Uma mão fechada com apenas descartes de terminais/honras não reivindicados recebe nagashi mangan num empate por esgotamento (kans ocultos permitidos; tenpai não exigido).',
                    'Cada jogador que se qualifica recebe pagamentos de mangan por tsumo em vez dos pagamentos de tenpai.',
                    'Sem bônus de honba; as varetas de riichi passam adiante, o honba aumenta e o dealer repete exatamente quando está em tenpai.',
                    'Os pagamentos de nagashi usam a perda de tsumo: 8.000 no total para o dealer, 6.000 para um não dealer; o kita não desqualifica a mão.',
                    'O único empate abortivo é o de nove terminais.',
                  ]
                : const [
                    'Han e fu definem os pontos; mãos limite e yakuman ficam acima da tabela.',
                    'No ron, quem descartou paga; no tsumo, cada oponente paga, com a parte do dealer maior.',
                    'O honba aumenta os pagamentos; no ron múltiplo, o honba e os depósitos de riichi vão só para o vencedor mais próximo na ordem de turno depois de quem descartou.',
                    'Num empate por esgotamento, os jogadores não prontos pagam aos prontos 3.000 pontos no total.',
                    'Uma mão fechada com apenas descartes de terminais/honras não reivindicados recebe nagashi mangan num empate por esgotamento (kans ocultos permitidos; tenpai não exigido).',
                    'Cada jogador que se qualifica recebe pagamentos de mangan por tsumo em vez dos pagamentos de tenpai.',
                    'Sem bônus de honba; as varetas de riichi passam adiante, o honba aumenta e o dealer repete exatamente quando está em tenpai.',
                    'Alguns casos raros de fu e certas regras de yakuman duplo são aproximados.',
                  ]),
        RuleSection(
            'game',
            'Dealer e duração da partida',
            sanma
                ? const [
                    'Uma partida completa é Leste e Sul, três mãos cada; só Leste são três mãos.',
                    'As repetições do dealer podem prolongar a partida.',
                  ]
                : const [
                    'Uma partida completa (hanchan) é Leste e Sul, quatro mãos cada; só Leste são quatro mãos.',
                    'O dealer repete depois de vencer, ou quando está pronto num empate por esgotamento.',
                    'Quatro peças de vento iguais nos quatro primeiros descartes ininterruptos encerram a mão.',
                    'O ron no quarto vento tem prioridade.',
                    'Se ninguém tem 30.000 pontos quando o Sul 4 passa a vez de dealer, o hanchan se estende ao Oeste.',
                    'No Oeste, a partida termina quando o dealer passa com alguém em 30.000 ou mais, ou quando o Oeste 4 passa a vez de dealer.',
                    'As repetições do dealer têm prioridade, inclusive no Oeste 4.',
                  ]),
        RuleSection('source', 'Sobre este resumo', [
          'Um guia rápido das regras do TileSense; as listas acima cobrem todos os yaku, regras de fu e limites que o pontuador conta.',
          if (sanma)
            'O sanma segue a referência de Sanma do Japanese Mahjong Wiki.',
          'Abra a referência externa para mais detalhes.',
        ]),
      ];

  @override
  List<RuleSection> hongKong(String minimum) => [
        const RuleSection('setup', 'As peças e o objetivo', [
          'Quatro jogadores, 144 peças, incluindo oito flores e estações.',
          _hold13,
          'Vença com quatro combinações e um par, Sete Pares ou Treze Órfãos.',
          'As flores são mostradas e repostas a partir da cauda da muralha, como as reposições de kong; não há muralha morta.',
        ]),
        const RuleSection('calls', 'Comprar, descartar e chamar', [
          _drawDiscard,
          'Chow pega uma sequência apenas do jogador anterior a você; pung pega uma trinca, kong uma quadra.',
          _priority,
          'Kongs adicionados podem ser roubados; os ocultos não.',
          _multiWin,
          _lastDiscard,
        ]),
        RuleSection('winning', 'Vencer e o mínimo', [
          minimum,
          'Uma mão abaixo do mínimo não pode vencer.',
          'Com 0 faan, uma mão galinha sem nenhuma característica de pontuação pode vencer.',
          'A Compra própria soma faan, então uma mão pequena demais para vencer por descarte pode vencer por compra.',
          'Não há riichi nem furiten.',
        ]),
        const RuleSection(
            'minimum',
            'Escolhendo um mínimo',
            [
              'Todos na mesa jogam com o mesmo mínimo, definido antes de a partida começar.',
              'Aumentá-lo favorece mãos com características de pontuação de verdade em vez das baratas.',
            ],
            nameHeading: 'Mínimo',
            valueHeading: 'Ideal para',
            entries: [
              RuleEntry('0 faan', 'Aprender',
                  'Qualquer mão completa vence, até uma mão galinha sem características de pontuação; as partidas mais rápidas e o lugar mais fácil para começar.'),
              RuleEntry('1 faan', 'Jogo casual',
                  'A mão precisa de uma característica de pontuação, como um pung de dragão ou a Compra própria.'),
              RuleEntry('2 faan', 'Jogo constante',
                  'Uma mão simples já não vence, então você precisa mirar uma ou duas características.'),
              RuleEntry('3 faan', 'Jogo tradicional',
                  'O mínimo habitual no jogo tradicional; a Compra própria ainda conta, então uma mão a um faan de vencer por descarte pode vencer pela muralha.'),
            ]),
        const RuleSection('scoring', 'Faan e flores', [
          'Características independentes se somam; uma característica melhorada substitui a inferior.',
          'Flores e estações podem acrescentar bônus.',
          'Mostrar uma sétima ou oitava peça de bônus oferece uma vitória imediata de flores (3 ou 8 faan) antes da compra de reposição.',
          _listedBelow,
        ]),
        const RuleSection('payments', 'Pagamentos', [
          'Pontos da tabela para 0–13 faan: 1, 2, 4, 8, 16, 24, 32, 48, 64, 96, 128, 192, 256, 384; totais maiores ficam em 384.',
          'Vitória por descarte: só quem descartou paga a cada vencedor o dobro.',
          'Compra própria: cada oponente paga os pontos da tabela.',
          'Empates não pagam nada, e não há multiplicador de dealer nem bônus de repetição.',
        ]),
        const RuleSection('game', 'Dealer e duração da partida', [
          _dealerStays,
          'Jogue Leste e Sul (oito distribuições programadas) ou só Leste (quatro); as repetições prolongam a partida.',
          'Saldos negativos de fichas não encerram a partida.',
        ]),
        const RuleSection('source', 'Sobre este resumo', [
          'Baseado na Folha de regras do mahjong de Hong Kong v1.0 de danma, com pagamentos de estilo novo em que quem descarta paga tudo.',
          _openPdf,
        ]),
      ];

  @override
  List<RuleSection> taiwanese(String minimum) => [
        const RuleSection('setup', 'As peças e o objetivo', [
          'Quatro jogadores, 144 peças, incluindo flores e estações.',
          'Mantenha 16 peças entre as compras.',
          'Vença com 17 peças (as suas 16 mais a peça vencedora): cinco combinações e um par, ou sete pares diferentes mais um pung.',
          'Um kong conta como uma combinação.',
          'As flores são mostradas e repostas automaticamente.',
        ]),
        const RuleSection('calls', 'Comprar, descartar e chamar', [
          _drawDiscard,
          'Chow pega uma sequência do jogador anterior a você; pung e kong pegam peças iguais.',
          _winFirst,
          _hiddenKongs,
          'Não há riichi, dora nem bônus de cinco vermelho.',
          _lastDiscard,
        ]),
        RuleSection('winning', 'Vencer e o mínimo', [
          minimum,
          'O mínimo é uma regra da casa do TileSense; uma mão abaixo dele não pode vencer.',
          'Deixar passar um descarte vencedor bloqueia essa espera até a sua próxima compra.',
          'Seus próprios descartes anteriores não causam furiten ao estilo riichi.',
        ]),
        const RuleSection(
            'minimum',
            'Escolhendo um mínimo',
            [
              'Os pontos do TileSense são mais altos que os tai de Taiwan, então qualquer mínimo aqui é mais rígido do que parece.',
              'O ponto próprio da Compra própria conta, então uma mão a um ponto de vencer ainda pode vencer pela muralha.',
            ],
            nameHeading: 'Mínimo',
            valueHeading: 'Ideal para',
            entries: [
              RuleEntry('1 tai', 'O mais próximo de Taiwan',
                  'Quase qualquer mão completa vence, como na maioria dos jogos taiwaneses.'),
              RuleEntry('3 tai', 'Jogo constante',
                  'Uma mão simples já não vence, então você precisa de um ou dois padrões.'),
              RuleEntry('5 tai', 'Jogo rigoroso (padrão)',
                  'O número da folha original e uma regra da casa do TileSense: a configuração mais rígida e lenta, em que as mãos precisam de padrões de verdade.'),
            ]),
        const RuleSection('scoring', 'Pontos aditivos e flores', [
          'Os padrões somam tai fixos (os pontos da folha original) em vez da tabela de dobros de Hong Kong.',
          'Os bônus de flores contam para o mínimo.',
          'Oito flores podem formar uma vitória especial de flores.',
          _listedBelow,
        ]),
        const RuleSection('payments', 'Pagamentos e sequência do dealer', [
          'Compra própria: cada oponente paga o valor total.',
          'Vitória por descarte: só quem descartou paga.',
          'Sequência do dealer: +0, 2, 4 ou 6 para zero, uma, duas ou três ou mais vitórias consecutivas anteriores do dealer.',
          'O bônus de sequência se aplica quando o dealer vence ou entrega a vitória; um empate o zera.',
        ]),
        const RuleSection('game', 'Dealer e duração da partida', [
          _dealerStays,
          'Jogue Leste e Sul, ou uma partida mais curta só de Leste; as repetições prolongam a partida.',
        ]),
        const RuleSection('source', 'Sobre este resumo', [
          'Baseado no folheto de Mahjong taiwanês do San Diego Mahjong Club, de Nathanael J. Reynolds, com o mínimo configurável do TileSense.',
        ]),
      ];

  @override
  List<RuleSection> mcr() => const [
        RuleSection('setup', 'As peças e o objetivo', [
          'Quatro jogadores, 144 peças, incluindo oito flores.',
          _hold13,
          'Vença com quatro combinações e um par, ou com uma forma especial como Sete Pares, Treze Órfãos ou uma mão entrelaçada.',
          'Quatro peças idênticas podem contar como dois pares.',
          'As flores são sempre mostradas e repostas; não há muralha morta.',
        ]),
        RuleSection('calls', 'Comprar, descartar e chamar', [
          'Chow pega apenas do jogador anterior a você.',
          _priority,
          'Você não pode fazer kong no turno em que faz chow ou pung.',
          _hiddenKongs,
          _lastDiscard,
          'Se vários jogadores reivindicam Hu num descarte, só vence o mais próximo depois de quem descartou.',
        ]),
        RuleSection('winning', 'O mínimo de 8 pontos', [
          'Uma vitória precisa de 8 pontos antes das flores; 7 mais flores não basta.',
          'Uma mão sem mais nada pontua Mão galinha (8).',
          'Conte enquanto monta: um padrão que vale 8 ou mais vence sozinho, enquanto os menores precisam somar 8.',
          'Não há riichi, furiten nem honba.',
        ]),
        RuleSection('scoring', '81 fan e exclusões', [
          'O pontuador confere os 81 fan e suas regras de combinação, e toma o maior total legal.',
          'Fan sobrepostos ou implícitos nem sempre são somados.',
          'As flores somam 1 ponto cada, só depois de atingido o mínimo.',
          'Cada fan, e o fan que ele exclui, está listado abaixo.',
        ]),
        RuleSection('payments', 'Pagamentos', [
          'Compra própria: cada oponente paga F + 8, onde F são os pontos da mão com flores.',
          'Vitória por descarte: quem descartou paga F + 8 e os outros dois pagam 8 cada.',
          'Empates não pagam nada; as pontuações começam em 0 e podem ficar negativas.',
        ]),
        RuleSection('game', 'Dealer e duração da partida', [
          'A vez de dealer passa depois de cada mão, com vitória ou empate.',
          'Uma partida completa tem 16 mãos, quatro por vento; a prática são quatro mãos do Leste.',
        ]),
        RuleSection('source', 'Sobre este resumo', [
          'Baseado nas Regras de competição de mahjong da World Mahjong Organization.',
          'A administração de torneios e as penalidades de árbitro não fazem parte do jogo.',
          _openPdf,
        ]),
      ];

  @override
  List<RuleSection> sichuan() => const [
        RuleSection('setup', 'As peças e o objetivo', [
          'Quatro jogadores, 108 peças de naipe: sem honras nem flores.',
          _hold13,
          'Vença com quatro combinações e um par, ou Sete Pares; quatro peças idênticas podem contar como dois pares.',
          'Não há cincos vermelhos nem muralha morta; as reposições de kong vêm da cauda da muralha.',
        ]),
        RuleSection('void', 'Escolha um naipe vazio', [
          'Antes de jogar, escolha um naipe a abandonar.',
          'Você não pode vencer enquanto tiver ou tiver aberto esse naipe.',
          'Qualquer peça dele que sobrar na mão após um empate gera uma penalidade grande.',
          'Os oponentes veem a sua escolha no seu primeiro descarte.',
        ]),
        RuleSection('calls', 'Chamadas e continuação da mão', [
          'Pung e kong são permitidos; chow não, embora as sequências na sua mão sejam válidas.',
          'Um vencedor sai e os demais continuam jogando.',
          _multiWin,
          'A mão termina quando três jogadores venceram ou a muralha acaba.',
          _lastDiscard,
        ]),
        RuleSection('winning', 'Vencer e vitórias passadas', [
          'Não há fan mínimo, riichi nem honba.',
          'Qualquer mão completa vence, mesmo uma simples que vale 1 ponto, então uma vitória pequena e rápida é uma opção real.',
          'Depois de deixar passar um Hu, você não pode vencer nessa peça de outro jogador até o seu próximo turno, nem em outro descarte a menos que pague mais.',
        ]),
        RuleSection('scoring', 'Fan e pagamentos', [
          'Valores da mão: 1, 2, 4 e 8 pontos para 0, 1, 2 e 3+ fan.',
          'Todos pungs e cada raiz (quatro peças idênticas) somam 1 fan; Naipe único e Sete Pares somam 2; bônus situacionais somam mais.',
          'Vitória por descarte: quem descartou paga a cada vencedor o valor da mão.',
          'Compra própria: cada oponente ainda no jogo paga o valor da mão + 1.',
        ]),
        RuleSection('settlement', 'Kongs e acerto no fim da muralha', [
          'Kong oculto: 2 de cada oponente ativo.',
          'Kong reivindicado: 2 de quem descartou.',
          'Kong adicionado: 1 de cada oponente ativo, e só com a peça recém-comprada.',
          'Os pagamentos de kong são cancelados se o kong for roubado ou seguido de um descarte vencedor.',
          'Um jogador ainda no jogo e não pronto no fim da muralha não recebe pagamentos de kong.',
          'No fim da muralha, cada jogador não pronto paga a cada jogador pronto o valor da melhor espera dele.',
        ]),
        RuleSection('game', 'Dealer e duração da partida', [
          'As pontuações começam em 0; a prática são quatro mãos, uma partida completa oito, sem vento da rodada.',
          'O primeiro vencedor dá as cartas em seguida; se vários vencem no primeiro descarte, quem descartou dá as cartas.',
          'Se ninguém vence, o dealer continua.',
        ]),
        RuleSection('source', 'Sobre este resumo', [
          'Baseado na referência rápida das Regras Sangrentas de Sichuan em mahjongpictureguide.com, com as escolhas próprias do TileSense de acerto e de ordem de turnos onde ela é omissa.',
          _openPdf,
        ]),
      ];

  @override
  List<RuleSection> fuzhou() => const [
        RuleSection('setup', 'As peças e o objetivo', [
          'Quatro jogadores, 144 peças: três naipes, ventos, dragões e oito flores e estações.',
          'Mantenha 16 peças entre as compras.',
          'Vença com 17 peças (as suas 16 mais a peça vencedora): cinco combinações e um par.',
          'Cada vento, dragão, flor e estação é uma flor: separe-a assim que a tiver e compre uma de reposição do fim da muralha.',
          'As últimas 18 peças da muralha nunca são compradas; a mão é um empate quando as demais acabam.',
        ]),
        RuleSection('gold', 'O Ouro', [
          'Depois de repostas as flores, o dealer vira a última das peças reservadas: o Ouro.',
          'A peça virada é só o indicador e ninguém pode tê-la, então os Ouros são as outras três peças desse tipo: três, não quatro.',
          'Cada Ouro é curinga: substitui qualquer peça da sua mão e vale um ponto.',
          'Se uma flor ou estação é virada, todas as outras flores e estações, qualquer que seja o número, são Ouro: sete Ouros, já que cada uma existe uma só vez.',
          'Se um vento ou dragão é virado, os outros três desse tipo são Ouro.',
          'Virar uma flor não transforma ventos e dragões em Ouro.',
          'Um Ouro não pode ser usado para chow, pung ou kong, e ninguém pode reivindicar um que você descartar.',
          'Descarte um Ouro e você só poderá vencer por compra própria pelo resto da mão.',
          'Roubo do Ouro: se as suas 16 peças estão prontas quando ele é virado, você vence na hora, antes de qualquer compra.',
        ]),
        RuleSection('calls', 'Chamadas', [
          'Pung e kong de qualquer jogador; chow só do jogador anterior a você.',
          _lastDiscard,
          'Só um jogador pode vencer num descarte: o mais próximo na ordem depois de quem descartou.',
          _priority,
        ]),
        RuleSection('winning', 'Vencer', [
          'Não há pontuação mínima, riichi nem furiten: qualquer mão completa vence.',
          'A compra própria do dealer no primeiro turno é Bênção do Céu; um não dealer que vence no primeiro descarte do dealer é Bênção da Terra.',
        ]),
        RuleSection('scoring', 'Pontuação', [
          'Pagamento = (5 base + flores + Ouros + a sequência do dealer + kongs) × 2, mais mãos especiais.',
          'As flores valem 1 cada; cada conjunto completo (quatro flores, quatro estações, ou quatro de um vento ou dragão) soma 6.',
          'Kongs valem 1 abertos e 2 ocultos.',
          'As mãos especiais são somadas depois do dobro, e as três mãos de Ouro não se acumulam.',
          'Uma vitória por descarte é paga só por quem descartou; uma compra própria, pelos outros três.',
        ]),
        RuleSection('game', 'Dealer e duração da partida', [
          'Todos começam com 500 pontos.',
          'O dealer continua depois de vencer, e cada vitória consecutiva soma um ponto às mãos dele; uma vitória de qualquer outro, ou um empate, passa a vez de dealer.',
          'Uma partida completa são oito mãos (Leste e Sul), a prática são quatro.',
        ]),
        RuleSection('source', 'Sobre este resumo', [
          'Baseado no Guia para iniciantes do mahjong de Fuzhou, da Mahjong Pros.',
          'Onde o guia se contradiz, vale a tabela dele: Todas sequências vale 10 pontos.',
        ]),
      ];

  @override
  String hongKongDefaultMinimum(int faan, List<int> choices) =>
      'Mínimo padrão: $faan faan; escolha ${choices.join(', ')} antes de jogar.';
  @override
  String hongKongTableMinimum(int faan) => 'Mínimo desta mesa: $faan faan.';
  @override
  String taiwaneseDefaultMinimum(int tai, List<int> choices) =>
      'Mínimo padrão: $tai tai; escolha ${choices.join(', ')} antes de jogar.';
  @override
  String taiwaneseTableMinimum(int tai) => 'Mínimo desta mesa: $tai tai.';

  @override
  String groupTitle(String id) => switch (id) {
        'yaku' => 'Todos os yaku',
        'yakuman' => 'Yakuman',
        'dora' => 'Dora e han de bônus',
        'fu' => 'Fu',
        'limits' => 'Mãos limite',
        'faan' => 'Todas as características de faan',
        'tai' => 'Todos os padrões de pontuação',
        'sichuanFan' => 'Todos os fan',
        'fuzhouPoints' => 'Todas as linhas de pontuação',
        _ => 'Padrões de ${id.substring(3)} fan',
      };

  @override
  List<String> groupIntro(String id) => switch (id) {
        'yaku' => const [
            'Uma vitória precisa de pelo menos um yaku; dora nunca contam sozinhos.',
            'De dois yaku relacionados, o mais forte substitui o mais fraco.',
          ],
        'yakuman' => const [
            'Cada yakuman vale 8.000 pontos básicos, e eles se acumulam.',
            'Não implementados: Tenhou, Chiihou, Renhou e Suukantsu.',
          ],
        'dora' => const [
            'Os han de bônus só contam com um yaku, e nunca se somam ao yakuman.'
          ],
        'fu' => const [
            'Os fu medem a forma da mão: some-os e depois arredonde.'
          ],
        'limits' => const [
            'Os pontos básicos são fu × 2^(han + 2), elevados a estes limites.',
            'O ron paga 4× o básico, ou 6× ao dealer.',
            'Tsumo: o dealer paga 2× e os demais 1×; um dealer que vence recebe 2× de todos.',
            'Cada pagamento é arredondado para cima até os próximos 100.',
          ],
        'faan' => const [
            'Características independentes se somam; totais acima de 13 faan são mostrados, mas pagos como 13.'
          ],
        'tai' => const [
            'Os pontos se somam; numa família em níveis, só o mais forte conta.',
            'Não implementados: o Riichi (10) e o Roubo da flor (20) da folha.',
          ],
        'sichuanFan' => const [
            'Os fan se somam; 0, 1, 2 e 3+ fan pagam 1, 2, 4 e 8 pontos.'
          ],
        'fuzhouPoints' => const [
            'As primeiras linhas se somam no total que é dobrado; as mãos especiais são somadas depois.',
            'Par dourado, Derrubada de três ouros e Dragão dourado não se acumulam: conta o mais alto.',
          ],
        'mcr88' => const [
            'Os 81 fan do Apêndice 1; o pontuador toma o maior total legal.',
            'Os fan citados após “Não com” são implícitos e não são somados de novo.',
          ],
        _ => const [],
      };

  @override
  String get nameHeading => 'Padrão';
  @override
  String get valueHeading => 'Valor';
  @override
  String get exampleHeading => 'Exemplo';

  @override
  String value(ValueUnit unit, ScoringPattern p) {
    final each = p.each ? ' cada' : '';
    return switch (unit) {
      ValueUnit.han when p.yakuman > 0 =>
        p.yakuman == 1 ? 'Yakuman' : 'Yakuman duplo',
      ValueUnit.han when p.closedOnly => '${p.value} han · só fechada',
      ValueUnit.han when p.open != null => '${p.value} han · ${p.open} aberta',
      ValueUnit.han => '${p.value} han$each',
      ValueUnit.faan => '${p.value} faan$each',
      ValueUnit.tai => '${p.value} tai$each',
      ValueUnit.fan || ValueUnit.mcrFan => '${p.value} fan$each',
      ValueUnit.fu => p.value == 0 ? '' : '${p.value} fu',
      ValueUnit.basicPoints => '${groupDigits(p.value)} pontos básicos',
      ValueUnit.points => '${p.value} pontos$each',
    };
  }

  @override
  Map<String, String> get readerNames => const {
        'yakuhaiDragon': 'Trinca de dragão',
        'hkDragonPung': 'Pung de dragão',
        'hkSeatFlower': 'Flor ou estação do assento',
        'fuBase': 'Base',
        'fuClosedRon': 'Ron fechado',
        'fuTsumo': 'Compra própria',
        'fuPinfu': 'Pinfu',
        'fuChiitoitsu': 'Sete pares',
        'fuOpenSimpleTriplet': 'Trinca aberta de simples',
        'fuClosedSimpleTriplet': 'Trinca oculta de simples',
        'fuOpenHonorTriplet': 'Trinca aberta de terminais ou honras',
        'fuClosedHonorTriplet': 'Trinca oculta de terminais ou honras',
        'fuKan': 'Kan',
        'fuValuePair': 'Par de peça de valor',
        'fuWait': 'Espera fechada, de borda ou única',
        'fuRounding': 'Arredondamento',
      };

  @override
  String mcrExcludes(List<String> names) => 'Não com: ${names.join(', ')}.';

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
    'Riichi':
        'Declare com uma mão fechada e pronta e pague 1.000 pontos; a mão fica então travada.',
    'Double Riichi':
        'Riichi no seu primeiro descarte, antes de qualquer chamada ou kan. Substitui o Riichi.',
    'Ippatsu':
        'Vença dentro de uma rodada de mesa após declarar riichi, sem chamadas nem kans no meio.',
    'Menzen Tsumo': 'Compra própria com a mão fechada.',
    'Pinfu':
        'Quatro sequências, um par que não seja peça de valor e uma espera por dois lados.',
    'Iipeiko': 'Duas sequências idênticas em um naipe.',
    'Haitei Raoyue': 'Compra própria na última peça da muralha viva.',
    'Houtei Raoyui': 'Ron no último descarte.',
    'Rinshan Kaihou': 'Vitória numa peça de reposição da muralha morta.',
    'Chankan':
        'Ron na peça que outro jogador adiciona para fazer um kan adicionado ou, só com Kokushi Musou, num kan fechado.',
    'Tanyao':
        'Sem terminais nem honras em lugar nenhum. O tanyao aberto conta.',
    'yakuhaiDragon': 'Uma trinca ou kan de qualquer dragão.',
    'Round Wind': 'Uma trinca ou kan do vento da rodada.',
    'Seat Wind':
        'Uma trinca ou kan do vento do seu assento. Um vento que é ambos vale 2.',
    'Sanshoku Doujun': 'A mesma sequência nos três naipes.',
    'Ittsu': '1-2-3, 4-5-6 e 7-8-9 em um naipe.',
    'Chanta':
        'Todas as combinações e o par incluem um terminal ou uma honra, com pelo menos uma sequência.',
    'Chiitoitsu':
        'Sete pares diferentes, sempre 25 fu. O TileSense soma a ele só os dora: riichi, tsumo, tanyao e naipes únicos não são contados.',
    'Toitoi': 'Quatro trincas ou kans.',
    'Sanankou':
        'Três trincas ocultas. Uma completada por ron conta como aberta.',
    'Sanshoku Doukou': 'Trincas do mesmo número nos três naipes.',
    'Sankantsu': 'Três kans, abertos ou fechados.',
    'Honroutou':
        'Só terminais e honras, como quatro trincas e um par, então Toitoi também pontua.',
    'Shousangen':
        'Duas trincas de dragão e um par de dragão. Cada trinca de dragão também pontua.',
    'Junchan':
        'Todas as combinações e o par incluem um terminal, sem honras. Substitui Chanta.',
    'Honitsu': 'Um naipe mais honras.',
    'Ryanpeikou': 'Dois pares de sequências idênticas. Substitui Iipeiko.',
    'Chinitsu': 'Só um naipe. Substitui Honitsu.',
    'Kokushi Musou':
        'Uma de cada terminal e honra, mais uma segunda de uma delas.',
    'Suuankou': 'Quatro trincas ocultas. Uma espera única não é dobrada.',
    'Daisangen': 'Trincas dos três dragões.',
    'Shousuushii': 'Três trincas de vento e um par de vento.',
    'Daisuushii': 'Trincas dos quatro ventos.',
    'Tsuuiisou': 'Só peças de honra, sete pares incluídos.',
    'Chinroutou': 'Só 1 e 9.',
    'Ryuuiisou':
        'Só os 2, 3, 4, 6 e 8 de Bambu e o dragão verde; o dragão é opcional.',
    'Chuuren Poutou':
        '1112345678999 fechado mais mais uma peça desse naipe. A espera de nove lados não é dobrada.',
    'Dora': 'Cada peça que segue em sequência um indicador de dora.',
    'Ura Dora':
        'O mesmo, para os indicadores sob os dora; contados só numa vitória com riichi.',
    'Aka Dora': 'Cada cinco vermelho.',
    'Kita':
        'Cada Norte separado. Indicadores que apontam para o Norte somam mais.',
    'fuBase': 'Toda mão começa aqui, exceto Pinfu e sete pares.',
    'fuClosedRon': 'Vencer num descarte com a mão fechada.',
    'fuTsumo': 'Vencer com a sua própria compra; não é somado ao Pinfu.',
    'fuPinfu': '30 fu no ron, 20 fu no tsumo.',
    'fuChiitoitsu': 'Fixo, e não arredondado.',
    'fuOpenSimpleTriplet': 'Uma trinca chamada de 2–8.',
    'fuClosedSimpleTriplet':
        'Uma trinca oculta de 2–8. Uma trinca completada por ron conta como aberta.',
    'fuOpenHonorTriplet': 'Uma trinca chamada de 1, 9 ou honras.',
    'fuClosedHonorTriplet': 'Uma trinca oculta de 1, 9 ou honras.',
    'fuKan': 'Quatro vezes a trinca correspondente: 8, 16 ou 32 fu.',
    'fuValuePair':
        'Um par de dragão, do vento da rodada ou do vento do assento; 4 se o vento é ambos.',
    'fuWait':
        'Não é somado quando a peça vencedora também poderia completar uma espera por dois lados.',
    'fuRounding':
        'Arredonde para cima até os próximos 10. Um ron aberto com apenas os fu base pontua 30.',
    'Mangan':
        '5 han, ou menos han com fu suficientes para chegar a 2.000 pontos básicos. Sem arredondamento para cima até mangan.',
    'Haneman': '6–7 han.',
    'Baiman': '8–10 han.',
    'Sanbaiman': '11–12 han.',
    'Kazoe Yakuman': '13 han ou mais de yaku comuns e dora.',
    'Yakuman': 'Por yakuman; vários se acumulam.',
  };

  static const _hongKong = {
    'Self-Pick': 'Vencer com a sua própria compra.',
    'Win by Kong Replacement':
        'Compra própria na peça de reposição de um kong. Substitui a Compra própria.',
    'Double Kong Replacement':
        'A primeira peça de reposição forma outro kong, e a reposição dele vence. Substitui os demais prêmios de compra própria.',
    'Concealed Hand':
        'Sem chamadas expostas; kongs ocultos mantêm a mão oculta. Também pontua numa vitória por descarte.',
    'Robbing the Kong': 'Vencer na peça adicionada a um pung exposto.',
    'Moon Under the Sea':
        'Vencer na última peça da muralha ou no último descarte.',
    'All Sequences': 'Quatro chows.',
    'All Triplets': 'Quatro pungs ou kongs.',
    'All Concealed Triplets':
        'Quatro pungs ocultos, por compra própria ou num descarte que completa o par. Substitui Todas trincas.',
    'All Quadruplets': 'Quatro kongs. Substitui os prêmios de trincas.',
    'hkDragonPung': 'Um pung ou kong de qualquer dragão.',
    'Small Three Dragons':
        'Dois pungs de dragão e um par de dragão. Substitui os prêmios de pung de dragão.',
    'Big Three Dragons':
        'Pungs dos três dragões. Substitui os prêmios de pung de dragão.',
    'Seat Wind': 'Um pung ou kong do vento do seu assento.',
    'Round Wind':
        'Um pung ou kong do vento da rodada. Um vento que é ambos vale 2.',
    'Small Four Winds':
        'Três pungs de vento e um par de vento. Substitui os prêmios de vento do assento e da rodada.',
    'Big Four Winds':
        'Pungs dos quatro ventos. Substitui os prêmios de vento do assento e da rodada.',
    'Mixed Flush': 'Um naipe mais honras.',
    'Full Flush': 'Só um naipe. Substitui Naipe único com honras.',
    'Mixed Terminals':
        'Só terminais e honras; inclui Todas trincas. Com trincas ocultas ou quatro kongs, só a melhoria (5 ou 10) é somada.',
    'All Terminals': 'Só 1 e 9. Inclui Todas trincas.',
    'All Honours': 'Só ventos e dragões. Inclui Todas trincas.',
    'Seven Pairs':
        'Sete pares diferentes, uma regra de variante que está ativada. Combina com os naipes únicos e Todos honras.',
    'Nine Gates':
        '1112345678999 oculto em um naipe mais qualquer peça desse naipe.',
    'Thirteen Orphans':
        'Uma de cada terminal e honra mais uma peça igual.',
    'Blessing of Heaven': 'O dealer vence com a mão inicial.',
    'Blessing of Earth':
        'Vencer no primeiro descarte do dealer, antes de qualquer chamada.',
    'Blessing of Man':
        'A primeira compra própria de um não dealer, antes de qualquer chamada.',
    'No Flowers or Seasons': 'Sem peças de bônus expostas.',
    'hkSeatFlower':
        'Uma peça de bônus numerada conforme o seu assento: Leste 1, Sul 2, Oeste 3, Norte 4.',
    'All Flowers': 'As quatro flores. Soma-se à flor do assento.',
    'All Seasons': 'As quatro estações. Soma-se à estação do assento.',
    'Seven Flowers':
        'Uma vitória imediata opcional ao mostrar uma sétima peça de bônus. Nada mais é pontuado.',
    'Eight Flowers':
        'Uma vitória imediata opcional ao mostrar as oito peças de bônus. Nada mais é pontuado.',
    'Chicken Hand':
        'Uma mão completa sem características de pontuação. Só vence com um mínimo de 0 faan.',
  };

  static const _taiwanese = {
    'Self-Drawn':
        'Vencer com a sua própria compra. Soma-se a Mão totalmente oculta.',
    'Concealed Hand': 'Uma mão fechada vencida num descarte.',
    'Fully Concealed Hand':
        'Uma mão fechada vencida por compra própria, em vez de Mão oculta.',
    'Value Honor':
        'Cada pung ou kong de dragão, e um pung ou kong do vento do seu assento.',
    'Flower Tile': 'Cada flor ou estação mostrada, qualquer que seja o número.',
    'No Flower Tiles': 'Sem flores nem estações.',
    'No Honors': 'Sem ventos nem dragões.',
    'No Flower or Honor Tiles':
        'Nenhum dos dois. Substitui os dois prêmios acima.',
    'Melded Kong': 'Cada kong aberto ou adicionado.',
    'Concealed Kong': 'Cada kong oculto.',
    'Two Concealed Pungs':
        'Dois pungs ou kongs ocultos. Um pung completado por um descarte não é oculto.',
    'Three Concealed Pungs': 'Três. Substitui Dois pungs ocultos.',
    'Four Concealed Pungs': 'Quatro. Substitui os níveis menores.',
    'Five Concealed Pungs': 'Cinco. Substitui os níveis menores.',
    'Single Wait': 'A peça vencedora completa o par.',
    'Closed Wait':
        'A peça vencedora é o meio de um chow, como o 5 em 4-5-6.',
    'Robbing the Kong': 'Vencer na peça adicionada a um pung exposto.',
    'Last Tile Draw': 'Compra própria na última peça da muralha.',
    'Win Within 5 Discards': 'Menos de cinco descartes na mesa.',
    'Win Within 5 to 10 Discards':
        'De cinco a nove descartes na mesa. Substituído pelo acima.',
    'Pure Straight': '1-2-3, 4-5-6 e 7-8-9 em um naipe.',
    'All Pungs': 'Cinco pungs ou kongs.',
    'All Chows':
        'Cinco chows, sem flores, e um par que não seja uma honra.',
    'All Chows with Flowers or Honors':
        'Cinco chows com flores ou um par de honra. Substitui Todos chows.',
    'Melded Hand': 'As cinco combinações chamadas, vencida num descarte.',
    'Little Three Dragons': 'Dois pungs de dragão e um par de dragão.',
    'Big Three Dragons':
        'Pungs dos três dragões. Substitui Três dragões menores e as Honras de valor de dragão.',
    'Little Three Winds': 'Dois pungs de vento e um par de vento.',
    'Big Three Winds':
        'Três pungs de vento. Substitui Três ventos menores.',
    'Little Four Winds':
        'Três pungs de vento e um par de vento. Substitui Três grandes ventos.',
    'Big Four Winds':
        'Pungs dos quatro ventos. Substitui os níveis menores de vento.',
    'Half Flush': 'Um naipe mais honras.',
    'Full Flush': 'Só um naipe. Substitui Meio naipe.',
    'Seven Pairs and a Pung':
        'Sete pares diferentes mais um pung: a forma alternativa de 17 peças.',
    'Blessings of Heaven':
        'O dealer vence com as 17 peças iniciais.',
    'Blessings of Earth':
        'Um não dealer vence no primeiro descarte do dealer.',
    'All Flowers':
        'As oito peças de bônus: uma vitória imediata sem pontuar mais nada.',
  };

  static const _mcr = {
    'Big Four Winds': 'Pungs ou kongs dos quatro ventos.',
    'Big Three Dragons': 'Pungs ou kongs dos três dragões.',
    'All Green':
        'Só os 2, 3, 4, 6 e 8 de bambu e os dragões verdes.',
    'Nine Gates':
        '1112345678999 oculto em um naipe, vencido em qualquer peça desse naipe.',
    'Four Kongs': 'Quatro kongs, abertos ou ocultos.',
    'Seven Shifted Pairs':
        'Sete pares de números consecutivos em um naipe, como do 2 ao 8.',
    'Thirteen Orphans':
        'Uma de cada terminal e honra, mais uma segunda de uma delas.',
    'All Terminals': 'Só 1 e 9.',
    'Little Four Winds': 'Três pungs ou kongs de vento e um par de vento.',
    'Little Three Dragons':
        'Dois pungs ou kongs de dragão e um par de dragão.',
    'All Honors': 'Só ventos e dragões.',
    'Four Concealed Pungs': 'Quatro pungs ou kongs ocultos.',
    'Pure Terminal Chows':
        'Dois chows 1-2-3 e dois 7-8-9 em um naipe, com um par de 5 nesse naipe.',
    'Quadruple Chow': 'Quatro chows idênticos em um naipe.',
    'Four Pure Shifted Pungs':
        'Pungs ou kongs de quatro números consecutivos em um naipe.',
    'Four Shifted Chows':
        'Quatro chows em um naipe, cada um um passo ou dois passos acima do anterior.',
    'Three Kongs': 'Três kongs.',
    'All Terminals and Honors':
        'Só 1, 9 e honras, como pungs e um par ou como sete pares.',
    'Seven Pairs':
        'Sete pares; quatro peças idênticas podem contar como dois.',
    'Greater Honors and Knitted Tiles':
        'As sete honras mais sete peças de um conjunto entrelaçado 1-4-7, 2-5-8, 3-6-9, um naipe cada, sem pares.',
    'All Even Pungs':
        'Pungs ou kongs de 2, 4, 6 ou 8, e um par dos mesmos.',
    'Full Flush': 'Só um naipe.',
    'Pure Triple Chow': 'Três chows idênticos em um naipe.',
    'Pure Shifted Pungs':
        'Pungs ou kongs de três números consecutivos em um naipe.',
    'Upper Tiles': 'Só 7, 8 e 9.',
    'Middle Tiles': 'Só 4, 5 e 6.',
    'Lower Tiles': 'Só 1, 2 e 3.',
    'Pure Straight': '1-2-3, 4-5-6 e 7-8-9 em um naipe.',
    'Three-Suited Terminal Chows':
        '1-2-3 e 7-8-9 em cada um de dois naipes, e um par de 5 no terceiro.',
    'Pure Shifted Chows':
        'Três chows em um naipe, cada um um passo ou dois passos acima do anterior.',
    'All Fives': 'Todas as combinações e o par incluem um 5.',
    'Triple Pung': 'Pungs ou kongs do mesmo número nos três naipes.',
    'Three Concealed Pungs': 'Três pungs ou kongs ocultos.',
    'Lesser Honors and Knitted Tiles':
        '14 peças soltas diferentes das honras e de um conjunto entrelaçado 1-4-7, 2-5-8, 3-6-9.',
    'Knitted Straight':
        '1-4-7, 2-5-8 e 3-6-9, cada um em um naipe diferente, mais uma combinação e um par.',
    'Upper Four': 'Só 6, 7, 8 e 9.',
    'Lower Four': 'Só 1, 2, 3 e 4.',
    'Big Three Winds': 'Pungs ou kongs de três ventos.',
    'Mixed Straight': '1-2-3, 4-5-6 e 7-8-9, um em cada naipe.',
    'Reversible Tiles':
        'Só peças que ficam iguais de cabeça para baixo: 1, 2, 3, 4, 5, 8, 9 de círculos, 2, 4, 5, 6, 8, 9 de bambu e dragões brancos.',
    'Mixed Triple Chow': 'O mesmo chow nos três naipes.',
    'Mixed Shifted Pungs':
        'Pungs ou kongs de três números consecutivos, um em cada naipe.',
    'Chicken Hand':
        'Uma mão que não vale nenhum outro fan, fora as flores.',
    'Last Tile Draw': 'Compra própria na última peça da muralha.',
    'Last Tile Claim': 'Vencer no último descarte.',
    'Out with Replacement Tile':
        'Compra própria na peça de reposição de um kong.',
    'Robbing the Kong':
        'Vencer na peça que outro jogador adiciona a um pung aberto.',
    'Two Concealed Kongs': 'Dois kongs ocultos.',
    'All Pungs': 'Quatro pungs ou kongs e um par.',
    'Half Flush': 'Um naipe mais honras.',
    'Mixed Shifted Chows':
        'Três chows, um em cada naipe, cada um um passo acima do anterior.',
    'All Types':
        'Aparecem caracteres, bambu, círculos, ventos e dragões.',
    'Melded Hand':
        'Todas as combinações abertas, vencida num descarte que completa o par.',
    'Two Dragon Pungs': 'Dois pungs ou kongs de dragão.',
    'Outside Hand':
        'Todas as combinações e o par incluem um terminal ou uma honra.',
    'Fully Concealed': 'Sem combinações abertas, vencida por compra própria.',
    'Two Melded Kongs': 'Dois kongs abertos.',
    'Last Tile':
        'Vencer na última cópia de uma peça, com as outras três já visíveis.',
    'Dragon Pung': 'Um pung ou kong de dragão.',
    'Prevalent Wind': 'Um pung ou kong do vento da rodada.',
    'Seat Wind': 'Um pung ou kong do vento do seu assento.',
    'Concealed Hand': 'Sem combinações abertas, vencida num descarte.',
    'All Chows': 'Quatro chows e um par de naipe.',
    'Tile Hog':
        'As quatro cópias de uma peça usadas sem fazer um kong.',
    'Double Pung': 'Pungs ou kongs do mesmo número em dois naipes.',
    'Two Concealed Pungs': 'Dois pungs ou kongs ocultos.',
    'Concealed Kong': 'Um kong oculto.',
    'All Simples': 'Sem terminais nem honras.',
    'Pure Double Chow': 'Dois chows idênticos em um naipe.',
    'Mixed Double Chow': 'O mesmo chow em dois naipes.',
    'Short Straight':
        'Dois chows que formam seis números consecutivos em um naipe.',
    'Two Terminal Chows': '1-2-3 e 7-8-9 em um naipe.',
    'Pung of Terminals or Honors':
        'Um pung ou kong de 1, 9, ou de um vento que não seja nem o do assento nem o da rodada.',
    'Melded Kong': 'Um kong aberto.',
    'One Voided Suit': 'Falta um dos três naipes.',
    'No Honors': 'Sem ventos nem dragões.',
    'Edge Wait':
        'Vencer no 3 de 1-2 ou no 7 de 8-9, a única espera.',
    'Closed Wait':
        'Vencer na peça do meio de um chow, a única espera.',
    'Single Wait': 'Vencer no par, a única espera.',
    'Self-Drawn': 'Vencer com a sua própria compra.',
    'Flower Tiles':
        'Cada flor, somada depois do mínimo de 8 pontos.',
    mcrMixedKongs: 'Um kong aberto e um oculto.',
  };

  static const _sichuan = {
    'Root':
        'Cada grupo de quatro peças idênticas na mão, seja kong ou não, sete pares incluídos.',
    'All Pungs': 'Quatro pungs ou kongs e um par.',
    'Full Flush': 'Só um naipe.',
    'Seven Pairs':
        'Sete pares; quatro peças idênticas podem ser dois deles.',
    'Golden Single Wait':
        'Quatro combinações expostas, e a vitória completa o par. Inclui Todos pungs.',
    'Win after Kong': 'Compra própria na peça de reposição de um kong.',
    'Robbing the Kong': 'Vencer na peça adicionada a um pung exposto.',
    'Shoot after Kong':
        'Vencer no descarte que um jogador faz logo após o seu kong.',
    'Under the Sea':
        'Vencer na última peça da muralha, ou no descarte seguinte.',
  };

  static const _fuzhou = {
    'Base Points': 'Toda mão começa em 5.',
    'Flower Points':
        'Cada flor, estação, vento ou dragão separado.',
    'Full Bloom':
        'Um conjunto completo: quatro flores, quatro estações, ou quatro de um vento ou dragão. Soma-se aos Pontos de flores.',
    'Gold Points': 'Cada peça de Ouro na mão vencedora.',
    'Dealer Continuation':
        'As vitórias consecutivas do dealer, um ponto cada.',
    'Open Kong': 'Um kong feito com uma peça reivindicada.',
    'Concealed Kong': 'Um kong feito com quatro peças que você comprou.',
    'All Sequences':
        'Cinco sequências e um par; os Ouros podem substituir peças.',
    'One Flower': 'Exatamente uma flor separada.',
    'Golden Pair': 'O par são duas peças de Ouro.',
    'Three Gold Knockdown': 'Três peças de Ouro na mão vencedora.',
    'Golden Dragon': 'Três peças de Ouro como uma combinação própria.',
    'Robbing the Gold':
        'Pronto quando o Ouro é virado: você vence nele antes de qualquer compra.',
    'Blessing of Earth':
        'Um não dealer vence no primeiro descarte do dealer.',
    'Blessing of Heaven': 'O dealer faz compra própria no primeiro turno.',
  };
}
