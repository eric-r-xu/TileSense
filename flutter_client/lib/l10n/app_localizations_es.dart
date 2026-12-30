// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'TileSense';

  @override
  String get languageTooltip => 'Idioma';

  @override
  String get rulesetRiichi => 'Riichi';

  @override
  String get rulesetHongKong => 'Hong Kong';

  @override
  String get rulesetTaiwanese => 'Taiwanés';

  @override
  String get windEast => 'Este';

  @override
  String get windSouth => 'Sur';

  @override
  String get windWest => 'Oeste';

  @override
  String get windNorth => 'Norte';

  @override
  String get callChiRiichi => 'Chi';

  @override
  String get callChiHongKong => 'Chow';

  @override
  String get callChiTaiwanese => 'Chow';

  @override
  String get callPonRiichi => 'Pon';

  @override
  String get callPonHongKong => 'Pung';

  @override
  String get callPonTaiwanese => 'Pung';

  @override
  String get callKanRiichi => 'Kan';

  @override
  String get callKanHongKong => 'Kong';

  @override
  String get callKanTaiwanese => 'Kong';

  @override
  String get callRonRiichi => 'Ron';

  @override
  String get callRonHongKong => 'Ganar';

  @override
  String get callRonTaiwanese => 'Hu';

  @override
  String get callTsumoRiichi => 'Tsumo';

  @override
  String get callTsumoHongKong => 'Robo propio';

  @override
  String get callTsumoTaiwanese => 'Robo propio';

  @override
  String get hanchanCaveatRiichi =>
      'Eso es con la mano de dealer pasando en cada mano. Con las reglas estándar de riichi, un dealer que gana, o que está en tenpai en un empate por agotamiento, conserva su turno y la mano se repite, así que cualquiera de las dos duraciones puede alargarse.';

  @override
  String get hanchanCaveatChinese =>
      'Eso es con la mano de dealer pasando en cada mano. Un dealer que gana, o cualquier empate por agotamiento, conserva su turno y la mano se repite, así que cualquiera de las dos duraciones puede alargarse.';

  @override
  String get zoomOut => 'Alejar  (Ctrl/Cmd -)';

  @override
  String get zoomIn => 'Acercar  (Ctrl/Cmd +)';

  @override
  String get zoomReset => 'Restablecer zoom  (Ctrl/Cmd 0)';

  @override
  String get installTitle => 'Instalar TileSense';

  @override
  String get installBody =>
      'Este navegador no puede pasar a pantalla completa desde una página web. Instala TileSense como aplicación web y se abrirá a pantalla completa, sin barras del navegador:\n\n• iPhone / iPad: toca Compartir y luego \"Añadir a pantalla de inicio\"\n• Chrome / Edge: usa el icono de instalación de la barra de direcciones, o menú > \"Instalar aplicación\"';

  @override
  String get gotIt => 'Entendido';

  @override
  String get fullscreenExit => 'Salir de pantalla completa';

  @override
  String get fullscreenTooltip =>
      'Pantalla completa. Para la mejor experiencia, instala TileSense como aplicación web (menú del navegador > Instalar / Añadir a pantalla de inicio).';

  @override
  String get fullscreen => 'Pantalla completa';

  @override
  String get updateAvailableTitle => 'Actualización disponible';

  @override
  String get updateAvailableBody =>
      'Hay una versión más reciente de TileSense. Actualiza ahora para obtenerla.';

  @override
  String get updateNow => 'Actualizar ahora';

  @override
  String get upToDateTitle => 'Estás al día';

  @override
  String get upToDateBody =>
      'Esta es la última versión. Recarga de todos modos para volver a descargar todos los archivos.';

  @override
  String get refreshAnyway => 'Recargar de todos modos';

  @override
  String get refreshTitle => 'Recargar TileSense';

  @override
  String get refreshUnknownBody =>
      'No se pudo saber si existe una versión más reciente. Recarga para descargar los últimos archivos.';

  @override
  String get refresh => 'Recargar';

  @override
  String get notNow => 'Ahora no';

  @override
  String get updateTooltip =>
      'Buscar una versión más reciente y recargar la aplicación';

  @override
  String get working => 'Trabajando…';

  @override
  String get update => 'Actualizar';

  @override
  String get rotatePrompt =>
      'Gira tu dispositivo a horizontal para jugar a TileSense';

  @override
  String get widenPrompt =>
      'Ensancha la ventana del navegador para jugar a TileSense';

  @override
  String minimumFaanSentence(int n) {
    return ', mínimo de $n faan';
  }

  @override
  String minimumTaiSentence(int n) {
    return ', mínimo de $n tai';
  }

  @override
  String minimumFaanTag(int n) {
    return 'mín. $n faan';
  }

  @override
  String minimumTaiTag(int n) {
    return 'mín. $n tai';
  }

  @override
  String minimumFanTag(int n) {
    return 'mín. $n fan';
  }

  @override
  String get newGameConfirmTitle => '¿Empezar una partida nueva?';

  @override
  String get newGameConfirmBody => 'Se perderá la partida en curso.';

  @override
  String get keepPlaying => 'Seguir jugando';

  @override
  String lengthChangeConfirmTitle(String length) {
    return '¿Cambiar a $length?';
  }

  @override
  String get lengthChangeConfirm => 'Cambiar';

  @override
  String get newGame => 'Partida nueva';

  @override
  String get loadingTable => 'Preparando tu mesa…';

  @override
  String get loadingBuilder => 'Cargando el constructor de manos…';

  @override
  String get loadingMultiplayer => 'Cargando el multijugador…';

  @override
  String get start => 'Iniciar';

  @override
  String get menu => 'Menú';

  @override
  String get menuTooltip =>
      'Menú principal: pausa esta partida; Iniciar la reanuda. Cambia el estilo allí (una partida nueva) o abre el Constructor de mano y contexto';

  @override
  String playingRulesTooltip(String rules, String minimum) {
    return 'Jugando con reglas de $rules$minimum.\nPara jugar otro estilo, vuelve al menú principal.';
  }

  @override
  String rulesPdf(String rules) {
    return 'Reglas de $rules (PDF)';
  }

  @override
  String hanchanOnTooltip(String caveat) {
    return 'Hanchan: rondas del Este y del Sur (半庄), 8+ manos.\n$caveat\nToca para solo Este (东风战), 4+ manos.';
  }

  @override
  String eastOnlyTooltipChinese(String caveat) {
    return 'Solo Este: la ronda del Este, 4+ manos.\n$caveat\nToca para hanchan (半庄): Este y Sur (半庄), 8+ manos.';
  }

  @override
  String eastOnlyTooltipRiichi(String caveat) {
    return 'Solo Este (东风战/tonpuusen): la ronda del Este, 4+ manos.\n$caveat\nToca para hanchan (半庄): Este y Sur (半庄), 8+ manos.';
  }

  @override
  String get hanchan => 'Hanchan';

  @override
  String get eastOnly => 'Solo Este';

  @override
  String get botSpeedCaption => 'VELOCIDAD DE BOTS';

  @override
  String get botSpeedFastTooltip =>
      'Los bots y los robos van al doble de velocidad.\nToca para velocidad normal.';

  @override
  String get botSpeedNormalTooltip =>
      'Los bots y los robos van a velocidad normal.\nToca para el doble de velocidad.';

  @override
  String get algorithmCaption => 'ALGORITMO';

  @override
  String get mortalBot => 'Modelo';

  @override
  String algorithmTooltip(String style, String focus, String strategy) {
    return 'Guía de TileSense, jugando $style · $focus · $strategy.\nSe ajusta solo durante la partida: Agresivo · Velocidad · Puntos al principio para tomar ventaja; Equilibrado · Velocidad · Posición en las dos últimas manos para proteger o subir en la clasificación.';
  }

  @override
  String get autoPlayCaption => 'AUTOJUEGO';

  @override
  String get autoPlayOnTooltip =>
      'El Autojuego está activado: TileSensor juega tu asiento según la guía: puntos al principio, posición en las dos últimas manos.\nToca para recuperar tu asiento.';

  @override
  String get autoPlayOffTooltip =>
      'El Autojuego está desactivado: juegas tú tu asiento.\nToca para que TileSensor lo juegue según la guía.';

  @override
  String get on => 'Sí';

  @override
  String get off => 'No';

  @override
  String get alsoOnAppStore => 'También disponible en la App Store';

  @override
  String get faceOpponentTiles => 'Orientar las fichas de los rivales hacia mí';

  @override
  String get soundCaption => 'SONIDO';

  @override
  String get soundOnTooltip => 'Sonido activado: toca para silenciar';

  @override
  String get soundOffTooltip => 'Sonido desactivado: toca para activarlo';

  @override
  String get resumeCaption => 'REANUDAR';

  @override
  String get pauseCaption => 'PAUSA';

  @override
  String get resume => 'Reanudar';

  @override
  String get pause => 'Pausa';

  @override
  String get newCaption => 'NUEVA';

  @override
  String get pausedOverlay => 'EN PAUSA\ntoca, o pulsa Esc, para reanudar';

  @override
  String get rulesetSubtitleRiichi => 'yaku, dora, riichi';

  @override
  String get rulesetSubtitleHongKong => 'mínimo de 0–3 faan';

  @override
  String get rulesetSubtitleTaiwanese => '16 fichas, mínimo de 1–5 tai';

  @override
  String welcomeTagline(String rules) {
    return 'Afina tus decisiones de mahjong $rules\ncon una guía que solo ve lo que tú ves.';
  }

  @override
  String get singlePlayer => 'Un jugador';

  @override
  String get singlePlayerSubtitle => 'Incluye la guía de TileSense';

  @override
  String get playOnline => 'Jugar en línea';

  @override
  String get builder => 'Constructor de manos';

  @override
  String get builderSubtitle => 'Que la guía de TileSense la puntúe';

  @override
  String rejoinOnline(String code) {
    return 'Volver a tu partida en línea · Sala $code';
  }

  @override
  String get viewOnGitHub => 'Ver en GitHub';

  @override
  String get mobilePrivacyPolicy => 'Política de privacidad móvil';

  @override
  String get rateApp => 'Valorar TileSense';

  @override
  String get sendFeedback => 'Enviar comentarios';

  @override
  String get builtWithFlutter => 'Hecho con Flutter';

  @override
  String get seatYou => 'Tú';

  @override
  String get seatRight => 'Derecha';

  @override
  String get seatAcross => 'Enfrente';

  @override
  String get seatLeft => 'Izquierda';

  @override
  String get youStartAs => 'Empiezas como';

  @override
  String get style => 'Estilo';

  @override
  String get gameLength => 'Duración de la partida';

  @override
  String get lengthHanchan => '半庄 Hanchan';

  @override
  String get lengthEastOnly => '东风战 Solo Este';

  @override
  String get minFaan => 'Faan mín.';

  @override
  String get minFaanTooltip =>
      'El mínimo de faan que necesita una mano para ganar.\n0 permite ganar con cualquier mano completa, incluso una mano pollo.';

  @override
  String get minTai => 'Tai mín.';

  @override
  String get minTaiTooltip =>
      'El mínimo de tai que necesita una mano para ganar.\n5 es la regla de la hoja del club de San Diego; 1 y 3 son mínimos caseros habituales.';

  @override
  String get chooseCharacters => 'ELIGE TUS PERSONAJES';

  @override
  String get dealerNoteYou => 'El Este reparte primero: eres tú.';

  @override
  String dealerNoteOther(String seat) {
    return 'El Este reparte primero: es $seat.';
  }

  @override
  String get randomizeCharacters => 'Personajes y asientos al azar';

  @override
  String get sound => 'Sonido';

  @override
  String get back => 'Atrás';

  @override
  String get backToMainMenu => 'Volver al menú principal';

  @override
  String get done => 'Listo';

  @override
  String get mainMenu => 'Menú principal';

  @override
  String get rules => 'Reglas';

  @override
  String get soundOn => 'Sonido activado';

  @override
  String get soundOff => 'Sonido desactivado';

  @override
  String get bots2x => 'Bots 2x';

  @override
  String get bots1x => 'Bots 1x';

  @override
  String get autoPlayOn => 'Autojuego activado';

  @override
  String get autoPlayOff => 'Autojuego desactivado';

  @override
  String get algorithm => 'Algoritmo';

  @override
  String get pausedCaps => 'EN PAUSA';

  @override
  String get menuCaps => 'MENÚ';

  @override
  String get loadFailed => 'No se pudo terminar de cargar. Inténtalo de nuevo.';

  @override
  String get retry => 'Reintentar';

  @override
  String get clientIdTitle => 'Tu ID de cliente';

  @override
  String get clientIdShort => 'ID';

  @override
  String get clientIdHelp => 'Inclúyelo si informas de un problema.';

  @override
  String get close => 'Cerrar';

  @override
  String get copied => 'Copiado';

  @override
  String get copy => 'Copiar';

  @override
  String faanCount(int n) {
    return '$n faan';
  }

  @override
  String taiCount(int n) {
    return '$n tai';
  }

  @override
  String badgeTooltip(String rules, String minimum) {
    return 'Jugando con reglas de $rules$minimum.';
  }

  @override
  String badgeMinimum(String min) {
    return ', mínimo de $min';
  }

  @override
  String get yakuRiichi => 'Riichi';

  @override
  String get yakuDoubleRiichi => 'Doble riichi';

  @override
  String get yakuIppatsu => 'Ippatsu';

  @override
  String get yakuMenzenTsumo => 'Menzen Tsumo';

  @override
  String get yakuHaiteiRaoyue => 'Haitei Raoyue';

  @override
  String get yakuHouteiRaoyui => 'Houtei Raoyui';

  @override
  String get yakuRinshanKaihou => 'Rinshan Kaihou';

  @override
  String get yakuChankan => 'Chankan';

  @override
  String get yakuTanyao => 'Tanyao';

  @override
  String get yakuRoundWind => 'Viento de la ronda';

  @override
  String get yakuSeatWind => 'Viento del asiento';

  @override
  String get yakuShousangen => 'Shousangen';

  @override
  String get yakuPinfu => 'Pinfu';

  @override
  String get yakuIipeiko => 'Iipeiko';

  @override
  String get yakuRyanpeikou => 'Ryanpeikou';

  @override
  String get yakuChiitoitsu => 'Chiitoitsu';

  @override
  String get yakuToitoi => 'Toitoi';

  @override
  String get yakuSanankou => 'Sanankou';

  @override
  String get yakuSankantsu => 'Sankantsu';

  @override
  String get yakuSanshokuDoujun => 'Sanshoku Doujun';

  @override
  String get yakuSanshokuDoukou => 'Sanshoku Doukou';

  @override
  String get yakuIttsu => 'Ittsu';

  @override
  String get yakuHonroutou => 'Honroutou';

  @override
  String get yakuHonitsu => 'Honitsu';

  @override
  String get yakuChinitsu => 'Chinitsu';

  @override
  String get yakuChanta => 'Chanta';

  @override
  String get yakuJunchan => 'Junchan';

  @override
  String get yakuDora => 'Dora';

  @override
  String get yakuUraDora => 'Ura Dora';

  @override
  String get yakuAkaDora => 'Aka Dora';

  @override
  String get yakuKokushiMusou => 'Kokushi Musou';

  @override
  String get yakuSuuankou => 'Suuankou';

  @override
  String get yakuDaisangen => 'Daisangen';

  @override
  String get yakuDaisuushii => 'Daisuushii';

  @override
  String get yakuShousuushii => 'Shousuushii';

  @override
  String get yakuTsuuiisou => 'Tsuuiisou';

  @override
  String get yakuChinroutou => 'Chinroutou';

  @override
  String get yakuRyuuiisou => 'Ryuuiisou';

  @override
  String get yakuChuurenPoutou => 'Chuuren Poutou';

  @override
  String get faanAllFlowers => 'Todas las flores';

  @override
  String get faanAllSeasons => 'Todas las estaciones';

  @override
  String get faanAllHonours => 'Todos honores';

  @override
  String get faanAllSequences => 'Todas escaleras';

  @override
  String get faanAllTerminals => 'Todos terminales';

  @override
  String get faanAllTriplets => 'Todos tríos';

  @override
  String get faanAllQuadruplets => 'Todos cuartetos';

  @override
  String get faanAllQuadrupletsUpgrade => 'Todos cuartetos (mejora)';

  @override
  String get faanAllConcealedTriplets => 'Todos tríos ocultos';

  @override
  String get faanAllConcealedTripletsUpgrade => 'Todos tríos ocultos (mejora)';

  @override
  String get faanBigFourWinds => 'Cuatro grandes vientos';

  @override
  String get faanBigThreeDragons => 'Tres grandes dragones';

  @override
  String get faanBlessingOfEarth => 'Bendición de la Tierra';

  @override
  String get faanBlessingOfHeaven => 'Bendición del Cielo';

  @override
  String get faanBlessingOfMan => 'Bendición del Hombre';

  @override
  String get faanChickenHand => 'Mano pollo';

  @override
  String get faanConcealedHand => 'Mano oculta';

  @override
  String get faanDoubleKongReplacement => 'Doble reemplazo de kong';

  @override
  String get faanFullFlush => 'Escalera completa de un palo';

  @override
  String get faanMixedFlush => 'Un palo con honores';

  @override
  String get faanMixedTerminals => 'Terminales mixtos';

  @override
  String get faanMoonUnderTheSea => 'Luna bajo el mar';

  @override
  String get faanNineGates => 'Nueve puertas';

  @override
  String get faanNoFlowersOrSeasons => 'Sin flores ni estaciones';

  @override
  String get faanRobbingTheKong => 'Robo del kong';

  @override
  String get faanRoundWind => 'Viento de la ronda';

  @override
  String get faanSeatWind => 'Viento del asiento';

  @override
  String get faanSelfPick => 'Robo propio';

  @override
  String get faanSevenPairs => 'Siete pares';

  @override
  String get faanSmallFourWinds => 'Cuatro pequeños vientos';

  @override
  String get faanSmallThreeDragons => 'Tres pequeños dragones';

  @override
  String get faanThirteenOrphans => 'Trece huérfanos';

  @override
  String get faanWinByKongReplacement => 'Victoria por reemplazo de kong';

  @override
  String get faanSevenFlowers => 'Siete flores';

  @override
  String get faanEightFlowers => 'Ocho flores';

  @override
  String get taiAllChowsWithFlowersOrHonors =>
      'Todos chows con flores u honores';

  @override
  String get taiAllChows => 'Todos chows';

  @override
  String get taiAllPungs => 'Todos pungs';

  @override
  String get taiAllFlowers => 'Todas las flores';

  @override
  String get taiBigFourWinds => 'Cuatro grandes vientos';

  @override
  String get taiBigThreeDragons => 'Tres grandes dragones';

  @override
  String get taiBigThreeWinds => 'Tres grandes vientos';

  @override
  String get taiBlessingsOfEarth => 'Bendición de la Tierra';

  @override
  String get taiBlessingsOfHeaven => 'Bendición del Cielo';

  @override
  String get taiClosedWait => 'Espera cerrada';

  @override
  String get taiConcealedHand => 'Mano oculta';

  @override
  String get taiConcealedKong => 'Kong oculto';

  @override
  String get taiFiveConcealedPungs => 'Cinco pungs ocultos';

  @override
  String get taiFourConcealedPungs => 'Cuatro pungs ocultos';

  @override
  String get taiThreeConcealedPungs => 'Tres pungs ocultos';

  @override
  String get taiTwoConcealedPungs => 'Dos pungs ocultos';

  @override
  String get taiFlowerTile => 'Ficha de flor';

  @override
  String get taiFullyConcealedHand => 'Mano totalmente oculta';

  @override
  String get taiFullFlush => 'Un solo palo';

  @override
  String get taiHalfFlush => 'Medio palo';

  @override
  String get taiLastTileDraw => 'Última ficha robada';

  @override
  String get taiLittleFourWinds => 'Cuatro vientos menores';

  @override
  String get taiLittleThreeDragons => 'Tres dragones menores';

  @override
  String get taiLittleThreeWinds => 'Tres vientos menores';

  @override
  String get taiMeldedHand => 'Mano abierta';

  @override
  String get taiMeldedKong => 'Kong abierto';

  @override
  String get taiNoFlowerOrHonorTiles => 'Sin flores ni honores';

  @override
  String get taiNoFlowerTiles => 'Sin flores';

  @override
  String get taiNoHonors => 'Sin honores';

  @override
  String get taiPureStraight => 'Escalera pura';

  @override
  String get taiRobbingTheKong => 'Robo del kong';

  @override
  String get taiSelfDrawn => 'Robo propio';

  @override
  String get taiSevenPairsAndAPung => 'Siete pares y un pung';

  @override
  String get taiSingleWait => 'Espera única';

  @override
  String get taiValueHonor => 'Honor de valor';

  @override
  String get taiWinWithin5Discards => 'Ganar en 5 descartes';

  @override
  String get taiWinWithin5To10Discards => 'Ganar entre 5 y 10 descartes';

  @override
  String get resultKyuushuKyuuhaiNineTerminalsHonors =>
      'Kyuushu Kyuuhai — nueve terminales/honores';

  @override
  String get resultExhaustiveDraw => 'Empate por agotamiento';

  @override
  String scorePaidTo(String player) {
    return 'Pagado a $player';
  }

  @override
  String get scoreHandValue => 'Valor de la mano';

  @override
  String get scoreHonbaPayout => 'Pago de honba';

  @override
  String get scoreRiichiStickPayout => 'Pago de varillas de riichi';

  @override
  String get resultNagashiMangan => 'Nagashi Mangan';

  @override
  String get nagashiSettlement =>
      'Los pagos de mangan sustituyen a los de tenpai. Sin bono de honba; las varillas de riichi pasan a la siguiente mano.';

  @override
  String get resultMultipleWins => 'Victorias múltiples';

  @override
  String get resultRobbingAKong => 'Robo de un kong';

  @override
  String get resultWinOnDiscard => 'Victoria por descarte';

  @override
  String get resultMultipleRon => 'Ron múltiple';

  @override
  String get resultChankan => 'Chankan';

  @override
  String get resultRon => 'Ron';

  @override
  String get resultSelfDraw => 'Robo propio';

  @override
  String get resultTsumo => 'Tsumo';

  @override
  String get limitMangan => 'Mangan';

  @override
  String get limitHaneman => 'Haneman';

  @override
  String get limitBaiman => 'Baiman';

  @override
  String get limitSanbaiman => 'Sanbaiman';

  @override
  String get limitKazoeYakuman => 'Kazoe Yakuman';

  @override
  String get limitYakuman => 'Yakuman';

  @override
  String get limit13FaanCap => 'Tope de 13+ faan';

  @override
  String get tileTon => 'Este';

  @override
  String get tileNan => 'Sur';

  @override
  String get tileShaa => 'Oeste';

  @override
  String get tilePei => 'Norte';

  @override
  String get tileHaku => 'Dragón blanco';

  @override
  String get tileHatsu => 'Dragón verde';

  @override
  String get tileChun => 'Dragón rojo';

  @override
  String get tilePlum => 'Ciruelo';

  @override
  String get tileOrchid => 'Orquídea';

  @override
  String get tileChrysanthemum => 'Crisantemo';

  @override
  String get tileBamboo => 'Flor de bambú';

  @override
  String get tileSpring => 'Primavera';

  @override
  String get tileSummer => 'Verano';

  @override
  String get tileAutumn => 'Otoño';

  @override
  String get tileWinter => 'Invierno';

  @override
  String yakuYakuhai(String tile) {
    return 'Yakuhai ($tile)';
  }

  @override
  String faanHonorPung(String tile) {
    return 'Pung de $tile';
  }

  @override
  String limitMultipleYakuman(int n) {
    return 'Yakuman ×$n';
  }

  @override
  String get bubbleRiichi => 'RIICHI';

  @override
  String get bubbleRinshanRiichi => 'RINSHAN';

  @override
  String get bubbleRinshanChinese => 'RINSHAN';

  @override
  String get doraRowLabel => 'DORA';

  @override
  String get uraRowLabel => 'URA';

  @override
  String get noCalls => 'llamadas';

  @override
  String get autoPlaySeatTooltip =>
      'Autojuego: TileSensor está jugando tu asiento';

  @override
  String get furiten => 'FURITEN';

  @override
  String get noYaku => 'SIN YAKU';

  @override
  String underFaan(int n) {
    return 'MENOS DE $n FAAN';
  }

  @override
  String underTai(int n) {
    return 'MENOS DE $n TAI';
  }

  @override
  String underFan(int n) {
    return 'MENOS DE $n FAN';
  }

  @override
  String get noWin => 'SIN VICTORIA';

  @override
  String get minimumRonOnlyTooltip =>
      'Ron no disponible: ninguna espera alcanza el mínimo con un descarte, pero un robo propio aún puede ganar';

  @override
  String get minimumDeadTooltip =>
      'Ninguna espera alcanza el mínimo, ni siquiera con robo propio, así que esta mano no puede ganar tal como está';

  @override
  String secondsShort(int n) {
    return '$n s';
  }

  @override
  String statusWall(int n) {
    return 'Muro $n';
  }

  @override
  String statusDealerRepeat(int n) {
    return 'Dealer repite $n';
  }

  @override
  String statusHonba(int n) {
    return 'Honba $n';
  }

  @override
  String statusRiichiSticks(int n) {
    return 'Riichi $n';
  }

  @override
  String statusRound(String kanji, String wind, int hand) {
    return '$kanji $wind $hand';
  }

  @override
  String seatLabelYou(String name) {
    return '$name (tú)';
  }

  @override
  String seatLabelBot(String name) {
    return '$name (bot)';
  }

  @override
  String get seatBot => 'Bot';

  @override
  String seatNumber(int n) {
    return 'Asiento $n';
  }

  @override
  String tileMan(int n) {
    return '$n Caracteres';
  }

  @override
  String tileManRun(String tiles) {
    return '$tiles Caracteres';
  }

  @override
  String tilePinRun(String tiles) {
    return '$tiles Círculos';
  }

  @override
  String tileSouRun(String tiles) {
    return '$tiles Bambú';
  }

  @override
  String tilePin(int n) {
    return '$n Círculos';
  }

  @override
  String tileSou(int n) {
    return '$n Bambú';
  }

  @override
  String get undoPass => 'Pasar';

  @override
  String get undoContinueDrawing => 'Seguir robando';

  @override
  String undoRiichi(String tile) {
    return 'Riichi $tile';
  }

  @override
  String undoKan(String kan, String tile) {
    return '$kan $tile';
  }

  @override
  String get hideGuide => 'Ocultar guía';

  @override
  String get showGuide => 'Mostrar guía';

  @override
  String get hideGuideFooter => 'Toca para ocultar mi guía.';

  @override
  String get showGuideFooter => 'Toca para mostrar mi guía.';

  @override
  String get sortCaption => 'ORDEN';

  @override
  String get sortOff => 'No';

  @override
  String get sortOffTooltip =>
      'Orden: No: tu propio orden.\nMantén pulsada una ficha y arrástrala para moverla. Toca para Mano (orden de fichas).';

  @override
  String get sortHand => 'Mano';

  @override
  String get sortHandTooltip =>
      'Orden: Mano: fichas en orden, con la ficha robada aparte a la derecha.\nToca para Mano+robo, o arrastra una ficha para empezar tu propio orden.';

  @override
  String get sortHandDraw => 'Mano+robo';

  @override
  String get sortHandDrawTooltip =>
      'Orden: Mano+robo: la ficha robada se ordena directamente en tu mano.\nToca para fijar este orden (No), o arrastra una ficha para empezar el tuyo.';

  @override
  String get discardCaption => 'DESCARTE';

  @override
  String get discardSingle => 'Simple';

  @override
  String get discardDouble => 'Doble';

  @override
  String get discardSingleTooltip =>
      'Descarte: un toque: tocar una ficha la descarta.\nToca para levantar primero una ficha y volver a tocarla para descartar.';

  @override
  String get discardDoubleTooltip =>
      'Descarte: doble toque: el primer toque levanta una ficha y el segundo la descarta.\nToca para descartar con un solo toque.';

  @override
  String get autoWinCaption => 'AUTOVICTORIA';

  @override
  String get autoWinOnTooltip =>
      'Autovictoria: activada: el ron y el tsumo se declaran por ti en cuanto puedes ganar.\nToca para decidirlo tú.';

  @override
  String get autoWinOffTooltip =>
      'Autovictoria: desactivada: pulsa tú el botón de victoria.\nToca para declarar ron/tsumo automáticamente.';

  @override
  String get autoPassCaption => 'AUTOPASAR';

  @override
  String get autoPassOnTooltip =>
      'Autopasar: activado: se pasan por ti los chi, pon y kan sobre descartes de otros. El ron sigue siendo tuyo.\nToca para decidir tú las llamadas.';

  @override
  String get autoPassOffTooltip =>
      'Autopasar: desactivado: se te pregunta por cada llamada.\nToca para pasar chi, pon y kan automáticamente.';

  @override
  String declareRiichiDiscard(String tile) {
    return 'Declarar riichi y descartar $tile';
  }

  @override
  String justDiscard(String tile) {
    return 'Solo descartar $tile';
  }

  @override
  String get flowerWin => 'VICTORIA DE FLORES';

  @override
  String get continueDrawing => 'SEGUIR ROBANDO';

  @override
  String get passCaps => 'PASAR';

  @override
  String get kyuushuKyuuhai => 'KYUUSHU KYUUHAI';

  @override
  String get riichiAvailable => 'Riichi disponible';

  @override
  String get riichiAvailableRecommended => 'Riichi disponible: recomendado';

  @override
  String get undoTooltip =>
      'Deshaz tu última jugada de esta mano y todo lo posterior.\nVuelve a pulsar para seguir retrocediendo. (Ctrl/Cmd+Z)';

  @override
  String get takeBack => 'Deshacer  ';

  @override
  String get scoreNewGame => 'Partida nueva';

  @override
  String get scoreNext => 'Siguiente ganador';

  @override
  String scoreContinueLocked(int n) {
    return 'Continuar ($n)';
  }

  @override
  String get scoreReady => 'Listo';

  @override
  String get scoreWaiting => 'Esperando a los demás jugadores';

  @override
  String scoreHoldRemaining(int n) {
    return 'Mesa en pausa · quedan hasta $n s';
  }

  @override
  String get resultFourWinds => 'Cuatro vientos · empate abortivo';

  @override
  String scoreDealerRepeat(String wind, int hand, int honba) {
    return 'Ganó el dealer · $wind $hand se repite · $honba honba';
  }

  @override
  String get scoreContinue => 'Continuar';

  @override
  String get autoContinuePaused => 'Continuación automática en pausa';

  @override
  String get autoContinueHeld =>
      'Continuación automática retenida: partida en pausa';

  @override
  String autoContinueIn(int n) {
    return 'Continuación automática en $n s';
  }

  @override
  String get showPanel => 'Mostrar panel';

  @override
  String get seeThroughPanel => 'Panel transparente';

  @override
  String get flowersSeasons => 'Flores / estaciones';

  @override
  String indicatorRowOne(String label) {
    return 'Indicador de $label:';
  }

  @override
  String indicatorRowMany(String label) {
    return 'Indicadores de $label:';
  }

  @override
  String plainRow(String label) {
    return '$label:';
  }

  @override
  String yakuLineTaiOne(String name, int n) {
    return '$name  $n pt';
  }

  @override
  String yakuLineTaiMany(String name, int n) {
    return '$name  $n pts';
  }

  @override
  String yakuLineFaan(String name, int n) {
    return '$name  $n faan';
  }

  @override
  String yakuLineHan(String name, int n) {
    return '$name  $n';
  }

  @override
  String yakuLineYakuman(String name) {
    return '$name  yakuman';
  }

  @override
  String scorePointOne(int n) {
    return '$n punto';
  }

  @override
  String scorePointMany(int n) {
    return '$n puntos';
  }

  @override
  String scoreFaanChips(int faan, int points, String limit) {
    return '$faan faan — $points fichas$limit';
  }

  @override
  String scoreLimitOnly(String limit, int points) {
    return '$limit — $points';
  }

  @override
  String scoreHanFu(int han, int fu, String limit, int points) {
    return '$han han $fu fu$limit — $points';
  }

  @override
  String limitSuffix(String limit) {
    return '  ($limit)';
  }

  @override
  String get wallExhaustedNoPayments => 'Muro agotado: sin pagos';

  @override
  String get allNoten => 'Todos los jugadores en noten';

  @override
  String get tenpaiRevealed => 'Manos en tenpai reveladas';

  @override
  String get waits => 'espera';

  @override
  String get backToMenu => 'Volver al menú';

  @override
  String get cantReachServer =>
      'No se puede conectar con el servidor multijugador — reintentando…';

  @override
  String get noGuideOnline =>
      'El multijugador no tiene la guía de TileSense: juega en solitario para usarla.';

  @override
  String get yourName => 'Tu nombre';

  @override
  String get yourNameHelper =>
      'Por defecto, tu personaje; edítalo para usar el tuyo';

  @override
  String get createARoom => 'Crear una sala';

  @override
  String get createRoomButton => 'Crear sala';

  @override
  String get joinARoom => 'Unirse a una sala';

  @override
  String get roomCode => 'Código de sala';

  @override
  String get join => 'Unirse';

  @override
  String get chooseYourCharacter => 'Elige tu personaje';

  @override
  String get pace => 'Ritmo';

  @override
  String get paceFast => 'Rápido';

  @override
  String get paceStandard => 'Estándar';

  @override
  String get paceRelaxed => 'Relajado';

  @override
  String paceCaption(int turn, int call) {
    return '$turn s por turno · $call s para llamar';
  }

  @override
  String get minimumFaanToWin => 'Faan mínimos para ganar';

  @override
  String get minimumTaiToWin => 'Tai mínimos para ganar';

  @override
  String get roomCodeShare =>
      'Código de sala: compártelo con los demás jugadores';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get roomCodeCopied => 'Código de sala copiado';

  @override
  String roomFaanMin(int n) {
    return 'mín. $n faan';
  }

  @override
  String roomTaiMin(int n) {
    return 'mín. $n tai';
  }

  @override
  String get roomFullGame => 'partida completa';

  @override
  String get roomEastOnly => 'solo Este';

  @override
  String roomClocks(int turn, int call) {
    return 'turno $turn s · llamada $call s';
  }

  @override
  String get startGameBots =>
      'Iniciar partida: los bots ocupan los asientos vacíos';

  @override
  String get waitingForHost => 'Esperando a que el anfitrión inicie…';

  @override
  String get leaveRoomButton => 'Salir de la sala';

  @override
  String get emptySeat => 'Asiento vacío';

  @override
  String get host => 'ANFITRIÓN';

  @override
  String get rejoiningGame => 'Volviendo a tu partida…';

  @override
  String gameStillGoing(String code) {
    return 'Tu partida en la sala $code sigue en marcha.';
  }

  @override
  String get rejoin => 'Volver';

  @override
  String get leaveGameTitle => '¿Salir de esta partida?';

  @override
  String get leaveGameBody =>
      'Un bot juega tu asiento hasta que vuelvas: Volver está en el menú principal mientras la partida sigue.';

  @override
  String get noPauseOnlineHint =>
      'Las partidas en línea no se pueden pausar. Elige Relajado para tener más tiempo por turno.';

  @override
  String get noPauseOnlineTooltip =>
      'Las partidas en línea no se pueden pausar. Si necesitas ausentarte, un bot cubre tu asiento tras un tiempo de espera o una desconexión, y puedes volver desde el menú principal.';

  @override
  String get smallWindowHint =>
      'La ventana es pequeña, así que la barra de herramientas está en el botón Menú junto a tu mano. Agranda la ventana para ver la barra completa.';

  @override
  String get smallWindowHintOnline =>
      'La ventana es pequeña, así que el sonido, el idioma y tu ID están en el botón Menú junto a tu mano. Agranda la ventana para ver la barra completa.';

  @override
  String get stay => 'Quedarme';

  @override
  String get leave => 'Salir';

  @override
  String get leaveRoom => 'Salir de la sala';

  @override
  String get clientId => 'ID de cliente';

  @override
  String nowBotControlled(String name) {
    return '$name ahora está controlado por un bot';
  }

  @override
  String get noGuideOnlineTooltip =>
      'TileSensor se queda fuera del multijugador, para que ningún asiento tenga una guía que los demás no tienen.\n¡Juega en solitario para que te acompañe!';

  @override
  String roomLabel(String code) {
    return 'Sala $code';
  }

  @override
  String get connectionLost => 'Conexión perdida… reconectando…';

  @override
  String get backToStart => 'Volver al inicio';

  @override
  String get errorNotSeated => 'no estás sentado en esta sala';

  @override
  String get errorSeatBotControlled =>
      'este asiento está controlado por un bot';

  @override
  String get errorMissingGuestId => 'falta guestId';

  @override
  String get errorServerFull =>
      'el servidor está lleno, inténtalo de nuevo en breve';

  @override
  String get errorMissingRoom => 'falta roomCode o guestId';

  @override
  String get errorRoomNotFound => 'sala no encontrada';

  @override
  String get errorRoomStarted => 'esa sala ya ha empezado';

  @override
  String get errorRoomFull => 'la sala está llena';

  @override
  String get errorNotHost => 'solo el anfitrión puede iniciar la partida';

  @override
  String get errorRoomGone => 'la sala ya no existe';

  @override
  String get errorUnknownType => 'tipo de mensaje desconocido';

  @override
  String get errorMalformed => 'mensaje mal formado';

  @override
  String get errorBadRequest => 'solicitud incorrecta';

  @override
  String get errorIllegalAction =>
      'Esta jugada no está disponible en tu turno actual.';

  @override
  String get errorNoActionExpected =>
      'Tu turno o tu ventana de llamada ya se ha cerrado.';

  @override
  String get errorGameEnded => 'Esa partida ha terminado';

  @override
  String get guideTipTitle => 'GUÍA\n';

  @override
  String get guideGreen => 'Ficha verde';

  @override
  String get guideGreenBody => 'el descarte recomendado';

  @override
  String get guideYellow => 'Ficha amarilla';

  @override
  String get guideYellowBody => 'la ficha que acabas de robar';

  @override
  String get guidePause => 'pausar la partida';

  @override
  String get guideHover =>
      '\nPasa el cursor por un encabezado o un dial para ver qué significa.';

  @override
  String get tipAutoTitle => 'AUTOJUEGO\n';

  @override
  String get tipAutoBody =>
      'A quién sigue el Autojuego en tu asiento, y según el orden de quién se ordenan las filas de abajo.\n';

  @override
  String get tipAutoChoices =>
      '• TileSense (predeterminado): la guía; su recomendación va arriba.\n• Modelo: el Modelo juega tu asiento y su jugada preferida va arriba. Cualquier decisión que el Modelo no pueda responder la juega la guía.';

  @override
  String get tipEvTitle => 'EV DE TILESENSE\n';

  @override
  String get tipFinishTitle => 'PROBABILIDAD DE TERMINAR';

  @override
  String get tipFinishBody =>
      'Probabilidad de que ganes antes de que acabe la mano. Más fichas vivas y más robos restantes la aumentan.\n';

  @override
  String get tipFinishMore =>
      'pasa el cursor por Ukeire · toca el número de EV (HMR) para ver el gráfico';

  @override
  String get tipPayoutTitle => 'LO QUE PAGA LA VICTORIA';

  @override
  String get tipPayoutTw =>
      'Un total fijo de puntos, igual de cada pagador, más un bono por racha de dealer. Exacto cuando estás listo; antes, estimado a partir de los patrones mostrados.\n';

  @override
  String get tipPayoutHk =>
      'Faan como fichas. Exacto cuando estás listo; antes, estimado a partir de los patrones mostrados.\n';

  @override
  String get tipPayoutRiichi =>
      'Puntos si se consigue, más honba y varillas de riichi. Exacto en tenpai; antes, una estimación.\n';

  @override
  String get tipPayoutMore => 'toca el número de EV (HMR) para ver el cálculo';

  @override
  String get tipCutTitle => 'LO QUE ARRIESGA EL DESCARTE';

  @override
  String get tipCutChinese =>
      'Pérdida estimada ante un rival con 3+ combinaciones expuestas. Ninguna ficha es del todo segura.\n';

  @override
  String get tipCutRiichi =>
      'La varilla de riichi (se pierde salvo que ganes). Ante un riichi activo, también la frecuencia con que esta ficha entrega la victoria y los turnos a los que te compromete.\n';

  @override
  String get tipCutMore => 'pasa el cursor por Riesgo y Seguridad';

  @override
  String get tipFocusTitle => 'ENFOQUE';

  @override
  String get tipFocusBody =>
      'Velocidad cede parte del pago a cambio de más probabilidad de terminar. Equilibrado no añade ninguna inclinación.\n';

  @override
  String get tipFocusMore => 'pasa el cursor por ENFOQUE';

  @override
  String get tipFocusPlacementMore =>
      'pasa el cursor por ENFOQUE · ESTRATEGIA y Posición para el resto';

  @override
  String get tipEvHigher =>
      '\nCuanto más alto, mejor. Un descarte peligroso y barato puede quedar en negativo.';

  @override
  String get tipOrdinaryWide => 'Más amplio de lo normal';

  @override
  String get tipOrdinaryWideBody =>
      'avanza más rápido, pero nunca más que una mano ordinaria';

  @override
  String get tipOrdinaryTitle => 'UNA MANO ORDINARIA TIENE';

  @override
  String get tipShantenLabel => 'Shanten';

  @override
  String get tipUkeireLabel => 'Ukeire';

  @override
  String get tipAwayLabel => 'Faltan';

  @override
  String get tipAcceptsLabel => 'Acepta';

  @override
  String get tipOrdinaryNote =>
      '\nMedias, no medianas: el ukeire medio del mejor descarte en cada shanten, medido en partidas en solitario simuladas con un jugador de eficiencia voraz (sin defensa ni llamadas).';

  @override
  String get tipSafetyTitle => 'SEGURIDAD\n';

  @override
  String get tipSafetyChinese =>
      'Lo arriesgado que es descartar una ficha ante un rival con la mano expuesta. Más alto = más seguro.\n';

  @override
  String get tipSafetyRiichi =>
      'Lo segura que es una ficha para descartarla ante un riichi. 0 = peligrosa, 15 = genbutsu.\n';

  @override
  String get tipNeverCertain => 'Nunca seguro';

  @override
  String get tipNeverCertainBody =>
      'sin furiten, una ficha que un rival descartó aún puede ganarle';

  @override
  String get tipRatedWhen => 'Se valora cuando';

  @override
  String get tipGenbutsu => 'Genbutsu';

  @override
  String get tipGenbutsuBody =>
      'una ficha que ese jugador descartó, o que pasó ante él tras su riichi, no puede ganar su mano';

  @override
  String get tipSuji => 'Suji';

  @override
  String get tipSujiBody =>
      'una ficha a tres de distancia de una que descartó es más segura';

  @override
  String get tipRatedRiichi =>
      'alguien está en riichi; si no, la columna muestra —';

  @override
  String get tipDealInTitle => 'PROBABILIDAD DE ENTREGAR LA VICTORIA';

  @override
  String get tipRating => 'Valoración';

  @override
  String get tipTile => 'Ficha';

  @override
  String get tipDealsIn => 'Entrega la victoria';

  @override
  String get tipRating15 => 'Genbutsu: ya descartada por ese jugador';

  @override
  String get tipRating13 => 'Honor, 1 viva';

  @override
  String get tipRating12 => 'Doble suji';

  @override
  String get tipRating11 => 'Terminal suji';

  @override
  String get tipRating9 => 'Honor, 2 vivas';

  @override
  String get tipRating8 => 'Ficha sin opciones';

  @override
  String get tipRating7 => 'Medio suji';

  @override
  String get tipRating6 => 'Suji 2/3/7/8, u honor con 3 vivas';

  @override
  String get tipRating3 => '2/3/7/8 sin suji';

  @override
  String get tipRating2 => 'Ficha central sin suji';

  @override
  String get tipHkRating14 => 'Honor, ninguna sin ver';

  @override
  String get tipHkRating11 => 'Honor, 1 sin ver';

  @override
  String get tipHkRating6 => 'Honor, 2 o más sin ver';

  @override
  String get tipHkRating5 => 'Terminal';

  @override
  String get tipHkRating3 => 'Ficha de palo';

  @override
  String get tipRiskTitle => 'RIESGO\n';

  @override
  String get tipDealInChance => 'Prob. de entregar';

  @override
  String get tipDealInChanceBody =>
      'según la valoración de Seguridad de la ficha';

  @override
  String get tipDealInCost => 'Coste de entregar';

  @override
  String get tipStyleWeight => 'Peso del estilo';

  @override
  String get tipLaterTurns => 'Turnos posteriores';

  @override
  String get tipHowLong => 'Cuánto dura';

  @override
  String get tipChineseHorizon =>
      'la duración esperada de la propia mano; una ficha sin riesgo no te compromete a nada';

  @override
  String get tipFormula => 'FÓRMULA';

  @override
  String get tipDetailTitle => 'DETALLE\n';

  @override
  String get tipDetailBody =>
      'Por qué esta ficha tiene esa valoración de Seguridad.\n';

  @override
  String get tipShows => 'Muestra';

  @override
  String get tipShowsBody => 'genbutsu, suji, honor con copias restantes, etc.';

  @override
  String get tipEmpty => 'Vacío';

  @override
  String get tipEmptyBody =>
      'no hay a quién defenderse, así que no hay nada que explicar';

  @override
  String get tipPlacementTitle => 'POSICIÓN\n';

  @override
  String get tipPlacementBody =>
      'Cómo una jugada cambia tu probabilidad de terminar por encima de los otros tres asientos.\n';

  @override
  String get tipUses => 'Usa';

  @override
  String get tipUsesBody =>
      'las puntuaciones de la mesa y las manos que quedan ahora mismo';

  @override
  String get tipNotPoints => 'No son puntos';

  @override
  String get tipNotPointsBody =>
      'multiplicado por ×1.000 para leerlo de un vistazo; solo importa su orden respecto a las demás jugadas';

  @override
  String get tipHeuristic => 'Una heurística';

  @override
  String get tipHeuristicBody => 'no una simulación';

  @override
  String get tipWorthTitle => 'LO QUE VALEN 8.000 PUNTOS';

  @override
  String get tipSituation => 'Situación';

  @override
  String get tipHandsLeft => 'Manos restantes';

  @override
  String get tipEven => 'Mesa igualada';

  @override
  String get tipLead => 'Gran ventaja';

  @override
  String get tipBehind => 'Muy por detrás';

  @override
  String get tipEvenLast => 'Mesa igualada, última mano';

  @override
  String get tipLeadLast => 'Gran ventaja, última mano';

  @override
  String get tipPlacementNote =>
      '\nLos puntos importan más en una carrera ajustada y al final de la partida, y menos cuando vas cómodamente por delante.\n';

  @override
  String get tipNoWin =>
      'Esta línea aún no tiene una mano ganadora que puntuar.\n';

  @override
  String get tipRiskRow => 'riesgo de este descarte';

  @override
  String get tipFinishRow => 'prob. de terminar';

  @override
  String get tipPayoutRow => 'lo que paga la victoria';

  @override
  String get tipSticksRow => 'honba y varillas';

  @override
  String get tipAverageRow => 'así que de media';

  @override
  String get tipLockRow => 'menos bloqueo por riichi';

  @override
  String get tipDealInRow => 'menos riesgo de entregar';

  @override
  String get tipCommitRow => 'menos turnos comprometidos';

  @override
  String get tipHmrBody =>
      'Una cifra de comparación simple: nunca cambia la recomendación.\n';

  @override
  String get tipHmrExcludes =>
      '\nSin honba ni varillas, sin costes de riesgo, sin inclinación de Estilo ni de Enfoque.\n';

  @override
  String get tipHmrSource => '\nReproduce la estadística \"E.V.\" de ';

  @override
  String get tipHmrSourceBody =>
      ', un entrenador en solitario solo de tsumo: puntos ganados ÷ manos jugadas, es decir, tasa de victorias × victoria media.';

  @override
  String get tipYakuBody =>
      'Cada barra: de las veces que esta línea gana, la proporción que incluye ese yaku. Una victoria suele tener varios yaku, así que las barras no suman 100 %. 100 % significa que toda victoria lo tiene; Riichi es 100 % cuando el plan es declarar riichi.\n\nMultiplica por la probabilidad de ganar para obtener la probabilidad total.\n\nLos dora no son yaku, así que se muestran aparte como han extra medios.\n\n≈ indica una estimación: antes de tenpai, la guía supone que sigues descartando para la mano más amplia y puntúa las manos listas más probables a las que lleva. No planifica en torno a yaku hacia los que habría que orientarse (yakuhai, un solo palo), así que pueden salir bajos. A más de 3 fichas de distancia, aún no se muestra nada.';

  @override
  String get tipMortalBody =>
      'Lo que haría el Modelo, una IA de mahjong entrenada, en tu asiento, viendo solo lo que ve tu asiento. ★ marca su descarte (★R: declararía riichi primero); los números son su orden de preferencia entre el resto. Su elección va con contorno rojo y la de la guía rellena en verde; verde con contorno rojo significa que coinciden.\n\n';

  @override
  String get tipMortalAuto =>
      'Con el AUTOJUEGO en Modelo, el Autojuego hace estas jugadas y las filas siguen el orden del Modelo; con TileSense (el predeterminado) siguen el de la guía, y esto es una segunda opinión. La ficha verde es siempre la elección de la guía. Cuando el Modelo no puede responder, decide la guía.\n\n';

  @override
  String get tipMortalSource =>
      'Riichi, un jugador. Mortal y sus pesos son AGPL-3.0 — código: github.com/Equim-chan/Mortal; el servicio que lo ejecuta: github.com/eric-r-xu/TileSense (mortal_sidecar).';

  @override
  String get tipYakuTitle => 'YAKU\n';

  @override
  String tipEvAverage(String unit) {
    return 'Los $unit medios que vale este descarte para ti (EV = valor esperado).\n';
  }

  @override
  String tipShantenBody(String ready) {
    return 'A cuántas fichas estás de una mano lista (0 significa $ready).';
  }

  @override
  String tipUkeireBody(String effect) {
    return 'Fichas vivas que $effect: cuántos robos ayudan.\n';
  }

  @override
  String tipThreatSets(String count) {
    return 'un rival muestra $count o más combinaciones expuestas; si no, la columna muestra —';
  }

  @override
  String tipChineseCost(String cost, String unit) {
    return '\nEntregar la victoria se cobra $cost $unit.';
  }

  @override
  String tipRiichiCost(String cost, String dealerCost) {
    return '$cost puntos ($dealerCost a un dealer), más 300 por honba';
  }

  @override
  String tipRiichiCostNote(String cost, String dealerCost) {
    return '\nEntregar la victoria cuesta $cost ($dealerCost a un dealer), más 300 por honba.';
  }

  @override
  String tipRiskBody(String unit) {
    return '$unit que se restan del EV por el peligro de este descarte.\n';
  }

  @override
  String tipStyleWeights(String weights, String styles) {
    return '×$weights para $styles';
  }

  @override
  String tipCommitPercent(String percent) {
    return 'el $percent % del cargo otra vez por cada turno al que te compromete el descarte';
  }

  @override
  String tipRiichiHorizon(String turns) {
    return 'mientras dure el riichi, unos $turns de tus descartes; un descarte genbutsu no te compromete a nada';
  }

  @override
  String tipThisCut(String tile) {
    return '\nESTE DESCARTE — $tile\n';
  }

  @override
  String tipFocusTilt(String focus) {
    return 'inclinación $focus';
  }

  @override
  String tipRankOrder(String name, String direction) {
    return '$name (primero $direction)';
  }

  @override
  String tipRankDirection(String direction) {
    return '\n\n$direction es mejor: la flecha del encabezado. ';
  }

  @override
  String tipRankBody(String first, String second, String third) {
    return 'Los descartes se ordenan por $first, luego $second, luego $third; los valores cuentan como iguales cuando muestran el mismo número. La ficha verde encabeza ese orden, y toda ficha igual a ella en los tres también es verde.';
  }

  @override
  String get tipReady => 'lista';

  @override
  String get tipTenpai => 'tenpai';

  @override
  String get tipCloser => 'te acercan a la mano lista';

  @override
  String get tipReduce => 'reducen el shanten';

  @override
  String get tipHigher => 'Más alto';

  @override
  String get tipLower => 'Más bajo';

  @override
  String get tipHigherFirst => 'más alto';

  @override
  String get tipLowerFirst => 'más bajo';

  @override
  String get tipPlacementLabel => 'Posición';

  @override
  String get tipPointsUnit => 'puntos';

  @override
  String get tipChipsUnit => 'fichas';

  @override
  String get tipBalanced => 'Equilibrado';

  @override
  String get tipSpeed => 'Velocidad';

  @override
  String get tipAggressive => 'Agresivo';

  @override
  String get tipPoints => 'Puntos';

  @override
  String get tipDefensive => 'Defensivo';

  @override
  String get mathChance => 'prob.';

  @override
  String get mathFinish => 'terminar';

  @override
  String get mathPayout => 'pago';

  @override
  String get mathWin => 'victoria';

  @override
  String get mathRisk => 'riesgo';

  @override
  String get mathCut => 'descarte';

  @override
  String get mathDealIn => 'entregar';

  @override
  String get mathCost => 'coste';

  @override
  String get mathWeight => 'peso';

  @override
  String get mathStyle => 'estilo';

  @override
  String get mathCharge => 'cargo';

  @override
  String get mathLaterTurns => 'turnos posteriores';

  @override
  String get mathWorth => 'valor';

  @override
  String get mathGain => 'ganancia';

  @override
  String get mathScore => 'puntuación';

  @override
  String get mathOthers => 'los otros 3 asientos';

  @override
  String get mathTheirs => 'los suyos';

  @override
  String get mathSpread => 'diferencia';

  @override
  String get mathHandsLeft => 'manos restantes';

  @override
  String get mathLogistic => 'logística';

  @override
  String mascotIntro(String mascot, String app) {
    return 'Soy $mascot: mitad perrito de la pradera, mitad ajolote.\nEscojo tus mejores descartes y llamadas.\nActiva el Autojuego y jugaré tu asiento.\n¿Te equivocaste? Deshaz la jugada y prueba otra vez.\nJuega conmigo y sube de nivel tu $app.';
  }

  @override
  String get rulesetMcr => 'MCR';

  @override
  String get rulesetSubtitleMcr => 'mínimo de 8 fan';

  @override
  String get mcrFullGame => 'Partida completa · 16 manos';

  @override
  String get mcrPractice => 'Práctica del Este · 4 manos';

  @override
  String mcrScoreTotal(int fan, int flowers, int gain) {
    return '$fan fan + $flowers flores · +$gain puntos';
  }

  @override
  String yakuLineMcr(String name, int n) {
    return '$name  $n fan';
  }

  @override
  String get tipPayoutMcr =>
      'Fan más flores (F): quien descarta paga F + 8 y los demás 8 cada uno, o todos pagan F + 8 en un robo propio. Exacto cuando estás listo, y solo ganan esperas que valgan 8 fan sin flores; antes, una estimación.\n';

  @override
  String get rulesetSichuan => 'Sichuan';

  @override
  String get rulesetSubtitleSichuan => 'palo vacío, sin chows';

  @override
  String get sichuanFullGame => 'Partida completa · 8 manos';

  @override
  String get sichuanPractice => 'Práctica · 4 manos';

  @override
  String get voidSuitTitle => 'Elige tu palo vacío';

  @override
  String get voidSuitHint =>
      'Una mano con este palo no puede ganar, y cualquiera que quede tras un empate conlleva una penalización grande.';

  @override
  String get voidSuitWaiting => 'Esperando a que los demás jugadores elijan…';

  @override
  String get suitMan => 'Caracteres';

  @override
  String get suitPin => 'Círculos';

  @override
  String get suitSou => 'Bambú';

  @override
  String get voidSuitSuggested => 'Sugerido';

  @override
  String voidSuitBadge(String suit) {
    return 'Vacío: $suit';
  }

  @override
  String get voidSuitUnknown => 'Vacío: ?';

  @override
  String get voidNote =>
      'No se puede ganar con tu palo vacío; cualquiera que quede tras un empate es una penalización grande';

  @override
  String get huOutBadge => 'HU';

  @override
  String get sichuanPayHu => 'Hu';

  @override
  String get sichuanPayKong => 'Kong';

  @override
  String get sichuanPayReady => 'El no listo paga al listo';

  @override
  String get sichuanPayPenalty => 'Penalización por palo vacío';

  @override
  String get resultWallEnds => 'Fin del muro';

  @override
  String get resultThreeHu => 'Tres jugadores fuera';

  @override
  String get scRoot => 'Raíz';

  @override
  String get scAllPungs => 'Todos pungs';

  @override
  String get scFullFlush => 'Un solo palo';

  @override
  String get scSevenPairs => 'Siete pares';

  @override
  String get scGoldenSingleWait => 'Espera única dorada';

  @override
  String get scWinAfterKong => 'Victoria tras kong';

  @override
  String get scRobbingTheKong => 'Robo del kong';

  @override
  String get scShootAfterKong => 'Disparo tras kong';

  @override
  String get scUnderTheSea => 'Bajo el mar';

  @override
  String statusHandNumber(int n) {
    return 'Mano $n';
  }

  @override
  String sichuanScoreTotal(int fan, int value) {
    return '$fan fan · valor de la mano $value';
  }

  @override
  String get learnToPlay => 'Aprender a jugar';

  @override
  String get learnNewLink => '¿Nuevo en el mahjong? Aprende a jugar';

  @override
  String learnStepOf(int current, int total) {
    return '$current de $total';
  }

  @override
  String get learnNext => 'Siguiente';

  @override
  String get learnSkip => 'Omitir';

  @override
  String get learnDone => 'A jugar';

  @override
  String get learnGoalTitle => 'El objetivo';

  @override
  String get learnGoalBody =>
      'Forma una mano de 14 fichas con cuatro combinaciones más un par. En cada turno robas una ficha y descartas otra, avanzando hacia esa forma. El primer jugador que la completa gana la mano.';

  @override
  String get learnTilesTitle => 'Las fichas';

  @override
  String get learnTilesBody =>
      'Hay tres palos numerados del 1 al 9 (caracteres, círculos y bambú), más cuatro vientos y tres dragones. Algunas reglas, como las de Hong Kong, añaden fichas de flor: dan un bono de puntuación y se reponen desde el muro.';

  @override
  String get learnSetsTitle => 'Combinaciones y llamadas';

  @override
  String get learnSetsBody =>
      'Una combinación es una escalera de tres en un palo (un chow), tres fichas idénticas (un pung) o cuatro fichas idénticas (un kong). Puedes reclamar el descarte de otro jugador para completar una combinación, y un chow solo del jugador que tienes a tu izquierda. Una combinación reclamada se muestra boca arriba.';

  @override
  String get learnWinTitle => 'Ganar';

  @override
  String get learnWinBodyHongKong =>
      'Completa cuatro combinaciones y un par, robando tú mismo la última ficha o reclamando un descarte, y ganas. Con el mínimo predeterminado de 0 faan, gana cualquier mano completa, incluso la más simple. La guía de la mesa te muestra cuánto te falta para ganar.';

  @override
  String learnWinBodyOther(String rules) {
    return 'Completa cuatro combinaciones y un par para ganar, siempre que la mano cumpla además los requisitos propios de $rules. La guía de la mesa te muestra cuánto te falta para ganar.';
  }

  @override
  String get guideViewSimple => 'Simple';

  @override
  String get guideViewFull => 'Completa';

  @override
  String get guideViewToFullTip =>
      'Guía simple. Toca para ver la tabla completa (shanten, EV, seguridad).';

  @override
  String get guideViewToSimpleTip =>
      'Guía completa. Toca para la vista simple.';

  @override
  String get guideStatusComplete => '¡Tu mano está completa!';

  @override
  String get guideBestDiscard => 'Mejor descarte';

  @override
  String get guideOtherChoices => 'OTRAS OPCIONES';

  @override
  String get guideOutlookWins => '¡Completa tu mano!';

  @override
  String guideOutlookWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fichas',
      one: '1 ficha',
    );
    return 'Te deja esperando $_temp0 para ganar.';
  }

  @override
  String guideOutlookOnTrack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fichas útiles',
      one: '1 ficha útil',
    );
    return 'Te mantiene en el buen camino, con $_temp0 restantes.';
  }

  @override
  String get guideOutlookFurther => 'Te aleja de ganar.';

  @override
  String get guideCallTake => 'La guía reclamaría esta ficha.';

  @override
  String get guideCallPass => 'La guía pasaría de esta ficha.';

  @override
  String handPromptWin(String tile, String call) {
    return '¡Puedes ganar con $tile! Toca $call.';
  }

  @override
  String handPromptTsumo(String call) {
    return '¡Tu mano está completa! Toca $call.';
  }

  @override
  String handPromptCall(String tile, String calls) {
    return 'Puedes hacer $calls con $tile, o pasar.';
  }

  @override
  String get handPromptDiscard => 'Tu turno: toca una ficha para descartarla.';

  @override
  String guideAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fichas',
      one: '1 ficha',
    );
    return 'A $_temp0 de ganar';
  }

  @override
  String guideWinningTiles(int n) {
    return 'Fichas ganadoras · quedan $n';
  }

  @override
  String get guideOutlookOnTrackFar => 'Te mantiene en el buen camino.';

  @override
  String get glossaryTitle => 'Glosario';

  @override
  String get glossarySearchHint => 'Buscar términos';

  @override
  String get glossaryNoMatch => 'Ningún término coincide con tu búsqueda.';

  @override
  String get glossaryUnitHan => 'Han';

  @override
  String get glossaryUnitFaan => 'Faan';

  @override
  String get glossaryUnitTai => 'Tai';

  @override
  String get glossaryUnitFan => 'Fan';

  @override
  String get glossaryTermSet => 'Combinación';

  @override
  String get glossaryDefSet =>
      'Tres fichas que van juntas: una escalera de tres en un palo, o tres fichas idénticas. Cuatro fichas idénticas también cuentan, como un kong.';

  @override
  String get glossaryTermPair => 'Par';

  @override
  String get glossaryDefPair =>
      'Dos fichas idénticas. Una mano ganadora son cuatro combinaciones y exactamente un par.';

  @override
  String get glossaryDefChi =>
      'Reclama el descarte de otro jugador para completar una escalera de tres en un palo. Solo del jugador de tu izquierda; la combinación se muestra entonces boca arriba.';

  @override
  String get glossaryDefPon =>
      'Reclama un descarte que coincide con dos fichas de tu mano, de cualquier jugador, para formar un trío. La combinación se muestra boca arriba.';

  @override
  String get glossaryDefKan =>
      'Cuatro fichas idénticas. Después robas una ficha de reemplazo del final del muro.';

  @override
  String get glossaryTermDiscard => 'Descarte';

  @override
  String get glossaryDefDiscard =>
      'La ficha que tiras al final de tu turno, boca arriba delante de ti. Otros jugadores podrían reclamarla.';

  @override
  String get glossaryDefTsumo => 'Ganar con una ficha que robaste tú mismo.';

  @override
  String get glossaryDefRon => 'Ganar con una ficha que descartó otro jugador.';

  @override
  String get glossaryTermDealer => 'Dealer';

  @override
  String get glossaryDefDealer =>
      'El jugador sentado al Este, que juega primero. Ganar suele permitir al dealer conservar el asiento una mano más.';

  @override
  String get glossaryTermWinds => 'Vientos';

  @override
  String get glossaryDefWinds =>
      'Cuatro fichas: Este, Sur, Oeste y Norte. También dan nombre a los asientos y a la ronda, y una combinación del viento de tu asiento o del viento de la ronda puede valer extra.';

  @override
  String get glossaryTermDragons => 'Dragones';

  @override
  String get glossaryDefDragons =>
      'Tres fichas: Blanco, Verde y Rojo. Una combinación de cualquier dragón vale extra.';

  @override
  String get glossaryTermFlowers => 'Flores';

  @override
  String get glossaryDefFlowers =>
      'Fichas de bonificación. Cuando robas una, la muestras y tomas una de reemplazo del muro. Cada una puede sumar a la puntuación de una mano ganadora.';

  @override
  String get glossaryTermVoid => 'Palo vacío';

  @override
  String get glossaryDefVoid =>
      'Renuncias a uno de los tres palos al principio. Una mano que tenga alguna de sus fichas no puede ganar, y cualquiera que quede tras un empate conlleva una penalización grande.';

  @override
  String get glossaryDefScore =>
      'Lo que gana una mano ganadora. Más significa una mano más valiosa. Algunas mesas fijan un mínimo que una mano debe alcanzar para poder ganar.';

  @override
  String get glossaryTermRiichi => 'Riichi';

  @override
  String get glossaryDefRiichi =>
      'Declara una mano cerrada a una ficha de ganar apostando 1.000 puntos. Tu mano queda entonces bloqueada: solo puedes descartar cada ficha que robes. Da puntuación extra.';

  @override
  String get glossaryTermDora => 'Dora';

  @override
  String get glossaryDefDora =>
      'Fichas de bonificación elegidas por una ficha indicadora en la mesa. Cada una en una mano ganadora suma un han.';

  @override
  String get glossaryTermFuriten => 'Furiten';

  @override
  String get glossaryDefFuriten =>
      'No puedes ganar con un descarte si una ficha que completaría tu mano está entre tus propios descartes. Un robo propio sigue ganando.';

  @override
  String get glossaryTermReady => 'Mano lista';

  @override
  String get glossaryDefReady =>
      'Una mano a una ficha de ganar. La guía muestra qué fichas la terminarían.';

  @override
  String get glossaryTermAway => 'Fichas que faltan';

  @override
  String get glossaryDefAway =>
      'Cuántas fichas más necesita tu mano para poder ganar. A una ficha significa lista. El medidor de la guía y su columna Faltan o Shanten lo muestran.';

  @override
  String get glossaryTermHelpful => 'Fichas útiles';

  @override
  String get glossaryDefHelpful =>
      'Fichas que podrías robar que acercan tu mano a ganar. La guía cuenta cuántas quedan sin ver.';

  @override
  String get learnTile => 'Aprender / Entrenar';

  @override
  String get moreTile => 'Más';

  @override
  String get practiceTitle => 'Práctica';

  @override
  String get practiceLink => 'Manos de práctica';

  @override
  String practiceProgress(int current, int total) {
    return '$current de $total';
  }

  @override
  String get practiceAskWin =>
      'A esta mano le falta una ficha para ganar. ¿Qué ficha la completa?';

  @override
  String get practiceAskDiscard =>
      'Has robado una ficha. ¿Qué descarte te deja a una ficha de ganar?';

  @override
  String get practiceAskClaim => '¿Qué puedes hacer con este descarte?';

  @override
  String practiceDiscardedBy(String seat) {
    return 'Descartada por: $seat';
  }

  @override
  String get practiceYourHand => 'Tu mano';

  @override
  String get practiceCorrect => '¡Correcto!';

  @override
  String get practiceWrong => 'No exactamente.';

  @override
  String get practiceNext => 'Siguiente';

  @override
  String get practiceSeeResults => 'Ver resultados';

  @override
  String practiceResult(int score, int total) {
    return 'Acertaste $score de $total.';
  }

  @override
  String get practiceAgain => 'Intentar de nuevo';

  @override
  String get practiceOptionPass => 'Pasar';

  @override
  String get practiceWhyW1 =>
      'Tres combinaciones y el par 55s están listos. El 1p y el 3p necesitan un 2p en medio para formar la escalera 1-2-3.';

  @override
  String get practiceWhyW2 =>
      'El 1p y el 2p solo pueden convertirse en 1-2-3, así que solo gana un 3p. Una espera en el borde como esta tiene una sola ficha ganadora.';

  @override
  String get practiceWhyW3 =>
      'Cuatro combinaciones están listas. El 5s suelto necesita un segundo 5s para formar el par, así que solo gana un 5s.';

  @override
  String get practiceWhyD1 =>
      'Tres combinaciones, el par 66p y 3p-4p funcionan juntos. El 9s suelto no se une a nada, así que tíralo: quedas a una ficha de ganar, esperando un 2p o un 5p.';

  @override
  String get practiceWhyD2 =>
      'La ficha del Este no se une a nada. Tírala y el 1s-2s espera un 3s para terminar.';

  @override
  String get practiceWhyD3 =>
      'El Oeste suelto no se une a nada. Tíralo y el 7s-8s espera un 6s o un 9s.';

  @override
  String practiceWhyC1(String call) {
    return 'Tienes dos 5p, y un tercero de cualquier jugador forma un trío. Eso es un $call.';
  }

  @override
  String practiceWhyC2(String call) {
    return 'El jugador de tu izquierda descartó el 5p, y encaja entre tu 4p y tu 6p para formar una escalera. Eso es un $call.';
  }

  @override
  String get practiceWhyC3 =>
      'Una escalera solo se puede reclamar del jugador de tu izquierda. Este 5p vino de otro, así que no puedes usarlo para una escalera. Pasa.';

  @override
  String get practiceWhyC4 =>
      'Nada de tu mano hace par con la ficha del Este ni forma una escalera con ella, así que no hay nada que reclamar. Pasa.';

  @override
  String get practiceChoices => 'Elige una ficha';

  @override
  String get practiceLegend => 'm = caracteres, p = círculos, s = bambú';

  @override
  String nudgeFullGuide(int n) {
    return 'Has ganado $n manos. ¿Listo para más detalle? La guía completa muestra los números detrás de cada sugerencia.';
  }

  @override
  String get nudgeFullGuideAction => 'Mostrar la guía completa';

  @override
  String nudgeMinimum(int n) {
    return 'Has ganado $n manos. Prueba un mínimo de 1 faan: ahora una mano necesita algo extra para ganar.';
  }

  @override
  String get nudgeMinimumAction => 'Usar un mínimo de 1 faan';

  @override
  String nudgeRuleset(int n, String rules) {
    return 'Has ganado $n manos. ¿Listo para un nuevo reto? Prueba $rules.';
  }

  @override
  String nudgeRulesetAction(String rules) {
    return 'Cambiar a $rules';
  }

  @override
  String get nudgeNotNow => 'Ahora no';

  @override
  String get nudgeStop => 'No sugerir más';

  @override
  String get quizTitle => '¿Qué haría TileSensor?';

  @override
  String get quizAskDiscard => 'Es tu turno y has robado. ¿Qué haces?';

  @override
  String quizAskCall(String seat) {
    return '$seat acaba de descartar. ¿Qué haces?';
  }

  @override
  String get quizDiscard => 'Descartar';

  @override
  String get quizRiichi => 'Riichi';

  @override
  String get quizYourHand => 'Tu mano';

  @override
  String get quizChoose => 'Elige una';

  @override
  String get quizYouPicked => 'Elegiste';

  @override
  String get quizBestMove => 'Mejor jugada';

  @override
  String get quizAgree => 'TileSense y el Modelo coinciden';

  @override
  String get quizTileSenseSays => 'Por qué le gusta a TileSense';

  @override
  String get quizMortalSays => 'Lo que dice el Modelo';

  @override
  String get quizShanten => 'Shanten';

  @override
  String get quizUkeire => 'Ukeire';

  @override
  String get quizEv => 'EV';

  @override
  String get quizRisk => 'Riesgo';

  @override
  String quizMortalRank(int rank, int total) {
    return 'El Modelo sitúa tu elección en el puesto $rank de $total.';
  }

  @override
  String get quizMortalPicked => 'El Modelo también eligió esta.';

  @override
  String get quizMortalRankFirst => 'La primera opción del Modelo.';

  @override
  String get quizMortalKan => 'El Modelo también declara el kan aquí.';

  @override
  String get quizMortalNoKan => 'El Modelo no declara un kan aquí.';

  @override
  String get quizMortalNote =>
      'El Modelo no explica sus decisiones; esta es su clasificación.';

  @override
  String get quizSeat => 'Asiento';

  @override
  String get quizDora => 'Indicador de dora';

  @override
  String quizProgress(int number, int total) {
    return 'Pregunta $number de $total';
  }

  @override
  String get quizNext => 'Siguiente pregunta';

  @override
  String get quizSeeResults => 'Ver los resultados de hoy';

  @override
  String get quizResultsTitle => 'El cuestionario de hoy ha terminado';

  @override
  String quizResultsScore(int right, int total) {
    return 'Acertaste $right de $total.';
  }

  @override
  String get quizDone => 'Vuelve mañana para nuevos rompecabezas.';

  @override
  String get quizLoadFailed => 'No se pudo cargar el rompecabezas de hoy.';

  @override
  String get quizLink => 'Cuestionario diario';

  @override
  String get quizCardToday => 'Los rompecabezas de hoy están listos';

  @override
  String get quizCardDone => 'Hecho por hoy. ¡Hasta mañana!';

  @override
  String get loadingQuiz => 'Cargando el cuestionario diario…';

  @override
  String get quizDama => 'Dama';

  @override
  String get quizAskRiichi =>
      'Ese descarte te deja listo. ¿Riichi, o te quedas en silencio (dama)?';

  @override
  String get quizMortalRiichi => 'El Modelo declara riichi aquí.';

  @override
  String get quizMortalDama => 'El Modelo se queda en silencio (dama) aquí.';

  @override
  String get quizSituation => 'La situación';

  @override
  String quizRoundLine(String wind, int hand, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'quedan $left manos',
      one: 'la última mano',
    );
    return '$wind $hand: $_temp0.';
  }

  @override
  String get quizStageEarly => 'Al principio de la mano';

  @override
  String get quizStageMiddle => 'A mitad de la mano';

  @override
  String get quizStageLate => 'Al final de la mano';

  @override
  String quizTimingLine(String stage, int wall) {
    return '$stage: quedan $wall fichas en el muro.';
  }

  @override
  String get quizDealerYes =>
      'Eres el dealer: una victoria paga la mitad más y el turno de dealer se queda contigo.';

  @override
  String get quizDealerNo => 'No eres el dealer.';

  @override
  String quizPlaceEven(String points) {
    return 'Las puntuaciones están igualadas en $points, así que la posición no está en juego.';
  }

  @override
  String quizPlaceLead(int rank, String lead) {
    return 'Posición: $rank de 4, $lead puntos por delante del siguiente asiento.';
  }

  @override
  String quizPlaceBehind(int rank, String gap) {
    return 'Posición: $rank de 4, $gap puntos por detrás del 1.º.';
  }

  @override
  String quizThreat(String seat, int turns) {
    String _temp0 = intl.Intl.pluralLogic(
      turns,
      locale: localeName,
      other: 'hace $turns turnos',
      one: 'en este turno',
    );
    return '$seat está en riichi, declarado $_temp0.';
  }

  @override
  String get quizNoThreat => 'Nadie más está en riichi.';

  @override
  String get quizFocusPlacement =>
      'Últimas manos: TileSense valora cómo cada opción cambia tu posición final, no solo tus puntos.';

  @override
  String get quizFocusPoints =>
      'Quedan muchas manos: TileSense juega por puntos.';

  @override
  String get quizGoalPlacement => 'Objetivo: mejorar la posición final';

  @override
  String get quizGoalPoints => 'Objetivo: maximizar los puntos';

  @override
  String get quizTsumogiriLegend =>
      'Las fichas en gris se descartaron directamente tras robarlas (tsumogiri).';

  @override
  String get rulesetSanma => 'Sanma';

  @override
  String get rulesetSanmaLong => 'Sanma (mahjong riichi de 3 jugadores)';

  @override
  String get rulesetSubtitleSanma => '3 jugadores, sin Caracteres 2–8';

  @override
  String get sanmaTooltip =>
      'El sanma (三麻) es el mahjong riichi de 3 jugadores: tres jugadores, 108 fichas (se quitan los Caracteres 2–8), sin chi, y los Nortes se apartan como kita para un dora extra.';

  @override
  String rulesWeb(String rules) {
    return 'Reglas de $rules (web)';
  }

  @override
  String get kitaCaps => 'KITA';

  @override
  String get bubbleKita => 'KITA';

  @override
  String get undoKita => 'Kita';

  @override
  String get yakuKita => 'Kita';

  @override
  String get emptySeatSanma => 'Sin jugador: el sanma se juega de a tres';

  @override
  String hanchanOnTooltipSanma(String caveat) {
    return 'Hanchan: rondas del Este y del Sur (半庄) de sanma de 3 jugadores, 6+ manos (3 por ronda, una por jugador).\n$caveat\nToca para solo Este (东风战), 3+ manos.';
  }

  @override
  String eastOnlyTooltipSanma(String caveat) {
    return 'Solo Este (东风战/tonpuusen): la ronda del Este del sanma de 3 jugadores, 3+ manos.\n$caveat\nToca para hanchan (半庄): Este y Sur, 6+ manos.';
  }

  @override
  String get glossaryTermSanma => 'Sanma';

  @override
  String get glossaryDefSanma =>
      'Mahjong riichi de tres jugadores (三麻). Se quitan los Caracteres 2–8, quedan 108 fichas; no hay chi; los asientos son Este, Sur y Oeste; todos empiezan con 35.000. Un robo propio lo pagan solo los otros dos, así que vale menos que la misma mano por ron.';

  @override
  String get glossaryTermKita => 'Kita (Norte apartado)';

  @override
  String get glossaryDefKita =>
      'En el sanma, un Norte se puede apartar en vez de conservarlo: cuenta como dora, y robas una ficha de reemplazo del muro muerto. Un rival puede hacerle ron.';

  @override
  String get quizNoneSanma =>
      'Todavía no hay cuestionario diario para Sanma. Cambia a Riichi o Hong Kong para jugarlo.';

  @override
  String get tourHandTitle => 'Tu mano';

  @override
  String get tourHandBody =>
      'Toca una ficha para levantarla y tócala otra vez para descartarla. Para reordenar tu mano, mantén pulsada una ficha y arrástrala a otro sitio.';

  @override
  String get tourButtonsTitle => 'Los botones junto a tu mano';

  @override
  String get tourButtonsBody =>
      'Cuatro interruptores para cómo se juega tu mano. Cada uno aparece relleno cuando está activado.';

  @override
  String get tourLegendSortBody =>
      'recorre tres modos. Mano mantiene tus fichas en orden con la ficha robada aparte a la derecha; Mano+robo ordena la ficha robada directamente; No deja cada ficha donde la arrastres.';

  @override
  String get tourLegendDiscardBody =>
      'un toque para descartar, o dos (levantar y luego descartar).';

  @override
  String get tourLegendAutoWinBody =>
      'declara la victoria por ti en cuanto puedes.';

  @override
  String get tourLegendAutoPassBody =>
      'omite las llamadas sobre fichas de otros jugadores, para que no se te pregunte.';

  @override
  String get tourGuideTitle => 'TileSensor, tu guía';

  @override
  String get tourGuideBody =>
      'Toca TileSensor para mostrar la guía. Ordena cada descarte, marca el mejor en verde y explica por qué. Toca otra vez para ocultarla.';

  @override
  String get tourRulesTitle => 'El reglamento';

  @override
  String get tourRulesBodyDesktop =>
      'El icono del libro en la barra superior abre el reglamento de esta partida: cada patrón de puntuación con ejemplos de fichas, además de cómo ganar, mínimos y pagos. Búscalo cuando quieras.';

  @override
  String get tourRulesBodyPhone =>
      'Abre Menú y luego Reglas para ver el reglamento de esta partida: cada patrón de puntuación con ejemplos de fichas, además de cómo ganar, mínimos y pagos. Búscalo cuando quieras.';

  @override
  String get tourRulesOpen => 'Abrir el reglamento';

  @override
  String get tourMenuTitle => 'Ajustes y ayuda';

  @override
  String get tourMenuBodyPhone =>
      'El botón Menú reúne pausa, sonido, velocidad, Autojuego y el glosario. Desde allí puedes repetir esta visita.';

  @override
  String get tourMenuBodyDesktop =>
      'Los ajustes están en la barra superior, con el glosario junto al juego de reglas. Menú, arriba a la izquierda, te lleva al menú principal, donde Aprender repite esta visita.';

  @override
  String get tourSkip => 'Omitir visita';

  @override
  String get tourNext => 'Siguiente';

  @override
  String get tourDone => 'Empezar a jugar';

  @override
  String get tableTourLink => 'Visita a la mesa: cómo se juega en la mesa';

  @override
  String get tableTourMenu => 'Cómo funciona la mesa';

  @override
  String tourStepOf(int step, int total) {
    return '$step de $total';
  }

  @override
  String get builderTourPaletteTitle => 'Elige tus fichas';

  @override
  String get builderTourPaletteBody =>
      'Toca una ficha para añadirla a la parte de la mesa que estás rellenando. El número pequeño bajo cada ficha es cuántas copias quedan; una ficha sin copias se atenúa, así que la mesa nunca tiene más de cuatro de ninguna.';

  @override
  String get builderTourContentsTitle => 'Lo que has colocado';

  @override
  String get builderTourContentsBody =>
      'Aquí se listan las fichas de la parte seleccionada de la mesa. Toca una para quitarla.';

  @override
  String get builderTourChipsTitle => 'Elige qué rellenar';

  @override
  String get builderTourChipsBody =>
      'Estas etiquetas eligen dónde va la siguiente ficha: tu mano, la ficha ofrecida, el dora o las flores, y los descartes y llamadas de cada jugador. Tu mano está seleccionada al principio.';

  @override
  String get builderTourTableTitle => 'La mesa te sigue';

  @override
  String get builderTourTableBody =>
      'Todo lo que colocas aparece en la mesa. También puedes tocar una zona de descartes, una zona de llamadas o el dora en la propia mesa para empezar a rellenarla.';

  @override
  String get builderTourStatusTitle => '¿Está lista la mesa?';

  @override
  String get builderTourStatusBody =>
      'Esta línea dice qué necesita la mesa a continuación. Con 13 fichas se lee una llamada, con una 14.ª ficha se lee un descarte, y 14 fichas que forman una mano completa se puntúan como victoria.';

  @override
  String get builderTourGuideTitle => 'La lectura de TileSensor';

  @override
  String get builderTourGuideBody =>
      'El panel de la guía lee tu mesa: ordena cada descarte o puntúa una mano ganadora. Se actualiza cada vez que añades o quitas una ficha.';

  @override
  String get builderTourSample => 'Probar una mano de ejemplo';

  @override
  String get builderTourMenuTitle => 'Configuración de la mesa';

  @override
  String get builderTourMenuBody =>
      'Menú tiene Aleatorio y Borrar, el reglamento, el recuento del muro, honba y varillas, la ronda y el viento del asiento, y el dial de Reglas para cambiar entre riichi, sanma, Hong Kong, taiwanés, MCR, Sichuan y Fuzhou. Desde allí puedes repetir esta visita.';

  @override
  String get builderTourDone => 'Empezar a construir';

  @override
  String get builderTourMenuLink => 'Cómo funciona el constructor';

  @override
  String get rulesTileTooltip =>
      'Elige con qué reglas de mahjong jugar: Riichi, Sanma, Hong Kong, Taiwanés, MCR, Sichuan o Fuzhou.';

  @override
  String get rulesRead => 'Leer reglas';

  @override
  String get rulesSearchHint => 'Buscar reglas';

  @override
  String get rulesClearSearch => 'Borrar búsqueda';

  @override
  String get rulesNoMatch =>
      'Ninguna regla coincide con tu búsqueda. Prueba con otra palabra.';

  @override
  String get rulesSummaryNotice =>
      'Guía rápida de las reglas de TileSense, con todos los patrones de puntuación que cuenta la aplicación. La referencia externa es la fuente que siguen estas reglas.';

  @override
  String get rulesReferenceFailed =>
      'No se pudo abrir la referencia. Inténtalo de nuevo.';

  @override
  String get mcrFanBigFourWinds => 'Cuatro grandes vientos';

  @override
  String get mcrFanBigThreeDragons => 'Tres grandes dragones';

  @override
  String get mcrFanAllGreen => 'Todo verde';

  @override
  String get mcrFanNineGates => 'Nueve puertas';

  @override
  String get mcrFanFourKongs => 'Cuatro kongs';

  @override
  String get mcrFanSevenShiftedPairs => 'Siete pares desplazados';

  @override
  String get mcrFanThirteenOrphans => 'Trece huérfanos';

  @override
  String get mcrFanAllTerminals => 'Todos terminales';

  @override
  String get mcrFanLittleFourWinds => 'Cuatro vientos menores';

  @override
  String get mcrFanLittleThreeDragons => 'Tres dragones menores';

  @override
  String get mcrFanAllHonors => 'Todos honores';

  @override
  String get mcrFanFourConcealedPungs => 'Cuatro pungs ocultos';

  @override
  String get mcrFanPureTerminalChows => 'Chows terminales puros';

  @override
  String get mcrFanQuadrupleChow => 'Chow cuádruple';

  @override
  String get mcrFanFourPureShiftedPungs => 'Cuatro pungs puros desplazados';

  @override
  String get mcrFanFourShiftedChows => 'Cuatro chows desplazados';

  @override
  String get mcrFanThreeKongs => 'Tres kongs';

  @override
  String get mcrFanAllTerminalsAndHonors => 'Todos terminales y honores';

  @override
  String get mcrFanSevenPairs => 'Siete pares';

  @override
  String get mcrFanGreaterHonorsAndKnittedTiles =>
      'Honores mayores y fichas entrelazadas';

  @override
  String get mcrFanAllEvenPungs => 'Todos pungs pares';

  @override
  String get mcrFanFullFlush => 'Un solo palo';

  @override
  String get mcrFanPureTripleChow => 'Chow triple puro';

  @override
  String get mcrFanPureShiftedPungs => 'Pungs puros desplazados';

  @override
  String get mcrFanUpperTiles => 'Fichas altas';

  @override
  String get mcrFanMiddleTiles => 'Fichas medias';

  @override
  String get mcrFanLowerTiles => 'Fichas bajas';

  @override
  String get mcrFanPureStraight => 'Escalera pura';

  @override
  String get mcrFanThreeSuitedTerminalChows => 'Chows terminales de tres palos';

  @override
  String get mcrFanPureShiftedChows => 'Chows puros desplazados';

  @override
  String get mcrFanAllFives => 'Todos cincos';

  @override
  String get mcrFanTriplePung => 'Pung triple';

  @override
  String get mcrFanThreeConcealedPungs => 'Tres pungs ocultos';

  @override
  String get mcrFanLesserHonorsAndKnittedTiles =>
      'Honores menores y fichas entrelazadas';

  @override
  String get mcrFanKnittedStraight => 'Escalera entrelazada';

  @override
  String get mcrFanUpperFour => 'Cuatro altas';

  @override
  String get mcrFanLowerFour => 'Cuatro bajas';

  @override
  String get mcrFanBigThreeWinds => 'Tres grandes vientos';

  @override
  String get mcrFanMixedStraight => 'Escalera mixta';

  @override
  String get mcrFanReversibleTiles => 'Fichas reversibles';

  @override
  String get mcrFanMixedTripleChow => 'Chow triple mixto';

  @override
  String get mcrFanMixedShiftedPungs => 'Pungs mixtos desplazados';

  @override
  String get mcrFanChickenHand => 'Mano pollo';

  @override
  String get mcrFanLastTileDraw => 'Última ficha robada';

  @override
  String get mcrFanLastTileClaim => 'Última ficha reclamada';

  @override
  String get mcrFanOutWithReplacementTile => 'Victoria con ficha de reemplazo';

  @override
  String get mcrFanRobbingTheKong => 'Robo del kong';

  @override
  String get mcrFanTwoConcealedKongs => 'Dos kongs ocultos';

  @override
  String get mcrFanAllPungs => 'Todos pungs';

  @override
  String get mcrFanHalfFlush => 'Medio palo';

  @override
  String get mcrFanMixedShiftedChows => 'Chows mixtos desplazados';

  @override
  String get mcrFanAllTypes => 'Todos los tipos';

  @override
  String get mcrFanMeldedHand => 'Mano abierta';

  @override
  String get mcrFanTwoDragonPungs => 'Dos pungs de dragón';

  @override
  String get mcrFanOutsideHand => 'Mano exterior';

  @override
  String get mcrFanFullyConcealed => 'Totalmente oculta';

  @override
  String get mcrFanTwoMeldedKongs => 'Dos kongs abiertos';

  @override
  String get mcrFanLastTile => 'Última ficha';

  @override
  String get mcrFanDragonPung => 'Pung de dragón';

  @override
  String get mcrFanPrevalentWind => 'Viento predominante';

  @override
  String get mcrFanSeatWind => 'Viento del asiento';

  @override
  String get mcrFanConcealedHand => 'Mano oculta';

  @override
  String get mcrFanAllChows => 'Todos chows';

  @override
  String get mcrFanTileHog => 'Acaparador de fichas';

  @override
  String get mcrFanDoublePung => 'Pung doble';

  @override
  String get mcrFanTwoConcealedPungs => 'Dos pungs ocultos';

  @override
  String get mcrFanConcealedKong => 'Kong oculto';

  @override
  String get mcrFanAllSimples => 'Todo simples';

  @override
  String get mcrFanPureDoubleChow => 'Chow doble puro';

  @override
  String get mcrFanMixedDoubleChow => 'Chow doble mixto';

  @override
  String get mcrFanShortStraight => 'Escalera corta';

  @override
  String get mcrFanTwoTerminalChows => 'Dos chows terminales';

  @override
  String get mcrFanPungOfTerminalsOrHonors => 'Pung de terminales u honores';

  @override
  String get mcrFanMeldedKong => 'Kong abierto';

  @override
  String get mcrFanOneVoidedSuit => 'Un palo vacío';

  @override
  String get mcrFanNoHonors => 'Sin honores';

  @override
  String get mcrFanEdgeWait => 'Espera de borde';

  @override
  String get mcrFanClosedWait => 'Espera cerrada';

  @override
  String get mcrFanSingleWait => 'Espera única';

  @override
  String get mcrFanSelfDrawn => 'Robo propio';

  @override
  String get mcrFanFlowerTiles => 'Fichas de flor';

  @override
  String get mcrFanMeldedAndConcealedKongs => 'Kongs abiertos y ocultos';

  @override
  String get rulesetFuzhou => 'Fuzhou';

  @override
  String get rulesetSubtitleFuzhou => '16 fichas, ficha Oro comodín';

  @override
  String get fzBasePoints => 'Puntos base';

  @override
  String get fzFlowerPoints => 'Puntos de flores';

  @override
  String get fzFullBloom => 'Floración completa';

  @override
  String get fzGoldPoints => 'Puntos de oro';

  @override
  String get fzDealerContinuation => 'Continuación del dealer';

  @override
  String get fzOpenKong => 'Kong abierto';

  @override
  String get fzConcealedKong => 'Kong oculto';

  @override
  String get fzDoubled => 'Doblado';

  @override
  String get fzAllSequences => 'Todas escaleras';

  @override
  String get fzOneFlower => 'Una flor';

  @override
  String get fzGoldenPair => 'Par dorado';

  @override
  String get fzThreeGoldKnockdown => 'Derribo de tres oros';

  @override
  String get fzGoldenDragon => 'Dragón dorado';

  @override
  String get fzRobbingTheGold => 'Robo del oro';

  @override
  String get fzBlessingOfHeaven => 'Bendición del Cielo';

  @override
  String get fzBlessingOfEarth => 'Bendición de la Tierra';

  @override
  String get fzGold => 'Oro';

  @override
  String get fzGoldTooltip =>
      'Oro: cada ficha de este tipo es comodín y puede sustituir a cualquier ficha de tu mano. No se puede hacer chow, pung ni kong con ella, y si descartas una solo puedes ganar por robo propio.';

  @override
  String get fzGoldFlower => 'Oro: las otras siete flores y estaciones';

  @override
  String get glossaryUnitPoints => 'Puntos';

  @override
  String get glossaryTermGold => 'Oro';

  @override
  String get glossaryDefGold =>
      'Un tipo de ficha, volteado por el dealer tras reponer las flores, es comodín: sus fichas sustituyen a cualquier ficha de tu mano y cada una puntúa un punto. No se puede hacer chow, pung ni kong con ellas, y un asiento que descarta una solo puede ganar por robo propio.';

  @override
  String get glossaryDefFlowersFuzhou =>
      'Cada viento, dragón, flor y estación es una flor. Cuando robas una, la muestras y tomas una de reemplazo del muro. Cada una puntúa un punto, y un juego completo de cuatro puntúa más.';

  @override
  String get playStart => 'Jugar';

  @override
  String get playPass => 'Pasar';

  @override
  String get playRiichi => 'Riichi';

  @override
  String get playKita => 'Kita';

  @override
  String get playPlayOn => 'Seguir';

  @override
  String get playReset => 'Reiniciar';

  @override
  String get playEditHand => 'Editar mano';

  @override
  String get playNewWall => 'Muro nuevo';

  @override
  String get playSameWall => 'Mismo muro';

  @override
  String get playAbort => 'Abortar (9 tipos)';

  @override
  String playStatusTurn(int count) {
    return 'Tu turno: toca una ficha para descartarla. Quedan $count en el muro.';
  }

  @override
  String get playStatusRiichi => 'Riichi: toca la ficha para descartar.';

  @override
  String playStatusCall(String seat, String tile) {
    return '$seat descartó $tile: haz la llamada, o pasa.';
  }

  @override
  String get playStatusFlower =>
      'Una flor completó tu mano: gana, o sigue jugando.';

  @override
  String playStatusWaiting(String seat) {
    return 'Esperando a $seat…';
  }

  @override
  String playStatusYouWin(String result) {
    return '¡Ganas! $result';
  }

  @override
  String playStatusWon(String seat, String result) {
    return '$seat ganó: $result';
  }
}
