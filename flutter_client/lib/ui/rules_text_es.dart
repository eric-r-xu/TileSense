/// Spanish rules text, following [EnRulesText] section for section. Mahjong
/// terms (han, fu, faan, tai, fan, chow, pung, kong, yaku, dora…) are kept as
/// on the score screen; everything else is translated.
library;

import 'package:mahjong_core/ruleset.dart';

import 'rules_content.dart';
import 'rules_text.dart';

class EsRulesText extends RulesText {
  const EsRulesText();

  // Lines several variants share.
  static const _drawDiscard = 'Roba una ficha y luego descarta una.';
  static const _hold13 = 'Mantén 13 fichas entre robos.';
  static const _winFirst = 'Una reclamación de victoria gana a cualquier otra.';
  static const _priority = 'Ganar gana a kong o pung, que ganan a chow.';
  static const _lastDiscard =
      'El último descarte solo se puede reclamar para ganar.';
  static const _multiWin =
      'Varios jugadores pueden ganar con el mismo descarte.';
  static const _hiddenKongs =
      'Los kongs ocultos quedan boca abajo hasta que termina la mano.';
  static const _dealerStays =
      'El dealer se queda tras su propia victoria o un empate; si no, el turno de dealer pasa al siguiente.';
  static const _listedBelow = 'Cada patrón está listado abajo.';
  static const _openPdf = 'Abre el PDF para la referencia completa.';

  @override
  List<RuleSection> riichi({required bool sanma}) => [
        RuleSection(
            'setup',
            'Las fichas y el objetivo',
            sanma
                ? const [
                    'Tres jugadores, 108 fichas: se quitan los caracteres del 2 al 8.',
                    'El asiento de enfrente está vacío.',
                    _hold13,
                    'Gana con cuatro combinaciones y un par.',
                    'Siete pares y Trece huérfanos son formas ganadoras especiales.',
                    'Empieza con 35.000 puntos.',
                  ]
                : const [
                    'Cuatro jugadores, 136 fichas con los cincos rojos incluidos.',
                    _hold13,
                    'Gana con cuatro combinaciones y un par.',
                    'Una combinación son tres fichas de un palo en escalera, o tres fichas idénticas; un kan son cuatro.',
                    'Siete pares y Trece huérfanos son formas ganadoras especiales.',
                    'Empieza con 25.000 puntos.',
                  ]),
        RuleSection(
            'calls',
            'Robar, descartar y llamar',
            sanma
                ? const [
                    _drawDiscard,
                    'Se permiten pon y kan; chi no.',
                    'Tras un pon, descarta una ficha de otro tipo antes de declarar un kan o apartar un Norte.',
                    'Un kan roba una ficha de reemplazo del muro muerto.',
                    'El pon y el kan abierto hacen que la mano sea abierta, lo que cambia los yaku que puede puntuar.',
                  ]
                : const [
                    _drawDiscard,
                    'Chi toma una escalera del jugador anterior a ti; pon toma un trío, kan un cuarteto.',
                    'Tras un chi o un pon, no puedes descartar de inmediato el tipo de ficha llamado (kuikae).',
                    'Tras un chi, también está prohibida la ficha alternativa que completa la misma escalera de dos fichas.',
                    _winFirst,
                    'Un kan roba una ficha de reemplazo del muro muerto.',
                    'El chi, el pon y el kan abierto hacen que la mano sea abierta, lo que cambia los yaku que puede puntuar.',
                  ]),
        const RuleSection('winning', 'Ganar y el mínimo de yaku', [
          'Tsumo gana con tu propio robo; ron gana con un descarte.',
          'Necesitas al menos un yaku; los dora solos no bastan.',
          'No hay más mínimo de puntos que ese: la victoria más pequeña es de 1 han, que vale 1.000 puntos con 30 fu en un ron (1.500 para el dealer).',
          'Para tener siempre un yaku, mantén la mano cerrada para riichi, o reúne un pung de dragón, del viento de la ronda o del viento de tu asiento.',
        ]),
        RuleSection(
            'furiten',
            'Furiten: cuando no puedes hacer ron',
            [
              'El furiten bloquea el ron sobre tus fichas ganadoras, pero aún puedes ganar por tsumo.',
              'La mesa muestra FURITEN cuando tu mano lista está en furiten.',
              'Antes de cada descarte, comprueba que ninguna de tus esperas esté entre tus propios descartes.',
            ],
            nameHeading: 'Tipo',
            valueHeading: 'Dura',
            entries: [
              RuleEntry('Furiten por descarte', 'Mientras la espera siga',
                  'Una ficha que esperas está entre tus propios descartes, aunque otro jugador se la haya llevado${sanma ? ' (con pon o kan; el sanma no tiene chi)' : ''}. Evítalo: antes de descartar, compara tus esperas con tus descartes y cambia la espera si hace falta. Aquí el 6 de círculos se descartó antes.',
                  alias: 'Discard furiten',
                  example: sanma
                      ? '123s 456s 789s 99m 45p → 3p 6p'
                      : '123m 456m 789s 99p 45p → 3p 6p'),
              RuleEntry('Furiten temporal', 'Hasta tu próximo robo',
                  'Dejaste pasar una ficha ganadora, por decisión propia o porque la mano no tenía yaku. Evítalo: haz ron cuando puedas y asegúrate de que tu mano tenga un yaku antes de esperar. Aquí dejaste pasar el 6 de círculos.',
                  alias: 'Temporary furiten',
                  example: sanma
                      ? '111m 567p 345s 99s 78p → 6p 9p'
                      : '234m 567p 345s 99s 78p → 6p 9p'),
              RuleEntry('Furiten por riichi', 'El resto de la mano',
                  'Dejaste pasar una ficha ganadora después de declarar riichi, así que dura hasta el final de la mano. Evítalo: haz siempre ron sobre una ficha ganadora y, antes de declarar riichi, comprueba que ninguna espera esté en tus descartes. Aquí dejaste pasar el 5 de ${sanma ? 'círculos' : 'caracteres'}.',
                  alias: 'Riichi furiten',
                  example: sanma
                      ? '111m 456s 789s 55s 46p → 5p'
                      : '123m 456p 789s 55s 46m → 5m'),
            ]),
        const RuleSection('riichi', 'Riichi y dora', [
          'Con una mano cerrada y lista y puntos suficientes, declara riichi y paga un depósito de 1.000 puntos.',
          'La mano queda entonces bloqueada: descarta cada ficha que robes, salvo los kans permitidos.',
          'Los yaku y los dora suman han; los fu reflejan la forma de la mano.',
          'Los indicadores de dora marcan fichas de bonificación, y los cincos rojos también suman han.',
          'Una victoria con riichi revela además los ura dora.',
        ]),
        if (sanma)
          const RuleSection('kita', 'Kita: apartar el Norte', [
            'En tu turno, aparta un Norte para 1 han de bonificación y roba una ficha de reemplazo.',
            'Los indicadores de dora y ura que señalan al Norte suman más.',
            'Tras el riichi, solo se puede apartar un Norte recién robado.',
            'El kita cancela el ippatsu y las bonificaciones del primer turno.',
            'Los rivales pueden hacer ron al Norte; esto no es robar un kan.',
            'El kita y los kans comparten ocho robos de reemplazo.',
            'Un indicador de 1 de caracteres convierte el 9 de caracteres en dora, y viceversa.',
          ]),
        RuleSection(
            'payments',
            'Puntuaciones y pagos',
            sanma
                ? const [
                    'Los han y los fu fijan los puntos; las manos límite y el yakuman superan la tabla.',
                    'En un ron, paga quien descarta.',
                    'En un ron múltiple, el honba y los depósitos de riichi van solo al ganador más cercano en orden de turno tras quien descarta.',
                    'En un tsumo, los dos rivales pagan su parte de cuatro jugadores; nadie cubre el asiento vacío (pérdida de tsumo).',
                    'En un empate por agotamiento, los jugadores no listos pagan a los listos 2.000 puntos en total.',
                    'Una mano cerrada con solo descartes de terminales/honores sin reclamar recibe nagashi mangan en un empate por agotamiento (se permiten kans ocultos; no se exige tenpai).',
                    'Cada jugador que lo cumple recibe pagos de mangan por tsumo en lugar de los pagos de tenpai.',
                    'Sin bono de honba; las varillas de riichi pasan a la siguiente mano, el honba aumenta y el dealer repite exactamente cuando está en tenpai.',
                    'Los pagos de nagashi usan la pérdida de tsumo: 8.000 en total para el dealer, 6.000 para un no dealer; el kita no descalifica la mano.',
                    'El único empate abortivo es el de nueve terminales.',
                  ]
                : const [
                    'Los han y los fu fijan los puntos; las manos límite y el yakuman superan la tabla.',
                    'En un ron, paga quien descarta; en un tsumo, paga cada rival, con una parte mayor para el dealer.',
                    'El honba aumenta los pagos; en un ron múltiple, el honba y los depósitos de riichi van solo al ganador más cercano en orden de turno tras quien descarta.',
                    'En un empate por agotamiento, los jugadores no listos pagan a los listos 3.000 puntos en total.',
                    'Una mano cerrada con solo descartes de terminales/honores sin reclamar recibe nagashi mangan en un empate por agotamiento (se permiten kans ocultos; no se exige tenpai).',
                    'Cada jugador que lo cumple recibe pagos de mangan por tsumo en lugar de los pagos de tenpai.',
                    'Sin bono de honba; las varillas de riichi pasan a la siguiente mano, el honba aumenta y el dealer repite exactamente cuando está en tenpai.',
                    'Algunos casos raros de fu y ciertas reglas de doble yakuman se aproximan.',
                  ]),
        RuleSection(
            'game',
            'Dealer y duración de la partida',
            sanma
                ? const [
                    'Una partida completa es Este y Sur, tres manos cada una; solo Este son tres manos.',
                    'Las repeticiones del dealer pueden alargar la partida.',
                  ]
                : const [
                    'Una partida completa (hanchan) es Este y Sur, cuatro manos cada una; solo Este son cuatro manos.',
                    'El dealer repite tras ganar, o cuando está listo en un empate por agotamiento.',
                    'Cuatro fichas de viento iguales en los cuatro primeros descartes ininterrumpidos terminan la mano.',
                    'El ron sobre el cuarto viento tiene prioridad.',
                    'Si nadie tiene 30.000 puntos cuando Sur 4 pasa el turno de dealer, el hanchan se extiende al Oeste.',
                    'En el Oeste, la partida termina cuando el dealer pasa con alguien en 30.000 o más, o cuando Oeste 4 pasa el turno de dealer.',
                    'Las repeticiones del dealer tienen prioridad, también en Oeste 4.',
                  ]),
        RuleSection('source', 'Acerca de este resumen', [
          'Una guía rápida de las reglas de TileSense; las listas de arriba cubren todos los yaku, reglas de fu y límites que cuenta el puntuador.',
          if (sanma)
            'El sanma sigue la referencia de Sanma del Japanese Mahjong Wiki.',
          'Abre la referencia externa para más detalle.',
        ]),
      ];

  @override
  List<RuleSection> hongKong(String minimum) => [
        const RuleSection('setup', 'Las fichas y el objetivo', [
          'Cuatro jugadores, 144 fichas con ocho flores y estaciones incluidas.',
          _hold13,
          'Gana con cuatro combinaciones y un par, Siete pares o Trece huérfanos.',
          'Las flores se muestran y se reponen desde la cola del muro, como los reemplazos de kong; no hay muro muerto.',
        ]),
        const RuleSection('calls', 'Robar, descartar y llamar', [
          _drawDiscard,
          'Chow toma una escalera solo del jugador anterior a ti; pung toma un trío, kong un cuarteto.',
          _priority,
          'Los kongs añadidos se pueden robar; los ocultos no.',
          _multiWin,
          _lastDiscard,
        ]),
        RuleSection('winning', 'Ganar y el mínimo', [
          minimum,
          'Una mano por debajo del mínimo no puede ganar.',
          'Con 0 faan, una mano pollo sin ninguna característica de puntuación puede ganar.',
          'El Robo propio suma faan, así que una mano demasiado pequeña para ganar con un descarte puede ganar con un robo.',
          'No hay riichi ni furiten.',
        ]),
        const RuleSection(
            'minimum',
            'Elegir un mínimo',
            [
              'Todos en la mesa juegan con el mismo mínimo, fijado antes de empezar la partida.',
              'Subirlo favorece las manos con verdaderas características de puntuación frente a las baratas.',
            ],
            nameHeading: 'Mínimo',
            valueHeading: 'Ideal para',
            entries: [
              RuleEntry('0 faan', 'Aprender',
                  'Cualquier mano completa gana, incluso una mano pollo sin características de puntuación; las partidas más rápidas y el lugar más fácil para empezar.'),
              RuleEntry('1 faan', 'Juego informal',
                  'La mano necesita una característica de puntuación, como un pung de dragón o el Robo propio.'),
              RuleEntry('2 faan', 'Juego constante',
                  'Una mano simple ya no gana, así que tienes que buscar una o dos características.'),
              RuleEntry('3 faan', 'Juego tradicional',
                  'El mínimo habitual en el juego tradicional; el Robo propio sigue contando, así que una mano a un faan de ganar con un descarte puede ganar con el muro.'),
            ]),
        const RuleSection('scoring', 'Faan y flores', [
          'Las características independientes se suman; una característica mejorada sustituye a la inferior.',
          'Las flores y estaciones pueden añadir bonificaciones.',
          'Mostrar una séptima u octava ficha de bonificación ofrece una victoria inmediata de flores (3 u 8 faan) antes del robo de reemplazo.',
          _listedBelow,
        ]),
        const RuleSection('payments', 'Pagos', [
          'Puntos de tabla para 0–13 faan: 1, 2, 4, 8, 16, 24, 32, 48, 64, 96, 128, 192, 256, 384; los totales mayores se quedan en 384.',
          'Victoria por descarte: quien descarta paga solo a cada ganador el doble.',
          'Robo propio: cada rival paga los puntos de la tabla.',
          'Los empates no pagan nada, y no hay multiplicador de dealer ni bono por repetición.',
        ]),
        const RuleSection('game', 'Dealer y duración de la partida', [
          _dealerStays,
          'Juega Este y Sur (ocho repartos programados) o solo Este (cuatro); las repeticiones alargan la partida.',
          'Los saldos negativos de fichas no terminan la partida.',
        ]),
        const RuleSection('source', 'Acerca de este resumen', [
          'Basado en la Hoja de reglas del mahjong de Hong Kong v1.0 de danma, con pagos de estilo nuevo en los que quien descarta paga todo.',
          _openPdf,
        ]),
      ];

  @override
  List<RuleSection> taiwanese(String minimum) => [
        const RuleSection('setup', 'Las fichas y el objetivo', [
          'Cuatro jugadores, 144 fichas con flores y estaciones incluidas.',
          'Mantén 16 fichas entre robos.',
          'Gana con 17 fichas (tus 16 más la ficha ganadora): cinco combinaciones y un par, o siete pares distintos más un pung.',
          'Un kong cuenta como una combinación.',
          'Las flores se muestran y se reponen automáticamente.',
        ]),
        const RuleSection('calls', 'Robar, descartar y llamar', [
          _drawDiscard,
          'Chow toma una escalera del jugador anterior a ti; pung y kong toman fichas iguales.',
          _winFirst,
          _hiddenKongs,
          'No hay riichi, dora ni bonificación por cinco rojo.',
          _lastDiscard,
        ]),
        RuleSection('winning', 'Ganar y el mínimo', [
          minimum,
          'El mínimo es una regla de la casa de TileSense; una mano por debajo no puede ganar.',
          'Dejar pasar un descarte ganador bloquea esa espera hasta tu próximo robo.',
          'Tus propios descartes anteriores no causan un furiten al estilo riichi.',
        ]),
        const RuleSection(
            'minimum',
            'Elegir un mínimo',
            [
              'Los puntos de TileSense son más altos que los tai de Taiwán, así que cualquier mínimo aquí es más estricto de lo que parece.',
              'El punto propio del Robo propio cuenta, así que una mano a un punto de ganar aún puede ganar con el muro.',
            ],
            nameHeading: 'Mínimo',
            valueHeading: 'Ideal para',
            entries: [
              RuleEntry('1 tai', 'Lo más cercano a Taiwán',
                  'Casi cualquier mano completa gana, como en la mayoría de las partidas taiwanesas.'),
              RuleEntry('3 tai', 'Juego constante',
                  'Una mano simple ya no gana, así que necesitas uno o dos patrones.'),
              RuleEntry('5 tai', 'Juego estricto (predeterminado)',
                  'El número de la hoja original y una regla de la casa de TileSense: el ajuste más estricto y lento, donde las manos necesitan patrones de verdad.'),
            ]),
        const RuleSection('scoring', 'Puntos aditivos y flores', [
          'Los patrones suman tai fijos (los puntos de la hoja original) en lugar de la tabla de duplicación de Hong Kong.',
          'Las bonificaciones de flores cuentan para el mínimo.',
          'Ocho flores pueden formar una victoria especial de flores.',
          _listedBelow,
        ]),
        const RuleSection('payments', 'Pagos y racha del dealer', [
          'Robo propio: cada rival paga el valor completo.',
          'Victoria por descarte: solo paga quien descarta.',
          'Racha del dealer: +0, 2, 4 o 6 para cero, una, dos o tres o más victorias consecutivas anteriores del dealer.',
          'El bono de racha se aplica cuando el dealer gana o entrega la victoria; un empate lo reinicia.',
        ]),
        const RuleSection('game', 'Dealer y duración de la partida', [
          _dealerStays,
          'Juega Este y Sur, o una partida más corta de solo Este; las repeticiones alargan la partida.',
        ]),
        const RuleSection('source', 'Acerca de este resumen', [
          'Basado en el folleto de Mahjong taiwanés del San Diego Mahjong Club, de Nathanael J. Reynolds, con el mínimo configurable de TileSense.',
        ]),
      ];

  @override
  List<RuleSection> mcr() => const [
        RuleSection('setup', 'Las fichas y el objetivo', [
          'Cuatro jugadores, 144 fichas con ocho flores incluidas.',
          _hold13,
          'Gana con cuatro combinaciones y un par, o con una forma especial como Siete pares, Trece huérfanos o una mano entrelazada.',
          'Cuatro fichas idénticas pueden contar como dos pares.',
          'Las flores siempre se muestran y se reponen; no hay muro muerto.',
        ]),
        RuleSection('calls', 'Robar, descartar y llamar', [
          'Chow toma solo del jugador anterior a ti.',
          _priority,
          'No puedes hacer kong en el turno en que haces chow o pung.',
          _hiddenKongs,
          _lastDiscard,
          'Si varios jugadores reclaman Hu con un descarte, gana solo el más cercano tras quien descarta.',
        ]),
        RuleSection('winning', 'El mínimo de 8 puntos', [
          'Una victoria necesita 8 puntos antes de las flores; 7 más flores no basta.',
          'Una mano sin nada más puntúa Mano pollo (8).',
          'Cuenta mientras construyes: un patrón que vale 8 o más gana solo, mientras que los menores deben sumar 8.',
          'No hay riichi, furiten ni honba.',
        ]),
        RuleSection('scoring', '81 fan y exclusiones', [
          'El puntuador comprueba los 81 fan y sus reglas de combinación, y toma el total legal más alto.',
          'Los fan que se solapan o están implícitos no siempre se suman.',
          'Las flores suman 1 punto cada una, solo una vez alcanzado el mínimo.',
          'Cada fan, y el fan que excluye, está listado abajo.',
        ]),
        RuleSection('payments', 'Pagos', [
          'Robo propio: cada rival paga F + 8, donde F son los puntos de la mano con flores.',
          'Victoria por descarte: quien descarta paga F + 8 y los otros dos 8 cada uno.',
          'Los empates no pagan nada; las puntuaciones empiezan en 0 y pueden ser negativas.',
        ]),
        RuleSection('game', 'Dealer y duración de la partida', [
          'El turno de dealer pasa tras cada mano, con victoria o empate.',
          'Una partida completa son 16 manos, cuatro por viento; la práctica son cuatro manos del Este.',
        ]),
        RuleSection('source', 'Acerca de este resumen', [
          'Basado en las Reglas de competición de mahjong de la World Mahjong Organization.',
          'La administración de torneos y las sanciones arbitrales no forman parte del juego.',
          _openPdf,
        ]),
      ];

  @override
  List<RuleSection> sichuan() => const [
        RuleSection('setup', 'Las fichas y el objetivo', [
          'Cuatro jugadores, 108 fichas de palo: sin honores ni flores.',
          _hold13,
          'Gana con cuatro combinaciones y un par, o Siete pares; cuatro fichas idénticas pueden contar como dos pares.',
          'No hay cincos rojos ni muro muerto; los reemplazos de kong vienen de la cola del muro.',
        ]),
        RuleSection('void', 'Elige un palo vacío', [
          'Antes de jugar, elige un palo al que renunciar.',
          'No puedes ganar mientras tengas o hayas abierto ese palo.',
          'Cualquier ficha suya que quede en la mano tras un empate conlleva una penalización grande.',
          'Los rivales ven tu elección en tu primer descarte.',
        ]),
        RuleSection('calls', 'Llamadas y continuación de la mano', [
          'Se permiten pung y kong; chow no, aunque las escaleras en tu mano están bien.',
          'Un ganador sale y los demás siguen jugando.',
          _multiWin,
          'La mano termina cuando han ganado tres jugadores o se agota el muro.',
          _lastDiscard,
        ]),
        RuleSection('winning', 'Ganar y victorias pasadas', [
          'No hay fan mínimo, riichi ni honba.',
          'Cualquier mano completa gana, incluso una simple que vale 1 punto, así que una victoria pequeña y rápida es una opción real.',
          'Tras dejar pasar un Hu, no puedes ganar con esa ficha de otro jugador hasta tu próximo turno, ni con otro descarte salvo que pague más.',
        ]),
        RuleSection('scoring', 'Fan y pagos', [
          'Valores de la mano: 1, 2, 4 y 8 puntos para 0, 1, 2 y 3+ fan.',
          'Todos pungs y cada raíz (cuatro fichas idénticas) suman 1 fan; Un solo palo y Siete pares suman 2; las bonificaciones de situación suman más.',
          'Victoria por descarte: quien descarta paga a cada ganador el valor de la mano.',
          'Robo propio: cada rival que sigue en juego paga el valor de la mano + 1.',
        ]),
        RuleSection('settlement', 'Kongs y liquidación al final del muro', [
          'Kong oculto: 2 de cada rival activo.',
          'Kong reclamado: 2 de quien descartó.',
          'Kong añadido: 1 de cada rival activo, y solo con la ficha recién robada.',
          'Los pagos de kong se cancelan si el kong es robado o lo sigue un descarte ganador.',
          'Un jugador que sigue en juego y no está listo al final del muro no recibe pagos de kong.',
          'Al final del muro, cada jugador no listo paga a cada jugador listo el valor de su mejor espera.',
        ]),
        RuleSection('game', 'Dealer y duración de la partida', [
          'Las puntuaciones empiezan en 0; la práctica son cuatro manos, una partida completa ocho, sin viento de la ronda.',
          'El primer ganador reparte a continuación; si varios ganan con ese primer descarte, reparte quien descartó.',
          'Si nadie gana, el dealer se queda.',
        ]),
        RuleSection('source', 'Acerca de este resumen', [
          'Basado en la referencia rápida de las Reglas sangrientas de Sichuan de mahjongpictureguide.com, con las decisiones propias de TileSense sobre liquidación y orden de turnos donde calla.',
          _openPdf,
        ]),
      ];

  @override
  List<RuleSection> fuzhou() => const [
        RuleSection('setup', 'Las fichas y el objetivo', [
          'Cuatro jugadores, 144 fichas: tres palos, vientos, dragones y ocho flores y estaciones.',
          'Mantén 16 fichas entre robos.',
          'Gana con 17 fichas (tus 16 más la ficha ganadora): cinco combinaciones y un par.',
          'Cada viento, dragón, flor y estación es una flor: apártala en cuanto la tengas y roba una de reemplazo del final del muro.',
          'Las últimas 18 fichas del muro nunca se roban; la mano es un empate cuando se agotan las demás.',
        ]),
        RuleSection('gold', 'El Oro', [
          'Una vez repuestas las flores, el dealer voltea la última de las fichas reservadas: el Oro.',
          'La ficha volteada es solo el indicador y nadie puede tenerla, así que los Oros son las otras tres fichas de ese tipo: tres, no cuatro.',
          'Cada Oro es comodín: sustituye a cualquier ficha de tu mano y puntúa un punto.',
          'Si se voltea una flor o una estación, todas las demás flores y estaciones, sea cual sea su número, son Oro: siete Oros, ya que cada una existe una sola vez.',
          'Si se voltea un viento o un dragón, los otros tres de ese tipo son Oro.',
          'Voltear una flor no convierte en Oro los vientos y dragones.',
          'Un Oro no se puede usar para chow, pung ni kong, y nadie puede reclamar uno que descartes.',
          'Si descartas un Oro, solo podrás ganar por robo propio durante el resto de la mano.',
          'Robo del Oro: si tus 16 fichas están listas cuando se voltea, ganas al instante, antes de que nadie robe.',
        ]),
        RuleSection('calls', 'Llamadas', [
          'Pung y kong de cualquier jugador; chow solo del jugador anterior a ti.',
          _lastDiscard,
          'Solo un jugador puede ganar con un descarte: el más cercano en turno tras quien descarta.',
          _priority,
        ]),
        RuleSection('winning', 'Ganar', [
          'No hay puntuación mínima, riichi ni furiten: cualquier mano completa gana.',
          'El robo propio del dealer en el primer turno es Bendición del Cielo; un no dealer que gana con el primer descarte del dealer es Bendición de la Tierra.',
        ]),
        RuleSection('scoring', 'Puntuación', [
          'Pago = (5 base + flores + Oros + la racha del dealer + kongs) × 2, más manos especiales.',
          'Las flores puntúan 1 cada una; cada juego completo (cuatro flores, cuatro estaciones, o cuatro de un viento o dragón) suma 6.',
          'Los kongs puntúan 1 abiertos y 2 ocultos.',
          'Las manos especiales se suman tras la duplicación, y las tres manos de Oro no se acumulan.',
          'Una victoria por descarte la paga solo quien descarta; un robo propio, los otros tres.',
        ]),
        RuleSection('game', 'Dealer y duración de la partida', [
          'Todos empiezan con 500 puntos.',
          'El dealer se queda tras ganar y cada victoria consecutiva suma un punto a sus manos; una victoria de cualquier otro, o un empate, pasa el turno de dealer.',
          'Una partida completa son ocho manos (Este y Sur), la práctica son cuatro.',
        ]),
        RuleSection('source', 'Acerca de este resumen', [
          'Basado en la Guía para principiantes del mahjong de Fuzhou de Mahjong Pros.',
          'Donde la guía se contradice, manda su tabla: Todas escaleras vale 10 puntos.',
        ]),
      ];

  @override
  String hongKongDefaultMinimum(int faan, List<int> choices) =>
      'Mínimo predeterminado: $faan faan; elige ${choices.join(', ')} antes de jugar.';
  @override
  String hongKongTableMinimum(int faan) => 'Mínimo de esta mesa: $faan faan.';
  @override
  String taiwaneseDefaultMinimum(int tai, List<int> choices) =>
      'Mínimo predeterminado: $tai tai; elige ${choices.join(', ')} antes de jugar.';
  @override
  String taiwaneseTableMinimum(int tai) => 'Mínimo de esta mesa: $tai tai.';

  @override
  String groupTitle(String id) => switch (id) {
        'yaku' => 'Todos los yaku',
        'yakuman' => 'Yakuman',
        'dora' => 'Dora y han de bonificación',
        'fu' => 'Fu',
        'limits' => 'Manos límite',
        'faan' => 'Todas las características de faan',
        'tai' => 'Todos los patrones de puntuación',
        'sichuanFan' => 'Todos los fan',
        'fuzhouPoints' => 'Todas las líneas de puntuación',
        _ => 'Patrones de ${id.substring(3)} fan',
      };

  @override
  List<String> groupIntro(String id) => switch (id) {
        'yaku' => const [
            'Una victoria necesita al menos un yaku; los dora nunca cuentan solos.',
            'De dos yaku relacionados, el más fuerte sustituye al más débil.',
          ],
        'yakuman' => const [
            'Cada yakuman son 8.000 puntos básicos, y se acumulan.',
            'No implementados: Tenhou, Chiihou, Renhou y Suukantsu.',
          ],
        'dora' => const [
            'Los han de bonificación cuentan solo con un yaku, y nunca se suman al yakuman.'
          ],
        'fu' => const [
            'Los fu miden la forma de la mano: súmalos y luego redondea.'
          ],
        'limits' => const [
            'Los puntos básicos son fu × 2^(han + 2), elevados a estos límites.',
            'El ron paga 4× lo básico, o 6× al dealer.',
            'Tsumo: el dealer paga 2× y los demás 1×; un dealer que gana recibe 2× de todos.',
            'Cada pago se redondea hacia arriba a los 100 siguientes.',
          ],
        'faan' => const [
            'Las características independientes se suman; los totales de más de 13 faan se muestran pero se pagan como 13.'
          ],
        'tai' => const [
            'Los puntos se suman; en una familia escalonada solo cuenta el más fuerte.',
            'No implementados: el Riichi (10) y el Robo de la flor (20) de la hoja.',
          ],
        'sichuanFan' => const [
            'Los fan se suman; 0, 1, 2 y 3+ fan pagan 1, 2, 4 y 8 puntos.'
          ],
        'fuzhouPoints' => const [
            'Las primeras líneas se suman en el total que se duplica; las manos especiales se añaden después.',
            'Par dorado, Derribo de tres oros y Dragón dorado no se acumulan: cuenta el más alto.',
          ],
        'mcr88' => const [
          'Los 81 fan del Apéndice 1; el puntuador toma el total legal más alto.',
          'Los fan nombrados tras «No con» están implícitos y no se suman de nuevo.',
        ],
        _ => const [],
      };

  @override
  String get nameHeading => 'Patrón';
  @override
  String get valueHeading => 'Valor';
  @override
  String get exampleHeading => 'Ejemplo';

  @override
  String value(ValueUnit unit, ScoringPattern p) {
    final each = p.each ? ' cada uno' : '';
    return switch (unit) {
      ValueUnit.han when p.yakuman > 0 =>
        p.yakuman == 1 ? 'Yakuman' : 'Doble yakuman',
      ValueUnit.han when p.closedOnly => '${p.value} han · solo cerrada',
      ValueUnit.han when p.open != null => '${p.value} han · ${p.open} abierta',
      ValueUnit.han => '${p.value} han$each',
      ValueUnit.faan => '${p.value} faan$each',
      ValueUnit.tai => '${p.value} tai$each',
      ValueUnit.fan || ValueUnit.mcrFan => '${p.value} fan$each',
      ValueUnit.fu => p.value == 0 ? '' : '${p.value} fu',
      ValueUnit.basicPoints => '${groupDigits(p.value)} puntos básicos',
      ValueUnit.points => '${p.value} puntos$each',
    };
  }

  @override
  Map<String, String> get readerNames => const {
        'yakuhaiDragon': 'Trío de dragón',
        'hkDragonPung': 'Pung de dragón',
        'hkSeatFlower': 'Flor o estación del asiento',
        'fuBase': 'Base',
        'fuClosedRon': 'Ron cerrado',
        'fuTsumo': 'Robo propio',
        'fuPinfu': 'Pinfu',
        'fuChiitoitsu': 'Siete pares',
        'fuOpenSimpleTriplet': 'Trío abierto de simples',
        'fuClosedSimpleTriplet': 'Trío oculto de simples',
        'fuOpenHonorTriplet': 'Trío abierto de terminales u honores',
        'fuClosedHonorTriplet': 'Trío oculto de terminales u honores',
        'fuKan': 'Kan',
        'fuValuePair': 'Par de ficha de valor',
        'fuWait': 'Espera cerrada, de borde o única',
        'fuRounding': 'Redondeo',
      };

  @override
  String mcrExcludes(List<String> names) => 'No con: ${names.join(', ')}.';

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
        'Decláralo con una mano cerrada y lista y paga 1.000 puntos; la mano queda entonces bloqueada.',
    'Double Riichi':
        'Riichi en tu primer descarte, antes de cualquier llamada o kan. Sustituye al Riichi.',
    'Ippatsu':
        'Gana dentro de una vuelta de mesa tras declarar riichi, sin llamadas ni kans en medio.',
    'Menzen Tsumo': 'Robo propio con la mano cerrada.',
    'Pinfu':
        'Cuatro escaleras, un par que no sea una ficha de valor y una espera por dos lados.',
    'Iipeiko': 'Dos escaleras idénticas en un palo.',
    'Haitei Raoyue': 'Robo propio con la última ficha del muro vivo.',
    'Houtei Raoyui': 'Ron con el último descarte.',
    'Rinshan Kaihou': 'Victoria con una ficha de reemplazo del muro muerto.',
    'Chankan':
        'Ron con la ficha que otro jugador añade para hacer un kan añadido o, solo con Kokushi Musou, con un kan cerrado.',
    'Tanyao':
        'Sin terminales ni honores en ningún sitio. El tanyao abierto cuenta.',
    'yakuhaiDragon': 'Un trío o kan de cualquier dragón.',
    'Round Wind': 'Un trío o kan del viento de la ronda.',
    'Seat Wind':
        'Un trío o kan del viento de tu asiento. Un viento que es ambos vale 2.',
    'Sanshoku Doujun': 'La misma escalera en los tres palos.',
    'Ittsu': '1-2-3, 4-5-6 y 7-8-9 en un palo.',
    'Chanta':
        'Todas las combinaciones y el par incluyen un terminal o un honor, con al menos una escalera.',
    'Chiitoitsu':
        'Siete pares distintos, siempre 25 fu. TileSense solo le suma los dora: no se cuentan riichi, tsumo, tanyao ni los palos únicos.',
    'Toitoi': 'Cuatro tríos o kans.',
    'Sanankou':
        'Tres tríos ocultos. Uno completado por ron cuenta como abierto.',
    'Sanshoku Doukou': 'Tríos del mismo número en los tres palos.',
    'Sankantsu': 'Tres kans, abiertos o cerrados.',
    'Honroutou':
        'Solo terminales y honores, como cuatro tríos y un par, así que Toitoi también puntúa.',
    'Shousangen':
        'Dos tríos de dragón y un par de dragón. Cada trío de dragón también puntúa.',
    'Junchan':
        'Todas las combinaciones y el par incluyen un terminal, sin honores. Sustituye a Chanta.',
    'Honitsu': 'Un palo más honores.',
    'Ryanpeikou': 'Dos pares de escaleras idénticas. Sustituye a Iipeiko.',
    'Chinitsu': 'Solo un palo. Sustituye a Honitsu.',
    'Kokushi Musou':
        'Una de cada terminal y honor, más una segunda de alguna de ellas.',
    'Suuankou': 'Cuatro tríos ocultos. Una espera única no se duplica.',
    'Daisangen': 'Tríos de los tres dragones.',
    'Shousuushii': 'Tres tríos de viento y un par de viento.',
    'Daisuushii': 'Tríos de los cuatro vientos.',
    'Tsuuiisou': 'Solo fichas de honor, siete pares incluidos.',
    'Chinroutou': 'Solo 1 y 9.',
    'Ryuuiisou':
        'Solo los 2, 3, 4, 6 y 8 de Bambú y el dragón verde; el dragón es opcional.',
    'Chuuren Poutou':
        '1112345678999 cerrado más una ficha más de ese palo. La espera de nueve lados no se duplica.',
    'Dora': 'Cada ficha que sigue en secuencia a un indicador de dora.',
    'Ura Dora':
        'Lo mismo, para los indicadores bajo los dora; se cuentan solo en una victoria con riichi.',
    'Aka Dora': 'Cada cinco rojo.',
    'Kita':
        'Cada Norte apartado. Los indicadores que señalan al Norte suman más.',
    'fuBase': 'Toda mano empieza aquí, excepto Pinfu y siete pares.',
    'fuClosedRon': 'Ganar con un descarte con la mano cerrada.',
    'fuTsumo': 'Ganar con tu propio robo; no se suma al Pinfu.',
    'fuPinfu': '30 fu en ron, 20 fu en tsumo.',
    'fuChiitoitsu': 'Fijo, y no se redondea.',
    'fuOpenSimpleTriplet': 'Un trío llamado de 2–8.',
    'fuClosedSimpleTriplet':
        'Un trío oculto de 2–8. Un trío completado por ron cuenta como abierto.',
    'fuOpenHonorTriplet': 'Un trío llamado de 1, 9 u honores.',
    'fuClosedHonorTriplet': 'Un trío oculto de 1, 9 u honores.',
    'fuKan': 'Cuatro veces el trío correspondiente: 8, 16 o 32 fu.',
    'fuValuePair':
        'Un par de dragón, del viento de la ronda o del viento del asiento; 4 si el viento es ambos.',
    'fuWait':
        'No se suma cuando la ficha ganadora también podría completar una espera por dos lados.',
    'fuRounding':
        'Redondea hacia arriba a los 10 siguientes. Un ron abierto con solo los fu base puntúa 30.',
    'Mangan':
        '5 han, o menos han con fu suficientes para llegar a 2.000 puntos básicos. Sin redondeo hacia arriba a mangan.',
    'Haneman': '6–7 han.',
    'Baiman': '8–10 han.',
    'Sanbaiman': '11–12 han.',
    'Kazoe Yakuman': '13 han o más de yaku ordinarios y dora.',
    'Yakuman': 'Por yakuman; varios se acumulan.',
  };

  static const _hongKong = {
    'Self-Pick': 'Ganar con tu propio robo.',
    'Win by Kong Replacement':
        'Robo propio con la ficha de reemplazo de un kong. Sustituye al Robo propio.',
    'Double Kong Replacement':
        'La primera ficha de reemplazo forma otro kong, y su reemplazo gana. Sustituye a los demás premios de robo propio.',
    'Concealed Hand':
        'Sin llamadas expuestas; los kongs ocultos mantienen la mano oculta. También puntúa con una victoria por descarte.',
    'Robbing the Kong': 'Ganar con la ficha añadida a un pung expuesto.',
    'Moon Under the Sea':
        'Ganar con la última ficha del muro o con el último descarte.',
    'All Sequences': 'Cuatro chows.',
    'All Triplets': 'Cuatro pungs o kongs.',
    'All Concealed Triplets':
        'Cuatro pungs ocultos, por robo propio o con un descarte que completa el par. Sustituye a Todos tríos.',
    'All Quadruplets': 'Cuatro kongs. Sustituye a los premios de tríos.',
    'hkDragonPung': 'Un pung o kong de cualquier dragón.',
    'Small Three Dragons':
        'Dos pungs de dragón y un par de dragón. Sustituye a los premios de pung de dragón.',
    'Big Three Dragons':
        'Pungs de los tres dragones. Sustituye a los premios de pung de dragón.',
    'Seat Wind': 'Un pung o kong del viento de tu asiento.',
    'Round Wind':
        'Un pung o kong del viento de la ronda. Un viento que es ambos vale 2.',
    'Small Four Winds':
        'Tres pungs de viento y un par de viento. Sustituye a los premios de viento del asiento y de la ronda.',
    'Big Four Winds':
        'Pungs de los cuatro vientos. Sustituye a los premios de viento del asiento y de la ronda.',
    'Mixed Flush': 'Un palo más honores.',
    'Full Flush': 'Solo un palo. Sustituye a Un palo con honores.',
    'Mixed Terminals':
        'Solo terminales y honores; incluye Todos tríos. Con tríos ocultos o cuatro kongs, solo se suma la mejora (5 o 10).',
    'All Terminals': 'Solo 1 y 9. Incluye Todos tríos.',
    'All Honours': 'Solo vientos y dragones. Incluye Todos tríos.',
    'Seven Pairs':
        'Siete pares distintos, una regla de variante que está activada. Se combina con los palos únicos y Todos honores.',
    'Nine Gates':
        '1112345678999 oculto en un palo más cualquier ficha de ese palo.',
    'Thirteen Orphans':
        'Una de cada terminal y honor más una ficha que coincida.',
    'Blessing of Heaven': 'El dealer gana con la mano inicial.',
    'Blessing of Earth':
        'Ganar con el primer descarte del dealer, antes de cualquier llamada.',
    'Blessing of Man':
        'El primer robo propio de un no dealer, antes de cualquier llamada.',
    'No Flowers or Seasons': 'Sin fichas de bonificación expuestas.',
    'hkSeatFlower':
        'Una ficha de bonificación numerada según tu asiento: Este 1, Sur 2, Oeste 3, Norte 4.',
    'All Flowers': 'Las cuatro flores. Se suma a la flor del asiento.',
    'All Seasons': 'Las cuatro estaciones. Se suma a la estación del asiento.',
    'Seven Flowers':
        'Una victoria inmediata opcional al mostrar una séptima ficha de bonificación. No se puntúa nada más.',
    'Eight Flowers':
        'Una victoria inmediata opcional al mostrar las ocho fichas de bonificación. No se puntúa nada más.',
    'Chicken Hand':
        'Una mano completa sin características de puntuación. Solo gana con un mínimo de 0 faan.',
  };

  static const _taiwanese = {
    'Self-Drawn':
        'Ganar con tu propio robo. Se suma a Mano totalmente oculta.',
    'Concealed Hand': 'Una mano cerrada ganada con un descarte.',
    'Fully Concealed Hand':
        'Una mano cerrada ganada por robo propio, en lugar de Mano oculta.',
    'Value Honor':
        'Cada pung o kong de dragón, y un pung o kong del viento de tu asiento.',
    'Flower Tile': 'Cada flor o estación mostrada, sea cual sea su número.',
    'No Flower Tiles': 'Sin flores ni estaciones.',
    'No Honors': 'Sin vientos ni dragones.',
    'No Flower or Honor Tiles':
        'Ninguno de los dos. Sustituye a los dos premios anteriores.',
    'Melded Kong': 'Cada kong abierto o añadido.',
    'Concealed Kong': 'Cada kong oculto.',
    'Two Concealed Pungs':
        'Dos pungs o kongs ocultos. Un pung completado por un descarte no es oculto.',
    'Three Concealed Pungs': 'Tres. Sustituye a Dos pungs ocultos.',
    'Four Concealed Pungs': 'Cuatro. Sustituye a los niveles menores.',
    'Five Concealed Pungs': 'Cinco. Sustituye a los niveles menores.',
    'Single Wait': 'La ficha ganadora completa el par.',
    'Closed Wait':
        'La ficha ganadora es el medio de un chow, como el 5 en 4-5-6.',
    'Robbing the Kong': 'Ganar con la ficha añadida a un pung expuesto.',
    'Last Tile Draw': 'Robo propio con la última ficha del muro.',
    'Win Within 5 Discards': 'Menos de cinco descartes en la mesa.',
    'Win Within 5 to 10 Discards':
        'De cinco a nueve descartes en la mesa. Sustituido por el anterior.',
    'Pure Straight': '1-2-3, 4-5-6 y 7-8-9 en un palo.',
    'All Pungs': 'Cinco pungs o kongs.',
    'All Chows':
        'Cinco chows, sin flores, y un par que no sea un honor.',
    'All Chows with Flowers or Honors':
        'Cinco chows con flores o un par de honor. Sustituye a Todos chows.',
    'Melded Hand': 'Las cinco combinaciones llamadas, ganada con un descarte.',
    'Little Three Dragons': 'Dos pungs de dragón y un par de dragón.',
    'Big Three Dragons':
        'Pungs de los tres dragones. Sustituye a Tres dragones menores y a los Honores de valor de dragón.',
    'Little Three Winds': 'Dos pungs de viento y un par de viento.',
    'Big Three Winds':
        'Tres pungs de viento. Sustituye a Tres vientos menores.',
    'Little Four Winds':
        'Tres pungs de viento y un par de viento. Sustituye a Tres grandes vientos.',
    'Big Four Winds':
        'Pungs de los cuatro vientos. Sustituye a los niveles menores de viento.',
    'Half Flush': 'Un palo más honores.',
    'Full Flush': 'Solo un palo. Sustituye a Medio palo.',
    'Seven Pairs and a Pung':
        'Siete pares distintos más un pung: la forma alternativa de 17 fichas.',
    'Blessings of Heaven':
        'El dealer gana con las 17 fichas iniciales.',
    'Blessings of Earth':
        'Un no dealer gana con el primer descarte del dealer.',
    'All Flowers':
        'Las ocho fichas de bonificación: una victoria inmediata sin puntuar nada más.',
  };

  static const _mcr = {
    'Big Four Winds': 'Pungs o kongs de los cuatro vientos.',
    'Big Three Dragons': 'Pungs o kongs de los tres dragones.',
    'All Green':
        'Solo los 2, 3, 4, 6 y 8 de bambú y los dragones verdes.',
    'Nine Gates':
        '1112345678999 oculto en un palo, ganado con cualquier ficha de ese palo.',
    'Four Kongs': 'Cuatro kongs, abiertos u ocultos.',
    'Seven Shifted Pairs':
        'Siete pares de números consecutivos en un palo, como del 2 al 8.',
    'Thirteen Orphans':
        'Una de cada terminal y honor, más una segunda de alguna de ellas.',
    'All Terminals': 'Solo 1 y 9.',
    'Little Four Winds': 'Tres pungs o kongs de viento y un par de viento.',
    'Little Three Dragons':
        'Dos pungs o kongs de dragón y un par de dragón.',
    'All Honors': 'Solo vientos y dragones.',
    'Four Concealed Pungs': 'Cuatro pungs o kongs ocultos.',
    'Pure Terminal Chows':
        'Dos chows 1-2-3 y dos 7-8-9 en un palo, con un par de 5 en ese palo.',
    'Quadruple Chow': 'Cuatro chows idénticos en un palo.',
    'Four Pure Shifted Pungs':
        'Pungs o kongs de cuatro números consecutivos en un palo.',
    'Four Shifted Chows':
        'Cuatro chows en un palo, cada uno un paso o dos pasos por encima del anterior.',
    'Three Kongs': 'Tres kongs.',
    'All Terminals and Honors':
        'Solo 1, 9 y honores, como pungs y un par o como siete pares.',
    'Seven Pairs':
        'Siete pares; cuatro fichas idénticas pueden contar como dos.',
    'Greater Honors and Knitted Tiles':
        'Los siete honores más siete fichas de un juego entrelazado 1-4-7, 2-5-8, 3-6-9, un palo cada una, sin pares.',
    'All Even Pungs':
        'Pungs o kongs de 2, 4, 6 u 8, y un par de los mismos.',
    'Full Flush': 'Solo un palo.',
    'Pure Triple Chow': 'Tres chows idénticos en un palo.',
    'Pure Shifted Pungs':
        'Pungs o kongs de tres números consecutivos en un palo.',
    'Upper Tiles': 'Solo 7, 8 y 9.',
    'Middle Tiles': 'Solo 4, 5 y 6.',
    'Lower Tiles': 'Solo 1, 2 y 3.',
    'Pure Straight': '1-2-3, 4-5-6 y 7-8-9 en un palo.',
    'Three-Suited Terminal Chows':
        '1-2-3 y 7-8-9 en cada uno de dos palos, y un par de 5 en el tercero.',
    'Pure Shifted Chows':
        'Tres chows en un palo, cada uno un paso o dos pasos por encima del anterior.',
    'All Fives': 'Todas las combinaciones y el par incluyen un 5.',
    'Triple Pung': 'Pungs o kongs del mismo número en los tres palos.',
    'Three Concealed Pungs': 'Tres pungs o kongs ocultos.',
    'Lesser Honors and Knitted Tiles':
        '14 fichas sueltas distintas de los honores y un juego entrelazado 1-4-7, 2-5-8, 3-6-9.',
    'Knitted Straight':
        '1-4-7, 2-5-8 y 3-6-9, cada uno en un palo distinto, más una combinación y un par.',
    'Upper Four': 'Solo 6, 7, 8 y 9.',
    'Lower Four': 'Solo 1, 2, 3 y 4.',
    'Big Three Winds': 'Pungs o kongs de tres vientos.',
    'Mixed Straight': '1-2-3, 4-5-6 y 7-8-9, uno en cada palo.',
    'Reversible Tiles':
        'Solo fichas que se ven igual al revés: 1, 2, 3, 4, 5, 8, 9 de círculos, 2, 4, 5, 6, 8, 9 de bambú y dragones blancos.',
    'Mixed Triple Chow': 'El mismo chow en los tres palos.',
    'Mixed Shifted Pungs':
        'Pungs o kongs de tres números consecutivos, uno en cada palo.',
    'Chicken Hand':
        'Una mano que no vale ningún otro fan, aparte de las flores.',
    'Last Tile Draw': 'Robo propio con la última ficha del muro.',
    'Last Tile Claim': 'Ganar con el último descarte.',
    'Out with Replacement Tile':
        'Robo propio con la ficha de reemplazo de un kong.',
    'Robbing the Kong':
        'Ganar con la ficha que otro jugador añade a un pung abierto.',
    'Two Concealed Kongs': 'Dos kongs ocultos.',
    'All Pungs': 'Cuatro pungs o kongs y un par.',
    'Half Flush': 'Un palo más honores.',
    'Mixed Shifted Chows':
        'Tres chows, uno en cada palo, cada uno un paso por encima del anterior.',
    'All Types':
        'Aparecen caracteres, bambú, círculos, vientos y dragones.',
    'Melded Hand':
        'Todas las combinaciones abiertas, ganada con un descarte que completa el par.',
    'Two Dragon Pungs': 'Dos pungs o kongs de dragón.',
    'Outside Hand':
        'Todas las combinaciones y el par incluyen un terminal o un honor.',
    'Fully Concealed': 'Sin combinaciones abiertas, ganada por robo propio.',
    'Two Melded Kongs': 'Dos kongs abiertos.',
    'Last Tile':
        'Ganar con la última copia de una ficha, estando las otras tres ya visibles.',
    'Dragon Pung': 'Un pung o kong de dragón.',
    'Prevalent Wind': 'Un pung o kong del viento de la ronda.',
    'Seat Wind': 'Un pung o kong del viento de tu asiento.',
    'Concealed Hand': 'Sin combinaciones abiertas, ganada con un descarte.',
    'All Chows': 'Cuatro chows y un par de palo.',
    'Tile Hog':
        'Las cuatro copias de una ficha usadas sin hacer un kong.',
    'Double Pung': 'Pungs o kongs del mismo número en dos palos.',
    'Two Concealed Pungs': 'Dos pungs o kongs ocultos.',
    'Concealed Kong': 'Un kong oculto.',
    'All Simples': 'Sin terminales ni honores.',
    'Pure Double Chow': 'Dos chows idénticos en un palo.',
    'Mixed Double Chow': 'El mismo chow en dos palos.',
    'Short Straight':
        'Dos chows que forman seis números consecutivos en un palo.',
    'Two Terminal Chows': '1-2-3 y 7-8-9 en un palo.',
    'Pung of Terminals or Honors':
        'Un pung o kong de 1, 9, o de un viento que no sea ni el del asiento ni el de la ronda.',
    'Melded Kong': 'Un kong abierto.',
    'One Voided Suit': 'Falta uno de los tres palos.',
    'No Honors': 'Sin vientos ni dragones.',
    'Edge Wait':
        'Ganar con el 3 de 1-2 o el 7 de 8-9, la única espera.',
    'Closed Wait':
        'Ganar con la ficha central de un chow, la única espera.',
    'Single Wait': 'Ganar con el par, la única espera.',
    'Self-Drawn': 'Ganar con tu propio robo.',
    'Flower Tiles':
        'Cada flor, sumada tras el mínimo de 8 puntos.',
    mcrMixedKongs: 'Un kong abierto y uno oculto.',
  };

  static const _sichuan = {
    'Root':
        'Cada grupo de cuatro fichas idénticas en la mano, sea kong o no, siete pares incluidos.',
    'All Pungs': 'Cuatro pungs o kongs y un par.',
    'Full Flush': 'Solo un palo.',
    'Seven Pairs':
        'Siete pares; cuatro fichas idénticas pueden ser dos de ellos.',
    'Golden Single Wait':
        'Cuatro combinaciones expuestas, y la victoria completa el par. Incluye Todos pungs.',
    'Win after Kong': 'Robo propio con la ficha de reemplazo de un kong.',
    'Robbing the Kong': 'Ganar con la ficha añadida a un pung expuesto.',
    'Shoot after Kong':
        'Ganar con el descarte que hace un jugador justo después de su kong.',
    'Under the Sea':
        'Ganar con la última ficha del muro, o con el descarte posterior.',
  };

  static const _fuzhou = {
    'Base Points': 'Toda mano empieza en 5.',
    'Flower Points':
        'Cada flor, estación, viento o dragón apartado.',
    'Full Bloom':
        'Un juego completo: cuatro flores, cuatro estaciones, o cuatro de un viento o dragón. Se acumula con los Puntos de flores.',
    'Gold Points': 'Cada ficha de Oro en la mano ganadora.',
    'Dealer Continuation':
        'Las victorias consecutivas del dealer, un punto cada una.',
    'Open Kong': 'Un kong hecho con una ficha reclamada.',
    'Concealed Kong': 'Un kong hecho con cuatro fichas que robaste.',
    'All Sequences':
        'Cinco escaleras y un par; los Oros pueden sustituir fichas.',
    'One Flower': 'Exactamente una flor apartada.',
    'Golden Pair': 'El par son dos fichas de Oro.',
    'Three Gold Knockdown': 'Tres fichas de Oro en la mano ganadora.',
    'Golden Dragon': 'Tres fichas de Oro como una combinación propia.',
    'Robbing the Gold':
        'Listo cuando se voltea el Oro: ganas con él antes de que nadie robe.',
    'Blessing of Earth':
        'Un no dealer gana con el primer descarte del dealer.',
    'Blessing of Heaven': 'El dealer hace robo propio en el primer turno.',
  };
}
