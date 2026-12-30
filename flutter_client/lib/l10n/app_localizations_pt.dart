// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'TileSense';

  @override
  String get languageTooltip => 'Idioma';

  @override
  String get rulesetRiichi => 'Riichi';

  @override
  String get rulesetHongKong => 'Hong Kong';

  @override
  String get rulesetTaiwanese => 'Taiwanês';

  @override
  String get windEast => 'Leste';

  @override
  String get windSouth => 'Sul';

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
  String get callRonHongKong => 'Vencer';

  @override
  String get callRonTaiwanese => 'Hu';

  @override
  String get callTsumoRiichi => 'Tsumo';

  @override
  String get callTsumoHongKong => 'Compra própria';

  @override
  String get callTsumoTaiwanese => 'Compra própria';

  @override
  String get hanchanCaveatRiichi =>
      'Isso considera que a vez de dealer passa a cada mão. Pelas regras padrão de riichi, um dealer que vence, ou que está em tenpai num empate por esgotamento, mantém a vez e a mão se repete — então qualquer uma das durações pode se estender.';

  @override
  String get hanchanCaveatChinese =>
      'Isso considera que a vez de dealer passa a cada mão. Um dealer que vence, ou qualquer empate por esgotamento, mantém a vez e a mão se repete — então qualquer uma das durações pode se estender.';

  @override
  String get zoomOut => 'Diminuir zoom  (Ctrl/Cmd -)';

  @override
  String get zoomIn => 'Aumentar zoom  (Ctrl/Cmd +)';

  @override
  String get zoomReset => 'Restaurar zoom  (Ctrl/Cmd 0)';

  @override
  String get installTitle => 'Instalar o TileSense';

  @override
  String get installBody =>
      'Este navegador não consegue entrar em tela cheia a partir de uma página web. Instale o TileSense como aplicativo web e ele abrirá em tela cheia, sem as barras do navegador:\n\n• iPhone / iPad: toque em Compartilhar e depois em \"Adicionar à Tela de Início\"\n• Chrome / Edge: use o ícone de instalação na barra de endereços, ou menu > \"Instalar aplicativo\"';

  @override
  String get gotIt => 'Entendi';

  @override
  String get fullscreenExit => 'Sair da tela cheia';

  @override
  String get fullscreenTooltip =>
      'Tela cheia. Para a melhor experiência, instale o TileSense como aplicativo web (menu do navegador > Instalar / Adicionar à Tela de Início).';

  @override
  String get fullscreen => 'Tela cheia';

  @override
  String get updateAvailableTitle => 'Atualização disponível';

  @override
  String get updateAvailableBody =>
      'Uma versão mais recente do TileSense está pronta. Atualize agora para obtê-la.';

  @override
  String get updateNow => 'Atualizar agora';

  @override
  String get upToDateTitle => 'Você está em dia';

  @override
  String get upToDateBody =>
      'Esta é a versão mais recente. Atualize mesmo assim para baixar todos os arquivos novamente.';

  @override
  String get refreshAnyway => 'Atualizar mesmo assim';

  @override
  String get refreshTitle => 'Atualizar o TileSense';

  @override
  String get refreshUnknownBody =>
      'Não foi possível saber se existe uma versão mais recente. Atualize para baixar os arquivos mais recentes.';

  @override
  String get refresh => 'Atualizar';

  @override
  String get notNow => 'Agora não';

  @override
  String get updateTooltip =>
      'Verificar se há uma versão mais recente e atualizar o aplicativo';

  @override
  String get working => 'Trabalhando…';

  @override
  String get update => 'Atualizar';

  @override
  String get rotatePrompt =>
      'Gire o dispositivo para a horizontal para jogar o TileSense';

  @override
  String get widenPrompt =>
      'Alargue a janela do navegador para jogar o TileSense';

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
  String get newGameConfirmTitle => 'Iniciar uma nova partida?';

  @override
  String get newGameConfirmBody => 'A partida em andamento será perdida.';

  @override
  String get keepPlaying => 'Continuar jogando';

  @override
  String lengthChangeConfirmTitle(String length) {
    return 'Mudar para $length?';
  }

  @override
  String get lengthChangeConfirm => 'Mudar';

  @override
  String get newGame => 'Nova partida';

  @override
  String get loadingTable => 'Preparando sua mesa…';

  @override
  String get loadingBuilder => 'Carregando o construtor de mãos…';

  @override
  String get loadingMultiplayer => 'Carregando o multijogador…';

  @override
  String get start => 'Iniciar';

  @override
  String get menu => 'Menu';

  @override
  String get menuTooltip =>
      'Menu principal — pausa esta partida; Iniciar a retoma. Mude o estilo lá (uma nova partida) ou abra o Construtor de mão e contexto';

  @override
  String playingRulesTooltip(String rules, String minimum) {
    return 'Jogando com as regras de $rules$minimum.\nPara jogar outro estilo, volte ao menu principal.';
  }

  @override
  String rulesPdf(String rules) {
    return 'Regras de $rules (PDF)';
  }

  @override
  String hanchanOnTooltip(String caveat) {
    return 'Hanchan — rodadas de Leste e Sul (半庄), 8+ mãos.\n$caveat\nToque para apenas Leste (东风战), 4+ mãos.';
  }

  @override
  String eastOnlyTooltipChinese(String caveat) {
    return 'Apenas Leste — a rodada de Leste, 4+ mãos.\n$caveat\nToque para hanchan (半庄): Leste e Sul (半庄), 8+ mãos.';
  }

  @override
  String eastOnlyTooltipRiichi(String caveat) {
    return 'Apenas Leste (东风战/tonpuusen) — a rodada de Leste, 4+ mãos.\n$caveat\nToque para hanchan (半庄): Leste e Sul (半庄), 8+ mãos.';
  }

  @override
  String get hanchan => 'Hanchan';

  @override
  String get eastOnly => 'Apenas Leste';

  @override
  String get botSpeedCaption => 'VELOCIDADE DOS BOTS';

  @override
  String get botSpeedFastTooltip =>
      'Os bots e as compras andam em velocidade dupla.\nToque para velocidade normal.';

  @override
  String get botSpeedNormalTooltip =>
      'Os bots e as compras andam em velocidade normal.\nToque para velocidade dupla.';

  @override
  String get algorithmCaption => 'ALGORITMO';

  @override
  String get mortalBot => 'Modelo';

  @override
  String algorithmTooltip(String style, String focus, String strategy) {
    return 'Guia do TileSense, jogando $style · $focus · $strategy.\nAjustado para você durante a partida: Agressivo · Velocidade · Pontos no início para abrir vantagem; Equilibrado · Velocidade · Colocação nas duas últimas mãos para proteger ou subir na classificação.';
  }

  @override
  String get autoPlayCaption => 'AUTOJOGO';

  @override
  String get autoPlayOnTooltip =>
      'O Autojogo está ligado — o TileSensor joga seu assento pelo guia: pontos no início, colocação nas duas últimas mãos.\nToque para reassumir seu assento.';

  @override
  String get autoPlayOffTooltip =>
      'O Autojogo está desligado — você joga seu assento.\nToque para o TileSensor jogá-lo pelo guia.';

  @override
  String get on => 'Ligado';

  @override
  String get off => 'Desligado';

  @override
  String get alsoOnAppStore => 'Também disponível na App Store';

  @override
  String get faceOpponentTiles => 'Virar as peças dos oponentes para mim';

  @override
  String get soundCaption => 'SOM';

  @override
  String get soundOnTooltip => 'Som ligado — toque para silenciar';

  @override
  String get soundOffTooltip => 'Som desligado — toque para ativar';

  @override
  String get resumeCaption => 'RETOMAR';

  @override
  String get pauseCaption => 'PAUSAR';

  @override
  String get resume => 'Retomar';

  @override
  String get pause => 'Pausar';

  @override
  String get newCaption => 'NOVA';

  @override
  String get pausedOverlay => 'PAUSADO\ntoque, ou pressione Esc, para retomar';

  @override
  String get rulesetSubtitleRiichi => 'yaku, dora, riichi';

  @override
  String get rulesetSubtitleHongKong => 'mínimo de 0–3 faan';

  @override
  String get rulesetSubtitleTaiwanese => '16 peças, mínimo de 1–5 tai';

  @override
  String welcomeTagline(String rules) {
    return 'Aprimore suas decisões no Mahjong $rules\ncom um guia que vê só o que você vê.';
  }

  @override
  String get singlePlayer => 'Um jogador';

  @override
  String get singlePlayerSubtitle => 'Inclui o guia do TileSense';

  @override
  String get playOnline => 'Jogar online';

  @override
  String get builder => 'Construtor de mãos';

  @override
  String get builderSubtitle => 'Peça ao guia do TileSense para pontuá-la';

  @override
  String rejoinOnline(String code) {
    return 'Voltar ao seu jogo online · Sala $code';
  }

  @override
  String get viewOnGitHub => 'Ver no GitHub';

  @override
  String get mobilePrivacyPolicy =>
      'Política de privacidade para dispositivos móveis';

  @override
  String get rateApp => 'Avaliar o TileSense';

  @override
  String get sendFeedback => 'Enviar feedback';

  @override
  String get builtWithFlutter => 'Feito com Flutter';

  @override
  String get seatYou => 'Você';

  @override
  String get seatRight => 'Direita';

  @override
  String get seatAcross => 'Em frente';

  @override
  String get seatLeft => 'Esquerda';

  @override
  String get youStartAs => 'Você começa como';

  @override
  String get style => 'Estilo';

  @override
  String get gameLength => 'Duração da partida';

  @override
  String get lengthHanchan => '半庄 Hanchan';

  @override
  String get lengthEastOnly => '东风战 Apenas Leste';

  @override
  String get minFaan => 'Faan mín.';

  @override
  String get minFaanTooltip =>
      'O mínimo de faan de que uma mão precisa para vencer.\n0 permite que qualquer mão completa, até uma mão galinha, vença.';

  @override
  String get minTai => 'Tai mín.';

  @override
  String get minTaiTooltip =>
      'O mínimo de tai de que uma mão precisa para vencer.\n5 é a regra da folha do clube de San Diego; 1 e 3 são mínimos caseiros comuns.';

  @override
  String get chooseCharacters => 'ESCOLHA SEUS PERSONAGENS';

  @override
  String get dealerNoteYou => 'O Leste dá as cartas primeiro — é você.';

  @override
  String dealerNoteOther(String seat) {
    return 'O Leste dá as cartas primeiro — é $seat.';
  }

  @override
  String get randomizeCharacters => 'Sortear personagens e assentos';

  @override
  String get sound => 'Som';

  @override
  String get back => 'Voltar';

  @override
  String get backToMainMenu => 'Voltar ao menu principal';

  @override
  String get done => 'Concluir';

  @override
  String get mainMenu => 'Menu principal';

  @override
  String get rules => 'Regras';

  @override
  String get soundOn => 'Som ligado';

  @override
  String get soundOff => 'Som desligado';

  @override
  String get bots2x => 'Bots 2x';

  @override
  String get bots1x => 'Bots 1x';

  @override
  String get autoPlayOn => 'Autojogo ligado';

  @override
  String get autoPlayOff => 'Autojogo desligado';

  @override
  String get algorithm => 'Algoritmo';

  @override
  String get pausedCaps => 'PAUSADO';

  @override
  String get menuCaps => 'MENU';

  @override
  String get loadFailed =>
      'Não foi possível terminar de carregar. Tente novamente.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get clientIdTitle => 'Seu ID de cliente';

  @override
  String get clientIdShort => 'ID';

  @override
  String get clientIdHelp => 'Inclua-o se relatar um problema.';

  @override
  String get close => 'Fechar';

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
    return 'Jogando com as regras de $rules$minimum.';
  }

  @override
  String badgeMinimum(String min) {
    return ', mínimo de $min';
  }

  @override
  String get yakuRiichi => 'Riichi';

  @override
  String get yakuDoubleRiichi => 'Riichi duplo';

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
  String get yakuRoundWind => 'Vento da rodada';

  @override
  String get yakuSeatWind => 'Vento do assento';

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
  String get faanAllFlowers => 'Todas as flores';

  @override
  String get faanAllSeasons => 'Todas as estações';

  @override
  String get faanAllHonours => 'Todos honras';

  @override
  String get faanAllSequences => 'Todas sequências';

  @override
  String get faanAllTerminals => 'Todos terminais';

  @override
  String get faanAllTriplets => 'Todas trincas';

  @override
  String get faanAllQuadruplets => 'Todas quadras';

  @override
  String get faanAllQuadrupletsUpgrade => 'Todas quadras (melhoria)';

  @override
  String get faanAllConcealedTriplets => 'Todas trincas ocultas';

  @override
  String get faanAllConcealedTripletsUpgrade =>
      'Todas trincas ocultas (melhoria)';

  @override
  String get faanBigFourWinds => 'Quatro grandes ventos';

  @override
  String get faanBigThreeDragons => 'Três grandes dragões';

  @override
  String get faanBlessingOfEarth => 'Bênção da Terra';

  @override
  String get faanBlessingOfHeaven => 'Bênção do Céu';

  @override
  String get faanBlessingOfMan => 'Bênção do Homem';

  @override
  String get faanChickenHand => 'Mão galinha';

  @override
  String get faanConcealedHand => 'Mão oculta';

  @override
  String get faanDoubleKongReplacement => 'Reposição de kong duplo';

  @override
  String get faanFullFlush => 'Naipe único completo';

  @override
  String get faanMixedFlush => 'Naipe único com honras';

  @override
  String get faanMixedTerminals => 'Terminais mistos';

  @override
  String get faanMoonUnderTheSea => 'Lua sob o mar';

  @override
  String get faanNineGates => 'Nove portões';

  @override
  String get faanNoFlowersOrSeasons => 'Sem flores nem estações';

  @override
  String get faanRobbingTheKong => 'Roubo do kong';

  @override
  String get faanRoundWind => 'Vento da rodada';

  @override
  String get faanSeatWind => 'Vento do assento';

  @override
  String get faanSelfPick => 'Compra própria';

  @override
  String get faanSevenPairs => 'Sete pares';

  @override
  String get faanSmallFourWinds => 'Quatro pequenos ventos';

  @override
  String get faanSmallThreeDragons => 'Três pequenos dragões';

  @override
  String get faanThirteenOrphans => 'Treze órfãos';

  @override
  String get faanWinByKongReplacement => 'Vitória por reposição de kong';

  @override
  String get faanSevenFlowers => 'Sete flores';

  @override
  String get faanEightFlowers => 'Oito flores';

  @override
  String get taiAllChowsWithFlowersOrHonors =>
      'Todos chows com flores ou honras';

  @override
  String get taiAllChows => 'Todos chows';

  @override
  String get taiAllPungs => 'Todos pungs';

  @override
  String get taiAllFlowers => 'Todas as flores';

  @override
  String get taiBigFourWinds => 'Quatro grandes ventos';

  @override
  String get taiBigThreeDragons => 'Três grandes dragões';

  @override
  String get taiBigThreeWinds => 'Três grandes ventos';

  @override
  String get taiBlessingsOfEarth => 'Bênção da Terra';

  @override
  String get taiBlessingsOfHeaven => 'Bênção do Céu';

  @override
  String get taiClosedWait => 'Espera fechada';

  @override
  String get taiConcealedHand => 'Mão oculta';

  @override
  String get taiConcealedKong => 'Kong oculto';

  @override
  String get taiFiveConcealedPungs => 'Cinco pungs ocultos';

  @override
  String get taiFourConcealedPungs => 'Quatro pungs ocultos';

  @override
  String get taiThreeConcealedPungs => 'Três pungs ocultos';

  @override
  String get taiTwoConcealedPungs => 'Dois pungs ocultos';

  @override
  String get taiFlowerTile => 'Peça de flor';

  @override
  String get taiFullyConcealedHand => 'Mão totalmente oculta';

  @override
  String get taiFullFlush => 'Naipe único';

  @override
  String get taiHalfFlush => 'Meio naipe';

  @override
  String get taiLastTileDraw => 'Última peça comprada';

  @override
  String get taiLittleFourWinds => 'Quatro ventos menores';

  @override
  String get taiLittleThreeDragons => 'Três dragões menores';

  @override
  String get taiLittleThreeWinds => 'Três ventos menores';

  @override
  String get taiMeldedHand => 'Mão aberta';

  @override
  String get taiMeldedKong => 'Kong aberto';

  @override
  String get taiNoFlowerOrHonorTiles => 'Sem flores nem honras';

  @override
  String get taiNoFlowerTiles => 'Sem flores';

  @override
  String get taiNoHonors => 'Sem honras';

  @override
  String get taiPureStraight => 'Sequência pura';

  @override
  String get taiRobbingTheKong => 'Roubo do kong';

  @override
  String get taiSelfDrawn => 'Compra própria';

  @override
  String get taiSevenPairsAndAPung => 'Sete pares e um pung';

  @override
  String get taiSingleWait => 'Espera única';

  @override
  String get taiValueHonor => 'Honra de valor';

  @override
  String get taiWinWithin5Discards => 'Vencer em 5 descartes';

  @override
  String get taiWinWithin5To10Discards => 'Vencer entre 5 e 10 descartes';

  @override
  String get resultKyuushuKyuuhaiNineTerminalsHonors =>
      'Kyuushu Kyuuhai — nove terminais/honras';

  @override
  String get resultExhaustiveDraw => 'Empate por esgotamento';

  @override
  String scorePaidTo(String player) {
    return 'Pago a $player';
  }

  @override
  String get scoreHandValue => 'Valor da mão';

  @override
  String get scoreHonbaPayout => 'Pagamento de honba';

  @override
  String get scoreRiichiStickPayout => 'Pagamento de varetas de riichi';

  @override
  String get resultNagashiMangan => 'Nagashi Mangan';

  @override
  String get nagashiSettlement =>
      'Os pagamentos de mangan substituem os de tenpai. Sem bônus de honba; as varetas de riichi passam para a próxima mão.';

  @override
  String get resultMultipleWins => 'Vitórias múltiplas';

  @override
  String get resultRobbingAKong => 'Roubo de um kong';

  @override
  String get resultWinOnDiscard => 'Vitória por descarte';

  @override
  String get resultMultipleRon => 'Ron múltiplo';

  @override
  String get resultChankan => 'Chankan';

  @override
  String get resultRon => 'Ron';

  @override
  String get resultSelfDraw => 'Compra própria';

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
  String get limit13FaanCap => 'Teto de 13+ faan';

  @override
  String get tileTon => 'Leste';

  @override
  String get tileNan => 'Sul';

  @override
  String get tileShaa => 'Oeste';

  @override
  String get tilePei => 'Norte';

  @override
  String get tileHaku => 'Dragão branco';

  @override
  String get tileHatsu => 'Dragão verde';

  @override
  String get tileChun => 'Dragão vermelho';

  @override
  String get tilePlum => 'Ameixeira';

  @override
  String get tileOrchid => 'Orquídea';

  @override
  String get tileChrysanthemum => 'Crisântemo';

  @override
  String get tileBamboo => 'Flor de bambu';

  @override
  String get tileSpring => 'Primavera';

  @override
  String get tileSummer => 'Verão';

  @override
  String get tileAutumn => 'Outono';

  @override
  String get tileWinter => 'Inverno';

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
  String get noCalls => 'chamadas';

  @override
  String get autoPlaySeatTooltip =>
      'Autojogo — o TileSensor está jogando seu assento';

  @override
  String get furiten => 'FURITEN';

  @override
  String get noYaku => 'SEM YAKU';

  @override
  String underFaan(int n) {
    return 'ABAIXO DE $n FAAN';
  }

  @override
  String underTai(int n) {
    return 'ABAIXO DE $n TAI';
  }

  @override
  String underFan(int n) {
    return 'ABAIXO DE $n FAN';
  }

  @override
  String get noWin => 'SEM VITÓRIA';

  @override
  String get minimumRonOnlyTooltip =>
      'Ron indisponível: nenhuma espera atinge o mínimo com um descarte, mas uma compra própria ainda pode vencer';

  @override
  String get minimumDeadTooltip =>
      'Nenhuma espera atinge o mínimo, nem por compra própria, então esta mão não pode vencer como está';

  @override
  String secondsShort(int n) {
    return '$n s';
  }

  @override
  String statusWall(int n) {
    return 'Muralha $n';
  }

  @override
  String statusDealerRepeat(int n) {
    return 'Dealer repete $n';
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
    return '$name (você)';
  }

  @override
  String seatLabelBot(String name) {
    return '$name (bot)';
  }

  @override
  String get seatBot => 'Bot';

  @override
  String seatNumber(int n) {
    return 'Assento $n';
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
    return '$tiles Bambus';
  }

  @override
  String tilePin(int n) {
    return '$n Círculos';
  }

  @override
  String tileSou(int n) {
    return '$n Bambus';
  }

  @override
  String get undoPass => 'Passar';

  @override
  String get undoContinueDrawing => 'Continuar comprando';

  @override
  String undoRiichi(String tile) {
    return 'Riichi $tile';
  }

  @override
  String undoKan(String kan, String tile) {
    return '$kan $tile';
  }

  @override
  String get hideGuide => 'Ocultar guia';

  @override
  String get showGuide => 'Mostrar guia';

  @override
  String get hideGuideFooter => 'Toque para ocultar meu guia.';

  @override
  String get showGuideFooter => 'Toque para mostrar meu guia.';

  @override
  String get sortCaption => 'ORDEM';

  @override
  String get sortOff => 'Desl.';

  @override
  String get sortOffTooltip =>
      'Ordem: Desl. — sua própria ordem.\nSegure uma peça e arraste para movê-la. Toque para Mão (ordem das peças).';

  @override
  String get sortHand => 'Mão';

  @override
  String get sortHandTooltip =>
      'Ordem: Mão — peças em ordem, com a peça comprada à parte, à direita.\nToque para Mão+compra, ou arraste uma peça para começar sua própria ordem.';

  @override
  String get sortHandDraw => 'Mão+compra';

  @override
  String get sortHandDrawTooltip =>
      'Ordem: Mão+compra — a peça comprada é ordenada direto na sua mão.\nToque para fixar esta ordem (Desl.), ou arraste uma peça para começar a sua.';

  @override
  String get discardCaption => 'DESCARTE';

  @override
  String get discardSingle => 'Simples';

  @override
  String get discardDouble => 'Duplo';

  @override
  String get discardSingleTooltip =>
      'Descarte: toque simples — tocar numa peça a descarta.\nToque para primeiro levantar uma peça e tocar de novo para descartar.';

  @override
  String get discardDoubleTooltip =>
      'Descarte: toque duplo — o primeiro toque levanta uma peça e o segundo a descarta.\nToque para descartar com um único toque.';

  @override
  String get autoWinCaption => 'AUTOVITÓRIA';

  @override
  String get autoWinOnTooltip =>
      'Autovitória: ligada — ron e tsumo são declarados por você assim que puder vencer.\nToque para decidir você mesmo.';

  @override
  String get autoWinOffTooltip =>
      'Autovitória: desligada — pressione você mesmo o botão de vitória.\nToque para declarar ron/tsumo automaticamente.';

  @override
  String get autoPassCaption => 'AUTOPASSAR';

  @override
  String get autoPassOnTooltip =>
      'Autopassar: ligado — chi, pon e kan sobre descartes dos outros são passados por você. O ron continua sendo seu.\nToque para decidir as chamadas você mesmo.';

  @override
  String get autoPassOffTooltip =>
      'Autopassar: desligado — você é consultado em cada chamada.\nToque para passar chi, pon e kan automaticamente.';

  @override
  String declareRiichiDiscard(String tile) {
    return 'Declarar riichi e descartar $tile';
  }

  @override
  String justDiscard(String tile) {
    return 'Apenas descartar $tile';
  }

  @override
  String get flowerWin => 'VITÓRIA DE FLORES';

  @override
  String get continueDrawing => 'CONTINUAR COMPRANDO';

  @override
  String get passCaps => 'PASSAR';

  @override
  String get kyuushuKyuuhai => 'KYUUSHU KYUUHAI';

  @override
  String get riichiAvailable => 'Riichi disponível';

  @override
  String get riichiAvailableRecommended => 'Riichi disponível — recomendado';

  @override
  String get undoTooltip =>
      'Desfaça sua última jogada nesta mão e tudo o que veio depois.\nPressione de novo para continuar voltando. (Ctrl/Cmd+Z)';

  @override
  String get takeBack => 'Desfazer  ';

  @override
  String get scoreNewGame => 'Nova partida';

  @override
  String get scoreNext => 'Próximo vencedor';

  @override
  String scoreContinueLocked(int n) {
    return 'Continuar ($n)';
  }

  @override
  String get scoreReady => 'Pronto';

  @override
  String get scoreWaiting => 'Aguardando os outros jogadores';

  @override
  String scoreHoldRemaining(int n) {
    return 'Mesa pausada · até $n s restantes';
  }

  @override
  String get resultFourWinds => 'Quatro ventos · empate abortivo';

  @override
  String scoreDealerRepeat(String wind, int hand, int honba) {
    return 'O dealer venceu · $wind $hand se repete · $honba honba';
  }

  @override
  String get scoreContinue => 'Continuar';

  @override
  String get autoContinuePaused => 'Continuação automática pausada';

  @override
  String get autoContinueHeld =>
      'Continuação automática retida — partida pausada';

  @override
  String autoContinueIn(int n) {
    return 'Continuação automática em $n s';
  }

  @override
  String get showPanel => 'Mostrar painel';

  @override
  String get seeThroughPanel => 'Painel transparente';

  @override
  String get flowersSeasons => 'Flores / estações';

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
    return '$n ponto';
  }

  @override
  String scorePointMany(int n) {
    return '$n pontos';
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
  String get wallExhaustedNoPayments => 'Muralha esgotada — sem pagamentos';

  @override
  String get allNoten => 'Todos os jogadores em noten';

  @override
  String get tenpaiRevealed => 'Mãos em tenpai reveladas';

  @override
  String get waits => 'esperas';

  @override
  String get backToMenu => 'Voltar ao menu';

  @override
  String get cantReachServer =>
      'Não foi possível conectar ao servidor multijogador — tentando novamente…';

  @override
  String get noGuideOnline =>
      'O multijogador não tem o guia do TileSense — jogue sozinho para usá-lo.';

  @override
  String get yourName => 'Seu nome';

  @override
  String get yourNameHelper =>
      'Por padrão, seu personagem — edite para usar o seu';

  @override
  String get createARoom => 'Criar uma sala';

  @override
  String get createRoomButton => 'Criar sala';

  @override
  String get joinARoom => 'Entrar em uma sala';

  @override
  String get roomCode => 'Código da sala';

  @override
  String get join => 'Entrar';

  @override
  String get chooseYourCharacter => 'Escolha seu personagem';

  @override
  String get pace => 'Ritmo';

  @override
  String get paceFast => 'Rápido';

  @override
  String get paceStandard => 'Padrão';

  @override
  String get paceRelaxed => 'Relaxado';

  @override
  String paceCaption(int turn, int call) {
    return '$turn s por turno · $call s para chamar';
  }

  @override
  String get minimumFaanToWin => 'Faan mínimos para vencer';

  @override
  String get minimumTaiToWin => 'Tai mínimos para vencer';

  @override
  String get roomCodeShare =>
      'Código da sala — compartilhe com os outros jogadores';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get roomCodeCopied => 'Código da sala copiado';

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
  String get roomEastOnly => 'apenas Leste';

  @override
  String roomClocks(int turn, int call) {
    return 'turno $turn s · chamada $call s';
  }

  @override
  String get startGameBots =>
      'Iniciar partida — bots ocupam os assentos vazios';

  @override
  String get waitingForHost => 'Aguardando o anfitrião iniciar…';

  @override
  String get leaveRoomButton => 'Sair da sala';

  @override
  String get emptySeat => 'Assento vazio';

  @override
  String get host => 'ANFITRIÃO';

  @override
  String get rejoiningGame => 'Voltando ao seu jogo…';

  @override
  String gameStillGoing(String code) {
    return 'Seu jogo na sala $code ainda está em andamento.';
  }

  @override
  String get rejoin => 'Voltar';

  @override
  String get leaveGameTitle => 'Sair desta partida?';

  @override
  String get leaveGameBody =>
      'Um bot joga seu assento até você voltar — Voltar fica no menu principal enquanto a partida durar.';

  @override
  String get noPauseOnlineHint =>
      'Partidas online não podem ser pausadas. Escolha Relaxado para ter mais tempo por turno.';

  @override
  String get noPauseOnlineTooltip =>
      'Partidas online não podem ser pausadas. Se precisar se ausentar, um bot cobre seu assento após um tempo limite ou desconexão, e você pode voltar pelo menu principal.';

  @override
  String get smallWindowHint =>
      'A janela é pequena, então a barra de ferramentas está no botão Menu junto à sua mão. Aumente a janela para ver a barra completa.';

  @override
  String get smallWindowHintOnline =>
      'A janela é pequena, então o som, o idioma e seu ID estão no botão Menu junto à sua mão. Aumente a janela para ver a barra completa.';

  @override
  String get stay => 'Ficar';

  @override
  String get leave => 'Sair';

  @override
  String get leaveRoom => 'Sair da sala';

  @override
  String get clientId => 'ID do cliente';

  @override
  String nowBotControlled(String name) {
    return '$name agora é controlado por um bot';
  }

  @override
  String get noGuideOnlineTooltip =>
      'O TileSensor fica fora do multijogador, para que nenhum assento tenha um guia que os outros não têm.\nJogue sozinho para me ter por perto!';

  @override
  String roomLabel(String code) {
    return 'Sala $code';
  }

  @override
  String get connectionLost => 'Conexão perdida — reconectando…';

  @override
  String get backToStart => 'Voltar ao início';

  @override
  String get errorNotSeated => 'você não está sentado nesta sala';

  @override
  String get errorSeatBotControlled => 'este assento é controlado por um bot';

  @override
  String get errorMissingGuestId => 'guestId ausente';

  @override
  String get errorServerFull =>
      'o servidor está cheio, tente novamente em instantes';

  @override
  String get errorMissingRoom => 'roomCode ou guestId ausente';

  @override
  String get errorRoomNotFound => 'sala não encontrada';

  @override
  String get errorRoomStarted => 'essa sala já começou';

  @override
  String get errorRoomFull => 'a sala está cheia';

  @override
  String get errorNotHost => 'só o anfitrião pode iniciar a partida';

  @override
  String get errorRoomGone => 'a sala não existe mais';

  @override
  String get errorUnknownType => 'tipo de mensagem desconhecido';

  @override
  String get errorMalformed => 'mensagem malformada';

  @override
  String get errorBadRequest => 'requisição inválida';

  @override
  String get errorIllegalAction =>
      'Esta jogada não está disponível no seu turno atual.';

  @override
  String get errorNoActionExpected =>
      'Seu turno ou sua janela de chamada já foi encerrada.';

  @override
  String get errorGameEnded => 'Essa partida terminou';

  @override
  String get guideTipTitle => 'GUIA\n';

  @override
  String get guideGreen => 'Peça verde';

  @override
  String get guideGreenBody => 'o descarte recomendado';

  @override
  String get guideYellow => 'Peça amarela';

  @override
  String get guideYellowBody => 'a peça que você acabou de comprar';

  @override
  String get guidePause => 'pausar a partida';

  @override
  String get guideHover =>
      '\nPasse o cursor sobre um título ou um mostrador para ver o que significa.';

  @override
  String get tipAutoTitle => 'AUTOJOGO\n';

  @override
  String get tipAutoBody =>
      'Quem o Autojogo segue no seu assento, e a ordem de quem organiza as linhas abaixo.\n';

  @override
  String get tipAutoChoices =>
      '• TileSense (padrão): o guia; a recomendação dele fica no topo.\n• Modelo: o Modelo joga seu assento, e a jogada preferida dele fica no topo. Qualquer decisão que o Modelo não saiba responder é jogada pelo guia.';

  @override
  String get tipEvTitle => 'EV DO TILESENSE\n';

  @override
  String get tipFinishTitle => 'CHANCE DE CONCLUIR';

  @override
  String get tipFinishBody =>
      'Probabilidade de você vencer antes de a mão terminar. Mais peças vivas e mais compras restantes aumentam a chance.\n';

  @override
  String get tipFinishMore =>
      'passe o cursor sobre Ukeire · toque no número de EV (HMR) para ver o gráfico';

  @override
  String get tipPayoutTitle => 'QUANTO A VITÓRIA PAGA';

  @override
  String get tipPayoutTw =>
      'Um total fixo de pontos, igual de cada pagador, mais um bônus de sequência de dealer. Exato quando você está pronto; antes disso, estimado a partir dos padrões mostrados.\n';

  @override
  String get tipPayoutHk =>
      'Faan como fichas. Exato quando você está pronto; antes disso, estimado a partir dos padrões mostrados.\n';

  @override
  String get tipPayoutRiichi =>
      'Pontos se der certo, mais honba e varetas de riichi. Exato em tenpai; antes, uma estimativa.\n';

  @override
  String get tipPayoutMore => 'toque no número de EV (HMR) para ver o cálculo';

  @override
  String get tipCutTitle => 'O QUE O DESCARTE ARRISCA';

  @override
  String get tipCutChinese =>
      'Perda estimada para um oponente com 3+ combinações expostas. Nenhuma peça é totalmente segura.\n';

  @override
  String get tipCutRiichi =>
      'A vareta de riichi (perdida a menos que você vença). Contra um riichi ativo, também a frequência com que esta peça entrega a vitória e os turnos aos quais ela te compromete.\n';

  @override
  String get tipCutMore => 'passe o cursor sobre Risco e Segurança';

  @override
  String get tipFocusTitle => 'FOCO';

  @override
  String get tipFocusBody =>
      'Velocidade cede parte do pagamento por uma chance maior de concluir. Equilibrado não acrescenta inclinação.\n';

  @override
  String get tipFocusMore => 'passe o cursor sobre FOCO';

  @override
  String get tipFocusPlacementMore =>
      'passe o cursor sobre FOCO · ESTRATÉGIA e Colocação para o restante';

  @override
  String get tipEvHigher =>
      '\nQuanto maior, melhor. Um descarte perigoso e barato pode ficar negativo.';

  @override
  String get tipOrdinaryWide => 'Mais amplo que o normal';

  @override
  String get tipOrdinaryWideBody =>
      'avança mais rápido, mas nunca mais rápido que uma mão comum';

  @override
  String get tipOrdinaryTitle => 'UMA MÃO COMUM TEM';

  @override
  String get tipShantenLabel => 'Shanten';

  @override
  String get tipUkeireLabel => 'Ukeire';

  @override
  String get tipAwayLabel => 'Faltam';

  @override
  String get tipAcceptsLabel => 'Aceita';

  @override
  String get tipOrdinaryNote =>
      '\nMédias, não medianas: o ukeire médio do melhor descarte em cada shanten, medido em partidas solo simuladas por um jogador de eficiência gananciosa (sem defesa nem chamadas).';

  @override
  String get tipSafetyTitle => 'SEGURANÇA\n';

  @override
  String get tipSafetyChinese =>
      'Quão arriscado é descartar uma peça contra um oponente com a mão exposta. Maior = mais seguro.\n';

  @override
  String get tipSafetyRiichi =>
      'Quão segura é uma peça para descartar contra um riichi. 0 = perigosa, 15 = genbutsu.\n';

  @override
  String get tipNeverCertain => 'Nunca certo';

  @override
  String get tipNeverCertainBody =>
      'sem furiten, uma peça que um oponente descartou ainda pode vencer a mão dele';

  @override
  String get tipRatedWhen => 'Avaliado quando';

  @override
  String get tipGenbutsu => 'Genbutsu';

  @override
  String get tipGenbutsuBody =>
      'uma peça que aquele jogador descartou, ou que passou por ele após o riichi, não pode vencer a mão dele';

  @override
  String get tipSuji => 'Suji';

  @override
  String get tipSujiBody =>
      'uma peça a três de distância de uma que ele descartou é mais segura';

  @override
  String get tipRatedRiichi =>
      'alguém está em riichi — caso contrário, a coluna mostra —';

  @override
  String get tipDealInTitle => 'CHANCE DE O DESCARTE ENTREGAR A VITÓRIA';

  @override
  String get tipRating => 'Avaliação';

  @override
  String get tipTile => 'Peça';

  @override
  String get tipDealsIn => 'Entrega a vitória';

  @override
  String get tipRating15 => 'Genbutsu — já descartada por aquele jogador';

  @override
  String get tipRating13 => 'Honra, 1 viva';

  @override
  String get tipRating12 => 'Suji duplo';

  @override
  String get tipRating11 => 'Terminal suji';

  @override
  String get tipRating9 => 'Honra, 2 vivas';

  @override
  String get tipRating8 => 'Peça sem chance';

  @override
  String get tipRating7 => 'Meio suji';

  @override
  String get tipRating6 => 'Suji 2/3/7/8, ou honra com 3 vivas';

  @override
  String get tipRating3 => '2/3/7/8 sem suji';

  @override
  String get tipRating2 => 'Peça do meio sem suji';

  @override
  String get tipHkRating14 => 'Honra, nenhuma sem ver';

  @override
  String get tipHkRating11 => 'Honra, 1 sem ver';

  @override
  String get tipHkRating6 => 'Honra, 2 ou mais sem ver';

  @override
  String get tipHkRating5 => 'Terminal';

  @override
  String get tipHkRating3 => 'Peça de naipe';

  @override
  String get tipRiskTitle => 'RISCO\n';

  @override
  String get tipDealInChance => 'Chance de entregar';

  @override
  String get tipDealInChanceBody => 'pela avaliação de Segurança da peça';

  @override
  String get tipDealInCost => 'Custo de entregar';

  @override
  String get tipStyleWeight => 'Peso do estilo';

  @override
  String get tipLaterTurns => 'Turnos seguintes';

  @override
  String get tipHowLong => 'Por quanto tempo';

  @override
  String get tipChineseHorizon =>
      'a duração esperada da própria mão; uma peça sem risco não te compromete a nada';

  @override
  String get tipFormula => 'FÓRMULA';

  @override
  String get tipDetailTitle => 'DETALHE\n';

  @override
  String get tipDetailBody =>
      'Por que esta peça tem a avaliação de Segurança que tem.\n';

  @override
  String get tipShows => 'Mostra';

  @override
  String get tipShowsBody =>
      'genbutsu, suji, honra com cópias restantes, e assim por diante';

  @override
  String get tipEmpty => 'Vazio';

  @override
  String get tipEmptyBody =>
      'ninguém é alvo de defesa, então não há o que explicar';

  @override
  String get tipPlacementTitle => 'COLOCAÇÃO\n';

  @override
  String get tipPlacementBody =>
      'Como uma jogada muda sua chance de terminar acima dos outros três assentos.\n';

  @override
  String get tipUses => 'Usa';

  @override
  String get tipUsesBody =>
      'os placares da mesa e as mãos restantes neste momento';

  @override
  String get tipNotPoints => 'Não são pontos';

  @override
  String get tipNotPointsBody =>
      'multiplicado por ×1.000 para ler de relance; só a ordem em relação às outras jogadas tem significado';

  @override
  String get tipHeuristic => 'Uma heurística';

  @override
  String get tipHeuristicBody => 'não uma simulação';

  @override
  String get tipWorthTitle => 'QUANTO VALEM 8.000 PONTOS';

  @override
  String get tipSituation => 'Situação';

  @override
  String get tipHandsLeft => 'Mãos restantes';

  @override
  String get tipEven => 'Mesa equilibrada';

  @override
  String get tipLead => 'Grande vantagem';

  @override
  String get tipBehind => 'Muito atrás';

  @override
  String get tipEvenLast => 'Mesa equilibrada, última mão';

  @override
  String get tipLeadLast => 'Grande vantagem, última mão';

  @override
  String get tipPlacementNote =>
      '\nOs pontos importam mais numa disputa acirrada e no fim da partida, e menos quando você está confortavelmente à frente.\n';

  @override
  String get tipNoWin =>
      'Esta linha ainda não tem uma mão vencedora para pontuar.\n';

  @override
  String get tipRiskRow => 'risco deste descarte';

  @override
  String get tipFinishRow => 'chance de concluir';

  @override
  String get tipPayoutRow => 'quanto a vitória paga';

  @override
  String get tipSticksRow => 'honba e varetas';

  @override
  String get tipAverageRow => 'então, em média';

  @override
  String get tipLockRow => 'menos travamento por riichi';

  @override
  String get tipDealInRow => 'menos risco de entregar';

  @override
  String get tipCommitRow => 'menos turnos comprometidos';

  @override
  String get tipHmrBody =>
      'Um número simples de comparação — nunca muda a recomendação.\n';

  @override
  String get tipHmrExcludes =>
      '\nSem honba nem varetas, sem custos de risco, sem inclinação de Estilo ou de Foco.\n';

  @override
  String get tipHmrSource => '\nReproduz a estatística \"E.V.\" de ';

  @override
  String get tipHmrSourceBody =>
      ', um treinador solo apenas de tsumo: pontos ganhos ÷ mãos jogadas, ou seja, taxa de vitórias × vitória média.';

  @override
  String get tipYakuBody =>
      'Cada barra: das vezes em que esta linha vence, a parcela que inclui aquele yaku. Uma vitória costuma ter vários yaku, então as barras não somam 100%. 100% significa que toda vitória o tem; Riichi é 100% quando o plano é declarar riichi.\n\nMultiplique pela chance de vencer para obter a probabilidade total.\n\nDora não são yaku, então aparecem separados, como han extras em média.\n\n≈ marca uma estimativa: antes do tenpai, o guia supõe que você continue descartando pela mão mais ampla e pontua as mãos prontas mais prováveis a que isso leva. Ele não planeja em torno de yaku para os quais seria preciso se encaminhar (yakuhai, naipe único), então esses podem parecer baixos. A mais de 3 peças de distância, nada é mostrado ainda.';

  @override
  String get tipMortalBody =>
      'O que o Modelo, uma IA de mahjong treinada, faria no seu assento, vendo apenas o que o seu assento vê. ★ marca o descarte dele (★R: ele declararia riichi antes); os números são a ordem de preferência dele entre as demais. A escolha dele fica contornada em vermelho e a do guia preenchida em verde; verde com contorno vermelho significa que concordam.\n\n';

  @override
  String get tipMortalAuto =>
      'Com o AUTOJOGO no Modelo, o Autojogo faz estas jogadas e as linhas seguem a ordem do Modelo; no TileSense (o padrão) elas seguem a do guia, e isto é uma segunda opinião. A peça verde é sempre a escolha do guia. Sempre que o Modelo não souber responder, o guia decide.\n\n';

  @override
  String get tipMortalSource =>
      'Riichi, um jogador. Mortal e seus pesos são AGPL-3.0 — código: github.com/Equim-chan/Mortal; o serviço que o executa: github.com/eric-r-xu/TileSense (mortal_sidecar).';

  @override
  String get tipYakuTitle => 'YAKU\n';

  @override
  String tipEvAverage(String unit) {
    return 'Os $unit médios que este descarte vale para você (EV = valor esperado).\n';
  }

  @override
  String tipShantenBody(String ready) {
    return 'A quantas peças você está de uma mão pronta (0 significa $ready).';
  }

  @override
  String tipUkeireBody(String effect) {
    return 'Peças vivas que $effect — quantas compras ajudam.\n';
  }

  @override
  String tipThreatSets(String count) {
    return 'um oponente mostra $count ou mais combinações expostas — caso contrário, a coluna mostra —';
  }

  @override
  String tipChineseCost(String cost, String unit) {
    return '\nEntregar a vitória custa $cost $unit.';
  }

  @override
  String tipRiichiCost(String cost, String dealerCost) {
    return '$cost pontos ($dealerCost para um dealer), mais 300 por honba';
  }

  @override
  String tipRiichiCostNote(String cost, String dealerCost) {
    return '\nEntregar a vitória custa $cost ($dealerCost para um dealer), mais 300 por honba.';
  }

  @override
  String tipRiskBody(String unit) {
    return '$unit retirados do EV pelo perigo deste descarte.\n';
  }

  @override
  String tipStyleWeights(String weights, String styles) {
    return '×$weights para $styles';
  }

  @override
  String tipCommitPercent(String percent) {
    return '$percent% da cobrança de novo para cada turno ao qual o descarte te compromete';
  }

  @override
  String tipRiichiHorizon(String turns) {
    return 'enquanto durar o riichi, cerca de $turns dos seus descartes; um descarte genbutsu não te compromete a nada';
  }

  @override
  String tipThisCut(String tile) {
    return '\nESTE DESCARTE — $tile\n';
  }

  @override
  String tipFocusTilt(String focus) {
    return 'inclinação $focus';
  }

  @override
  String tipRankOrder(String name, String direction) {
    return '$name ($direction primeiro)';
  }

  @override
  String tipRankDirection(String direction) {
    return '\n\n$direction é melhor — a seta no título. ';
  }

  @override
  String tipRankBody(String first, String second, String third) {
    return 'Os descartes são classificados por $first, depois $second, depois $third; os valores contam como iguais quando mostram o mesmo número. A peça verde é a do topo dessa ordem, e toda peça igual a ela nos três critérios também fica verde.';
  }

  @override
  String get tipReady => 'pronta';

  @override
  String get tipTenpai => 'tenpai';

  @override
  String get tipCloser => 'aproximam você da mão pronta';

  @override
  String get tipReduce => 'reduzem o shanten';

  @override
  String get tipHigher => 'Maior';

  @override
  String get tipLower => 'Menor';

  @override
  String get tipHigherFirst => 'maior';

  @override
  String get tipLowerFirst => 'menor';

  @override
  String get tipPlacementLabel => 'Colocação';

  @override
  String get tipPointsUnit => 'pontos';

  @override
  String get tipChipsUnit => 'fichas';

  @override
  String get tipBalanced => 'Equilibrado';

  @override
  String get tipSpeed => 'Velocidade';

  @override
  String get tipAggressive => 'Agressivo';

  @override
  String get tipPoints => 'Pontos';

  @override
  String get tipDefensive => 'Defensivo';

  @override
  String get mathChance => 'chance';

  @override
  String get mathFinish => 'concluir';

  @override
  String get mathPayout => 'pagamento';

  @override
  String get mathWin => 'vitória';

  @override
  String get mathRisk => 'risco';

  @override
  String get mathCut => 'descarte';

  @override
  String get mathDealIn => 'entregar';

  @override
  String get mathCost => 'custo';

  @override
  String get mathWeight => 'peso';

  @override
  String get mathStyle => 'estilo';

  @override
  String get mathCharge => 'cobrança';

  @override
  String get mathLaterTurns => 'turnos seguintes';

  @override
  String get mathWorth => 'valor';

  @override
  String get mathGain => 'ganho';

  @override
  String get mathScore => 'pontuação';

  @override
  String get mathOthers => 'os outros 3 assentos';

  @override
  String get mathTheirs => 'deles';

  @override
  String get mathSpread => 'diferença';

  @override
  String get mathHandsLeft => 'mãos restantes';

  @override
  String get mathLogistic => 'logística';

  @override
  String mascotIntro(String mascot, String app) {
    return 'Eu sou $mascot: meio cão-da-pradaria, meio axolote.\nEscolho seus melhores descartes e chamadas.\nLigue o Autojogo e eu jogo o seu assento.\nErrou a jogada? Desfaça e tente de novo.\nJogue junto e suba de nível o seu $app.';
  }

  @override
  String get rulesetMcr => 'MCR';

  @override
  String get rulesetSubtitleMcr => 'mínimo de 8 fan';

  @override
  String get mcrFullGame => 'Partida completa · 16 mãos';

  @override
  String get mcrPractice => 'Prática de Leste · 4 mãos';

  @override
  String mcrScoreTotal(int fan, int flowers, int gain) {
    return '$fan fan + $flowers flores · +$gain pontos';
  }

  @override
  String yakuLineMcr(String name, int n) {
    return '$name  $n fan';
  }

  @override
  String get tipPayoutMcr =>
      'Fan mais flores (F): quem descarta paga F + 8 e os demais 8 cada um, ou todos pagam F + 8 numa compra própria. Exato quando você está pronto, e só vencem esperas que valham 8 fan sem flores; antes disso, uma estimativa.\n';

  @override
  String get rulesetSichuan => 'Sichuan';

  @override
  String get rulesetSubtitleSichuan => 'naipe vazio, sem chows';

  @override
  String get sichuanFullGame => 'Partida completa · 8 mãos';

  @override
  String get sichuanPractice => 'Prática · 4 mãos';

  @override
  String get voidSuitTitle => 'Escolha seu naipe vazio';

  @override
  String get voidSuitHint =>
      'Uma mão com este naipe não pode vencer, e qualquer peça dele que sobrar após um empate gera uma penalidade grande.';

  @override
  String get voidSuitWaiting => 'Aguardando os outros jogadores escolherem…';

  @override
  String get suitMan => 'Caracteres';

  @override
  String get suitPin => 'Círculos';

  @override
  String get suitSou => 'Bambus';

  @override
  String get voidSuitSuggested => 'Sugerido';

  @override
  String voidSuitBadge(String suit) {
    return 'Vazio: $suit';
  }

  @override
  String get voidSuitUnknown => 'Vazio: ?';

  @override
  String get voidNote =>
      'Não é possível vencer com seu naipe vazio; qualquer peça dele que sobrar após um empate é uma penalidade grande';

  @override
  String get huOutBadge => 'HU';

  @override
  String get sichuanPayHu => 'Hu';

  @override
  String get sichuanPayKong => 'Kong';

  @override
  String get sichuanPayReady => 'Quem não está pronto paga a quem está';

  @override
  String get sichuanPayPenalty => 'Penalidade do naipe vazio';

  @override
  String get resultWallEnds => 'Fim da muralha';

  @override
  String get resultThreeHu => 'Três jogadores fora';

  @override
  String get scRoot => 'Raiz';

  @override
  String get scAllPungs => 'Todos pungs';

  @override
  String get scFullFlush => 'Naipe único';

  @override
  String get scSevenPairs => 'Sete pares';

  @override
  String get scGoldenSingleWait => 'Espera única dourada';

  @override
  String get scWinAfterKong => 'Vitória após kong';

  @override
  String get scRobbingTheKong => 'Roubo do kong';

  @override
  String get scShootAfterKong => 'Tiro após kong';

  @override
  String get scUnderTheSea => 'Sob o mar';

  @override
  String statusHandNumber(int n) {
    return 'Mão $n';
  }

  @override
  String sichuanScoreTotal(int fan, int value) {
    return '$fan fan · valor da mão $value';
  }

  @override
  String get learnToPlay => 'Aprender a jogar';

  @override
  String get learnNewLink => 'Novo no mahjong? Aprenda a jogar';

  @override
  String learnStepOf(int current, int total) {
    return '$current de $total';
  }

  @override
  String get learnNext => 'Próximo';

  @override
  String get learnSkip => 'Pular';

  @override
  String get learnDone => 'Vamos jogar';

  @override
  String get learnGoalTitle => 'O objetivo';

  @override
  String get learnGoalBody =>
      'Forme uma mão de 14 peças com quatro combinações mais um par. A cada turno você compra uma peça e descarta outra, caminhando para essa forma. O primeiro jogador a completá-la vence a mão.';

  @override
  String get learnTilesTitle => 'As peças';

  @override
  String get learnTilesBody =>
      'Há três naipes numerados de 1 a 9 (caracteres, círculos e bambus), mais quatro ventos e três dragões. Algumas regras, como as de Hong Kong, acrescentam peças de flor: elas dão pontos de bônus e são repostas a partir da muralha.';

  @override
  String get learnSetsTitle => 'Combinações e chamadas';

  @override
  String get learnSetsBody =>
      'Uma combinação é uma sequência de três em um naipe (um chow), três peças idênticas (um pung) ou quatro peças idênticas (um kong). Você pode pegar o descarte de outro jogador para completar uma combinação, e um chow só do jogador à sua esquerda. Uma combinação pega fica à mostra, virada para cima.';

  @override
  String get learnWinTitle => 'Vencer';

  @override
  String get learnWinBodyHongKong =>
      'Complete quatro combinações e um par, comprando você mesmo a última peça ou pegando um descarte, e você vence. Com o mínimo padrão de 0 faan, qualquer mão completa vence, mesmo a mais simples. O guia na mesa mostra quão perto você está da vitória.';

  @override
  String learnWinBodyOther(String rules) {
    return 'Complete quatro combinações e um par para vencer, desde que a mão também cumpra os requisitos próprios de $rules. O guia na mesa mostra quão perto você está da vitória.';
  }

  @override
  String get guideViewSimple => 'Simples';

  @override
  String get guideViewFull => 'Completo';

  @override
  String get guideViewToFullTip =>
      'Guia simples. Toque para ver a tabela completa (shanten, EV, segurança).';

  @override
  String get guideViewToSimpleTip =>
      'Guia completo. Toque para a visão simples.';

  @override
  String get guideStatusComplete => 'Sua mão está completa!';

  @override
  String get guideBestDiscard => 'Melhor descarte';

  @override
  String get guideOtherChoices => 'OUTRAS OPÇÕES';

  @override
  String get guideOutlookWins => 'Completa sua mão!';

  @override
  String guideOutlookWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças',
      one: '1 peça',
    );
    return 'Deixa você esperando $_temp0 para vencer.';
  }

  @override
  String guideOutlookOnTrack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças úteis',
      one: '1 peça útil',
    );
    return 'Mantém você no caminho, com $_temp0 restantes.';
  }

  @override
  String get guideOutlookFurther => 'Afasta você da vitória.';

  @override
  String get guideCallTake => 'O guia pegaria esta peça.';

  @override
  String get guideCallPass => 'O guia passaria esta peça.';

  @override
  String handPromptWin(String tile, String call) {
    return 'Você pode vencer com $tile! Toque em $call.';
  }

  @override
  String handPromptTsumo(String call) {
    return 'Sua mão está completa! Toque em $call.';
  }

  @override
  String handPromptCall(String tile, String calls) {
    return 'Você pode fazer $calls com $tile, ou passar.';
  }

  @override
  String get handPromptDiscard => 'Sua vez: toque numa peça para descartá-la.';

  @override
  String guideAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças',
      one: '1 peça',
    );
    return 'A $_temp0 de vencer';
  }

  @override
  String guideWinningTiles(int n) {
    return 'Peças vencedoras · restam $n';
  }

  @override
  String get guideOutlookOnTrackFar => 'Mantém você no caminho.';

  @override
  String get glossaryTitle => 'Glossário';

  @override
  String get glossarySearchHint => 'Buscar termos';

  @override
  String get glossaryNoMatch => 'Nenhum termo corresponde à sua busca.';

  @override
  String get glossaryUnitHan => 'Han';

  @override
  String get glossaryUnitFaan => 'Faan';

  @override
  String get glossaryUnitTai => 'Tai';

  @override
  String get glossaryUnitFan => 'Fan';

  @override
  String get glossaryTermSet => 'Combinação';

  @override
  String get glossaryDefSet =>
      'Três peças que combinam: uma sequência de três em um naipe, ou três peças idênticas. Quatro peças idênticas também contam, como um kong.';

  @override
  String get glossaryTermPair => 'Par';

  @override
  String get glossaryDefPair =>
      'Duas peças idênticas. Uma mão vencedora tem quatro combinações e exatamente um par.';

  @override
  String get glossaryDefChi =>
      'Pegue o descarte de outro jogador para completar uma sequência de três em um naipe. Só do jogador à sua esquerda; a combinação fica então à mostra.';

  @override
  String get glossaryDefPon =>
      'Pegue um descarte que combina com duas peças da sua mão, de qualquer jogador, para formar uma trinca. A combinação fica à mostra.';

  @override
  String get glossaryDefKan =>
      'Quatro peças idênticas. Depois você compra uma peça de reposição do fim da muralha.';

  @override
  String get glossaryTermDiscard => 'Descarte';

  @override
  String get glossaryDefDiscard =>
      'A peça que você joga fora no fim do seu turno, virada para cima à sua frente. Outros jogadores podem conseguir pegá-la.';

  @override
  String get glossaryDefTsumo => 'Vencer com uma peça que você mesmo comprou.';

  @override
  String get glossaryDefRon =>
      'Vencer com uma peça que outro jogador descartou.';

  @override
  String get glossaryTermDealer => 'Dealer';

  @override
  String get glossaryDefDealer =>
      'O jogador sentado no Leste, que joga primeiro. Vencer geralmente permite ao dealer manter o assento por mais uma mão.';

  @override
  String get glossaryTermWinds => 'Ventos';

  @override
  String get glossaryDefWinds =>
      'Quatro peças: Leste, Sul, Oeste e Norte. Elas também nomeiam os assentos e a rodada, e uma combinação do vento do seu assento ou do vento da rodada pode valer extra.';

  @override
  String get glossaryTermDragons => 'Dragões';

  @override
  String get glossaryDefDragons =>
      'Três peças: Branco, Verde e Vermelho. Uma combinação de qualquer dragão vale extra.';

  @override
  String get glossaryTermFlowers => 'Flores';

  @override
  String get glossaryDefFlowers =>
      'Peças de bônus. Ao comprar uma, você a mostra e pega uma de reposição da muralha. Cada uma pode somar à pontuação de uma mão vencedora.';

  @override
  String get glossaryTermVoid => 'Naipe vazio';

  @override
  String get glossaryDefVoid =>
      'Você abre mão de um dos três naipes no início. Uma mão com qualquer peça dele não pode vencer, e qualquer uma que sobrar após um empate gera uma penalidade grande.';

  @override
  String get glossaryDefScore =>
      'O que uma mão vencedora rende. Mais significa uma mão mais valiosa. Algumas mesas definem um mínimo que a mão precisa atingir para poder vencer.';

  @override
  String get glossaryTermRiichi => 'Riichi';

  @override
  String get glossaryDefRiichi =>
      'Declare uma mão fechada a uma peça de vencer apostando 1.000 pontos. Sua mão fica então travada: você só pode descartar cada peça que comprar. Rende pontuação extra.';

  @override
  String get glossaryTermDora => 'Dora';

  @override
  String get glossaryDefDora =>
      'Peças de bônus escolhidas por uma peça indicadora na mesa. Cada uma numa mão vencedora soma um han.';

  @override
  String get glossaryTermFuriten => 'Furiten';

  @override
  String get glossaryDefFuriten =>
      'Você não pode vencer por descarte se uma peça que completaria sua mão está entre os seus próprios descartes. Uma compra própria ainda vence.';

  @override
  String get glossaryTermReady => 'Mão pronta';

  @override
  String get glossaryDefReady =>
      'Uma mão a uma peça de vencer. O guia mostra quais peças a terminariam.';

  @override
  String get glossaryTermAway => 'Peças faltando';

  @override
  String get glossaryDefAway =>
      'Quantas peças a mais sua mão precisa para poder vencer. A uma peça significa pronta. O medidor do guia e a coluna Faltam ou Shanten mostram isso.';

  @override
  String get glossaryTermHelpful => 'Peças úteis';

  @override
  String get glossaryDefHelpful =>
      'Peças que você poderia comprar e que aproximam sua mão da vitória. O guia conta quantas ainda não foram vistas.';

  @override
  String get learnTile => 'Aprender / Treinar';

  @override
  String get moreTile => 'Mais';

  @override
  String get practiceTitle => 'Prática';

  @override
  String get practiceLink => 'Mãos de prática';

  @override
  String practiceProgress(int current, int total) {
    return '$current de $total';
  }

  @override
  String get practiceAskWin =>
      'Esta mão está a uma peça de vencer. Qual peça a completa?';

  @override
  String get practiceAskDiscard =>
      'Você comprou uma peça. Qual descarte deixa você a uma peça de vencer?';

  @override
  String get practiceAskClaim => 'O que você pode fazer com este descarte?';

  @override
  String practiceDiscardedBy(String seat) {
    return 'Descartada por: $seat';
  }

  @override
  String get practiceYourHand => 'Sua mão';

  @override
  String get practiceCorrect => 'Correto!';

  @override
  String get practiceWrong => 'Não é bem isso.';

  @override
  String get practiceNext => 'Próximo';

  @override
  String get practiceSeeResults => 'Ver resultados';

  @override
  String practiceResult(int score, int total) {
    return 'Você acertou $score de $total.';
  }

  @override
  String get practiceAgain => 'Tentar de novo';

  @override
  String get practiceOptionPass => 'Passar';

  @override
  String get practiceWhyW1 =>
      'Três combinações e o par 55s estão prontos. O 1p e o 3p precisam de um 2p no meio para formar a sequência 1-2-3.';

  @override
  String get practiceWhyW2 =>
      'O 1p e o 2p só podem virar 1-2-3, então só um 3p vence. Uma espera na borda como esta tem apenas uma peça vencedora.';

  @override
  String get practiceWhyW3 =>
      'Quatro combinações estão prontas. O 5s solto precisa de um segundo 5s para formar o par, então só um 5s vence.';

  @override
  String get practiceWhyD1 =>
      'Três combinações, o par 66p e 3p-4p funcionam juntos. O 9s solto não se junta a nada, então jogue-o fora: você fica a uma peça de vencer, esperando um 2p ou um 5p.';

  @override
  String get practiceWhyD2 =>
      'A peça do Leste não se junta a nada. Jogue-a fora e o 1s-2s espera um 3s para terminar.';

  @override
  String get practiceWhyD3 =>
      'O Oeste solto não se junta a nada. Jogue-o fora e o 7s-8s espera um 6s ou um 9s.';

  @override
  String practiceWhyC1(String call) {
    return 'Você tem dois 5p, e um terceiro de qualquer jogador forma uma trinca. Isso é um $call.';
  }

  @override
  String practiceWhyC2(String call) {
    return 'O jogador à sua esquerda descartou o 5p, e ele se encaixa entre seu 4p e seu 6p para formar uma sequência. Isso é um $call.';
  }

  @override
  String get practiceWhyC3 =>
      'Uma sequência só pode ser pega do jogador à sua esquerda. Este 5p veio de outra pessoa, então você não pode usá-lo para uma sequência. Passe.';

  @override
  String get practiceWhyC4 =>
      'Nada na sua mão faz par com a peça do Leste nem forma sequência com ela, então não há nada a pegar. Passe.';

  @override
  String get practiceChoices => 'Escolha uma peça';

  @override
  String get practiceLegend => 'm = caracteres, p = círculos, s = bambus';

  @override
  String nudgeFullGuide(int n) {
    return 'Você venceu $n mãos. Pronto para mais detalhes? O guia completo mostra os números por trás de cada sugestão.';
  }

  @override
  String get nudgeFullGuideAction => 'Mostrar o guia completo';

  @override
  String nudgeMinimum(int n) {
    return 'Você venceu $n mãos. Experimente um mínimo de 1 faan: agora uma mão precisa de um pouco mais para vencer.';
  }

  @override
  String get nudgeMinimumAction => 'Usar um mínimo de 1 faan';

  @override
  String nudgeRuleset(int n, String rules) {
    return 'Você venceu $n mãos. Pronto para um novo desafio? Experimente $rules.';
  }

  @override
  String nudgeRulesetAction(String rules) {
    return 'Mudar para $rules';
  }

  @override
  String get nudgeNotNow => 'Agora não';

  @override
  String get nudgeStop => 'Parar de sugerir';

  @override
  String get quizTitle => 'O que o TileSensor faria?';

  @override
  String get quizAskDiscard => 'É a sua vez e você comprou. O que você faz?';

  @override
  String quizAskCall(String seat) {
    return '$seat acabou de descartar. O que você faz?';
  }

  @override
  String get quizDiscard => 'Descartar';

  @override
  String get quizRiichi => 'Riichi';

  @override
  String get quizYourHand => 'Sua mão';

  @override
  String get quizChoose => 'Escolha uma';

  @override
  String get quizYouPicked => 'Você escolheu';

  @override
  String get quizBestMove => 'Melhor jogada';

  @override
  String get quizAgree => 'TileSense e o Modelo concordam';

  @override
  String get quizTileSenseSays => 'Por que o TileSense gosta dela';

  @override
  String get quizMortalSays => 'O que o Modelo diz';

  @override
  String get quizShanten => 'Shanten';

  @override
  String get quizUkeire => 'Ukeire';

  @override
  String get quizEv => 'EV';

  @override
  String get quizRisk => 'Risco';

  @override
  String quizMortalRank(int rank, int total) {
    return 'O Modelo classifica sua escolha em $rankº de $total.';
  }

  @override
  String get quizMortalPicked => 'O Modelo também escolheu esta.';

  @override
  String get quizMortalRankFirst => 'A primeira escolha do Modelo.';

  @override
  String get quizMortalKan => 'O Modelo também declara o kan aqui.';

  @override
  String get quizMortalNoKan => 'O Modelo não declara um kan aqui.';

  @override
  String get quizMortalNote =>
      'O Modelo não explica suas escolhas; esta é a classificação dele.';

  @override
  String get quizSeat => 'Assento';

  @override
  String get quizDora => 'Indicador de dora';

  @override
  String quizProgress(int number, int total) {
    return 'Pergunta $number de $total';
  }

  @override
  String get quizNext => 'Próxima pergunta';

  @override
  String get quizSeeResults => 'Ver os resultados de hoje';

  @override
  String get quizResultsTitle => 'O quiz de hoje terminou';

  @override
  String quizResultsScore(int right, int total) {
    return 'Você acertou $right de $total.';
  }

  @override
  String get quizDone => 'Volte amanhã para novos quebra-cabeças.';

  @override
  String get quizLoadFailed =>
      'Não foi possível carregar o quebra-cabeça de hoje.';

  @override
  String get quizLink => 'Quiz diário';

  @override
  String get quizCardToday => 'Os quebra-cabeças de hoje estão prontos';

  @override
  String get quizCardDone => 'Concluído por hoje. Até amanhã!';

  @override
  String get loadingQuiz => 'Carregando o quiz diário…';

  @override
  String get quizDama => 'Dama';

  @override
  String get quizAskRiichi =>
      'Esse descarte deixa você pronto. Riichi, ou ficar em silêncio (dama)?';

  @override
  String get quizMortalRiichi => 'O Modelo declara riichi aqui.';

  @override
  String get quizMortalDama => 'O Modelo fica em silêncio (dama) aqui.';

  @override
  String get quizSituation => 'A situação';

  @override
  String quizRoundLine(String wind, int hand, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'restam $left mãos',
      one: 'a última mão',
    );
    return '$wind $hand: $_temp0.';
  }

  @override
  String get quizStageEarly => 'No início da mão';

  @override
  String get quizStageMiddle => 'No meio da mão';

  @override
  String get quizStageLate => 'No fim da mão';

  @override
  String quizTimingLine(String stage, int wall) {
    return '$stage: restam $wall peças na muralha.';
  }

  @override
  String get quizDealerYes =>
      'Você é o dealer: uma vitória paga metade a mais e a vez de dealer continua com você.';

  @override
  String get quizDealerNo => 'Você não é o dealer.';

  @override
  String quizPlaceEven(String points) {
    return 'Os placares estão empatados em $points, então a colocação não está em jogo.';
  }

  @override
  String quizPlaceLead(int rank, String lead) {
    return 'Colocação: $rankº de 4, $lead pontos à frente do próximo assento.';
  }

  @override
  String quizPlaceBehind(int rank, String gap) {
    return 'Colocação: $rankº de 4, $gap pontos atrás do 1º.';
  }

  @override
  String quizThreat(String seat, int turns) {
    String _temp0 = intl.Intl.pluralLogic(
      turns,
      locale: localeName,
      other: 'há $turns turnos',
      one: 'neste turno',
    );
    return '$seat está em riichi, declarado $_temp0.';
  }

  @override
  String get quizNoThreat => 'Ninguém mais está em riichi.';

  @override
  String get quizFocusPlacement =>
      'Últimas mãos: o TileSense avalia como cada opção move sua colocação final, não só seus pontos.';

  @override
  String get quizFocusPoints =>
      'Ainda restam muitas mãos: o TileSense joga por pontos.';

  @override
  String get quizGoalPlacement => 'Objetivo: melhorar a colocação final';

  @override
  String get quizGoalPoints => 'Objetivo: maximizar os pontos';

  @override
  String get quizTsumogiriLegend =>
      'As peças em cinza foram descartadas direto da compra (tsumogiri).';

  @override
  String get rulesetSanma => 'Sanma';

  @override
  String get rulesetSanmaLong => 'Sanma (mahjong riichi de 3 jogadores)';

  @override
  String get rulesetSubtitleSanma => '3 jogadores, sem Caracteres 2–8';

  @override
  String get sanmaTooltip =>
      'O sanma (三麻) é o mahjong riichi de 3 jogadores: três jogadores, 108 peças (os Caracteres 2–8 são removidos), sem chi, e os Nortes são separados como kita para um dora extra.';

  @override
  String rulesWeb(String rules) {
    return 'Regras de $rules (web)';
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
  String get emptySeatSanma => 'Sem jogador: o sanma é jogado em três';

  @override
  String hanchanOnTooltipSanma(String caveat) {
    return 'Hanchan — rodadas de Leste e Sul (半庄) do sanma de 3 jogadores, 6+ mãos (3 por rodada, uma por jogador).\n$caveat\nToque para apenas Leste (东风战), 3+ mãos.';
  }

  @override
  String eastOnlyTooltipSanma(String caveat) {
    return 'Apenas Leste (东风战/tonpuusen) — a rodada de Leste do sanma de 3 jogadores, 3+ mãos.\n$caveat\nToque para hanchan (半庄): Leste e Sul, 6+ mãos.';
  }

  @override
  String get glossaryTermSanma => 'Sanma';

  @override
  String get glossaryDefSanma =>
      'Mahjong riichi de três jogadores (三麻). Os Caracteres 2–8 são retirados, restando 108 peças; não há chi; os assentos são Leste, Sul e Oeste; todos começam com 35.000. Uma compra própria é paga só pelos outros dois, então vale menos que a mesma mão por ron.';

  @override
  String get glossaryTermKita => 'Kita (Norte separado)';

  @override
  String get glossaryDefKita =>
      'No sanma, um Norte pode ser separado em vez de mantido: conta como dora, e você compra uma peça de reposição da muralha morta. Um oponente pode fazer ron nele.';

  @override
  String get quizNoneSanma =>
      'Ainda não há quiz diário para Sanma. Mude para Riichi ou Hong Kong para jogá-lo.';

  @override
  String get tourHandTitle => 'Sua mão';

  @override
  String get tourHandBody =>
      'Toque numa peça para levantá-la e toque de novo para descartá-la. Para reorganizar sua mão, mantenha uma peça pressionada e arraste-a para outro lugar.';

  @override
  String get tourButtonsTitle => 'Os botões ao lado da sua mão';

  @override
  String get tourButtonsBody =>
      'Quatro chaves para o modo como sua mão joga. Cada uma fica preenchida quando está ligada.';

  @override
  String get tourLegendSortBody =>
      'percorre três modos. Mão mantém suas peças em ordem com a peça comprada à parte, à direita; Mão+compra ordena a peça comprada direto; Desl. deixa cada peça onde você a arrastar.';

  @override
  String get tourLegendDiscardBody =>
      'um toque para descartar, ou dois (levantar e depois descartar).';

  @override
  String get tourLegendAutoWinBody =>
      'declara a vitória por você no momento em que puder.';

  @override
  String get tourLegendAutoPassBody =>
      'pula as chamadas sobre peças de outros jogadores, para você não ser consultado.';

  @override
  String get tourGuideTitle => 'TileSensor, seu guia';

  @override
  String get tourGuideBody =>
      'Toque no TileSensor para mostrar o guia. Ele classifica cada descarte, marca o melhor em verde e explica por quê. Toque de novo para ocultá-lo.';

  @override
  String get tourRulesTitle => 'O livro de regras';

  @override
  String get tourRulesBodyDesktop =>
      'O ícone de livro na barra superior abre o livro de regras desta partida: cada padrão de pontuação com exemplos de peças, além de como vencer, mínimos e pagamentos. Pesquise nele quando quiser.';

  @override
  String get tourRulesBodyPhone =>
      'Abra Menu e depois Regras para ver o livro de regras desta partida: cada padrão de pontuação com exemplos de peças, além de como vencer, mínimos e pagamentos. Pesquise nele quando quiser.';

  @override
  String get tourRulesOpen => 'Abrir o livro de regras';

  @override
  String get tourMenuTitle => 'Configurações e ajuda';

  @override
  String get tourMenuBodyPhone =>
      'O botão Menu reúne pausa, som, velocidade, Autojogo e o glossário. Você pode rever este tour por lá.';

  @override
  String get tourMenuBodyDesktop =>
      'As configurações ficam na barra superior, com o glossário ao lado do conjunto de regras. Menu, no canto superior esquerdo, leva ao menu principal, onde Aprender repete este tour.';

  @override
  String get tourSkip => 'Pular tour';

  @override
  String get tourNext => 'Próximo';

  @override
  String get tourDone => 'Começar a jogar';

  @override
  String get tableTourLink => 'Tour da mesa: como jogar na mesa';

  @override
  String get tableTourMenu => 'Como a mesa funciona';

  @override
  String tourStepOf(int step, int total) {
    return '$step de $total';
  }

  @override
  String get builderTourPaletteTitle => 'Escolha suas peças';

  @override
  String get builderTourPaletteBody =>
      'Toque numa peça para adicioná-la à parte da mesa que você está preenchendo. O número pequeno sob cada peça é quantas cópias restam; uma peça sem cópias fica esmaecida, então a mesa nunca tem mais de quatro de nenhuma.';

  @override
  String get builderTourContentsTitle => 'O que você colocou';

  @override
  String get builderTourContentsBody =>
      'As peças da parte selecionada da mesa são listadas aqui. Toque numa para retirá-la.';

  @override
  String get builderTourChipsTitle => 'Escolha o que preencher';

  @override
  String get builderTourChipsBody =>
      'Estas etiquetas escolhem onde vai a próxima peça: sua mão, a peça oferecida, o dora ou as flores, e os descartes e chamadas de cada jogador. Sua mão começa selecionada.';

  @override
  String get builderTourTableTitle => 'A mesa acompanha';

  @override
  String get builderTourTableBody =>
      'Tudo o que você coloca aparece na mesa. Você também pode tocar numa área de descartes, numa área de chamadas ou no dora na própria mesa para começar a preenchê-la.';

  @override
  String get builderTourStatusTitle => 'A mesa está pronta?';

  @override
  String get builderTourStatusBody =>
      'Esta linha diz o que a mesa precisa em seguida. Com 13 peças, lê-se uma chamada; com uma 14ª peça, lê-se um descarte; e 14 peças que formam uma mão completa são pontuadas como vitória.';

  @override
  String get builderTourGuideTitle => 'A leitura do TileSensor';

  @override
  String get builderTourGuideBody =>
      'O painel do guia lê sua mesa: classifica cada descarte ou pontua uma mão vencedora. Ele se atualiza toda vez que você adiciona ou remove uma peça.';

  @override
  String get builderTourSample => 'Experimentar uma mão de exemplo';

  @override
  String get builderTourMenuTitle => 'Configuração da mesa';

  @override
  String get builderTourMenuBody =>
      'O Menu tem Aleatório e Limpar, o livro de regras, a contagem da muralha, honba e varetas, a rodada e o vento do assento, e o mostrador de Regras para alternar entre riichi, sanma, Hong Kong, taiwanês, MCR, Sichuan e Fuzhou. Você pode rever este tour por lá.';

  @override
  String get builderTourDone => 'Começar a construir';

  @override
  String get builderTourMenuLink => 'Como o construtor funciona';

  @override
  String get rulesTileTooltip =>
      'Escolha com quais regras de mahjong jogar: Riichi, Sanma, Hong Kong, Taiwanês, MCR, Sichuan ou Fuzhou.';

  @override
  String get rulesRead => 'Ler regras';

  @override
  String get rulesSearchHint => 'Buscar regras';

  @override
  String get rulesClearSearch => 'Limpar busca';

  @override
  String get rulesNoMatch =>
      'Nenhuma regra corresponde à sua busca. Tente outra palavra.';

  @override
  String get rulesSummaryNotice =>
      'Guia rápido das regras do TileSense, com todos os padrões de pontuação que o aplicativo conta. A referência externa é a fonte que estas regras seguem.';

  @override
  String get rulesReferenceFailed =>
      'Não foi possível abrir a referência. Tente novamente.';

  @override
  String get mcrFanBigFourWinds => 'Quatro grandes ventos';

  @override
  String get mcrFanBigThreeDragons => 'Três grandes dragões';

  @override
  String get mcrFanAllGreen => 'Tudo verde';

  @override
  String get mcrFanNineGates => 'Nove portões';

  @override
  String get mcrFanFourKongs => 'Quatro kongs';

  @override
  String get mcrFanSevenShiftedPairs => 'Sete pares deslocados';

  @override
  String get mcrFanThirteenOrphans => 'Treze órfãos';

  @override
  String get mcrFanAllTerminals => 'Todos terminais';

  @override
  String get mcrFanLittleFourWinds => 'Quatro ventos menores';

  @override
  String get mcrFanLittleThreeDragons => 'Três dragões menores';

  @override
  String get mcrFanAllHonors => 'Todas honras';

  @override
  String get mcrFanFourConcealedPungs => 'Quatro pungs ocultos';

  @override
  String get mcrFanPureTerminalChows => 'Chows terminais puros';

  @override
  String get mcrFanQuadrupleChow => 'Chow quádruplo';

  @override
  String get mcrFanFourPureShiftedPungs => 'Quatro pungs puros deslocados';

  @override
  String get mcrFanFourShiftedChows => 'Quatro chows deslocados';

  @override
  String get mcrFanThreeKongs => 'Três kongs';

  @override
  String get mcrFanAllTerminalsAndHonors => 'Todos terminais e honras';

  @override
  String get mcrFanSevenPairs => 'Sete pares';

  @override
  String get mcrFanGreaterHonorsAndKnittedTiles =>
      'Honras maiores e peças entrelaçadas';

  @override
  String get mcrFanAllEvenPungs => 'Todos pungs pares';

  @override
  String get mcrFanFullFlush => 'Naipe único';

  @override
  String get mcrFanPureTripleChow => 'Chow triplo puro';

  @override
  String get mcrFanPureShiftedPungs => 'Pungs puros deslocados';

  @override
  String get mcrFanUpperTiles => 'Peças altas';

  @override
  String get mcrFanMiddleTiles => 'Peças médias';

  @override
  String get mcrFanLowerTiles => 'Peças baixas';

  @override
  String get mcrFanPureStraight => 'Sequência pura';

  @override
  String get mcrFanThreeSuitedTerminalChows => 'Chows terminais de três naipes';

  @override
  String get mcrFanPureShiftedChows => 'Chows puros deslocados';

  @override
  String get mcrFanAllFives => 'Todos cincos';

  @override
  String get mcrFanTriplePung => 'Pung triplo';

  @override
  String get mcrFanThreeConcealedPungs => 'Três pungs ocultos';

  @override
  String get mcrFanLesserHonorsAndKnittedTiles =>
      'Honras menores e peças entrelaçadas';

  @override
  String get mcrFanKnittedStraight => 'Sequência entrelaçada';

  @override
  String get mcrFanUpperFour => 'Quatro altas';

  @override
  String get mcrFanLowerFour => 'Quatro baixas';

  @override
  String get mcrFanBigThreeWinds => 'Três grandes ventos';

  @override
  String get mcrFanMixedStraight => 'Sequência mista';

  @override
  String get mcrFanReversibleTiles => 'Peças reversíveis';

  @override
  String get mcrFanMixedTripleChow => 'Chow triplo misto';

  @override
  String get mcrFanMixedShiftedPungs => 'Pungs mistos deslocados';

  @override
  String get mcrFanChickenHand => 'Mão galinha';

  @override
  String get mcrFanLastTileDraw => 'Última peça comprada';

  @override
  String get mcrFanLastTileClaim => 'Última peça pega';

  @override
  String get mcrFanOutWithReplacementTile => 'Vitória com peça de reposição';

  @override
  String get mcrFanRobbingTheKong => 'Roubo do kong';

  @override
  String get mcrFanTwoConcealedKongs => 'Dois kongs ocultos';

  @override
  String get mcrFanAllPungs => 'Todos pungs';

  @override
  String get mcrFanHalfFlush => 'Meio naipe';

  @override
  String get mcrFanMixedShiftedChows => 'Chows mistos deslocados';

  @override
  String get mcrFanAllTypes => 'Todos os tipos';

  @override
  String get mcrFanMeldedHand => 'Mão aberta';

  @override
  String get mcrFanTwoDragonPungs => 'Dois pungs de dragão';

  @override
  String get mcrFanOutsideHand => 'Mão externa';

  @override
  String get mcrFanFullyConcealed => 'Totalmente oculta';

  @override
  String get mcrFanTwoMeldedKongs => 'Dois kongs abertos';

  @override
  String get mcrFanLastTile => 'Última peça';

  @override
  String get mcrFanDragonPung => 'Pung de dragão';

  @override
  String get mcrFanPrevalentWind => 'Vento predominante';

  @override
  String get mcrFanSeatWind => 'Vento do assento';

  @override
  String get mcrFanConcealedHand => 'Mão oculta';

  @override
  String get mcrFanAllChows => 'Todos chows';

  @override
  String get mcrFanTileHog => 'Acumulador de peças';

  @override
  String get mcrFanDoublePung => 'Pung duplo';

  @override
  String get mcrFanTwoConcealedPungs => 'Dois pungs ocultos';

  @override
  String get mcrFanConcealedKong => 'Kong oculto';

  @override
  String get mcrFanAllSimples => 'Todas simples';

  @override
  String get mcrFanPureDoubleChow => 'Chow duplo puro';

  @override
  String get mcrFanMixedDoubleChow => 'Chow duplo misto';

  @override
  String get mcrFanShortStraight => 'Sequência curta';

  @override
  String get mcrFanTwoTerminalChows => 'Dois chows terminais';

  @override
  String get mcrFanPungOfTerminalsOrHonors => 'Pung de terminais ou honras';

  @override
  String get mcrFanMeldedKong => 'Kong aberto';

  @override
  String get mcrFanOneVoidedSuit => 'Um naipe vazio';

  @override
  String get mcrFanNoHonors => 'Sem honras';

  @override
  String get mcrFanEdgeWait => 'Espera de borda';

  @override
  String get mcrFanClosedWait => 'Espera fechada';

  @override
  String get mcrFanSingleWait => 'Espera única';

  @override
  String get mcrFanSelfDrawn => 'Compra própria';

  @override
  String get mcrFanFlowerTiles => 'Peças de flor';

  @override
  String get mcrFanMeldedAndConcealedKongs => 'Kongs abertos e ocultos';

  @override
  String get rulesetFuzhou => 'Fuzhou';

  @override
  String get rulesetSubtitleFuzhou => '16 peças, peça Ouro curinga';

  @override
  String get fzBasePoints => 'Pontos base';

  @override
  String get fzFlowerPoints => 'Pontos de flores';

  @override
  String get fzFullBloom => 'Floração completa';

  @override
  String get fzGoldPoints => 'Pontos de ouro';

  @override
  String get fzDealerContinuation => 'Continuação do dealer';

  @override
  String get fzOpenKong => 'Kong aberto';

  @override
  String get fzConcealedKong => 'Kong oculto';

  @override
  String get fzDoubled => 'Dobrado';

  @override
  String get fzAllSequences => 'Todas sequências';

  @override
  String get fzOneFlower => 'Uma flor';

  @override
  String get fzGoldenPair => 'Par dourado';

  @override
  String get fzThreeGoldKnockdown => 'Derrubada de três ouros';

  @override
  String get fzGoldenDragon => 'Dragão dourado';

  @override
  String get fzRobbingTheGold => 'Roubo do ouro';

  @override
  String get fzBlessingOfHeaven => 'Bênção do Céu';

  @override
  String get fzBlessingOfEarth => 'Bênção da Terra';

  @override
  String get fzGold => 'Ouro';

  @override
  String get fzGoldTooltip =>
      'Ouro: toda peça deste tipo é curinga e pode substituir qualquer peça da sua mão. Não pode formar chow, pung nem kong, e se você descartar uma só poderá vencer por compra própria.';

  @override
  String get fzGoldFlower => 'Ouro: as outras sete flores e estações';

  @override
  String get glossaryUnitPoints => 'Pontos';

  @override
  String get glossaryTermGold => 'Ouro';

  @override
  String get glossaryDefGold =>
      'Um tipo de peça, virado pelo dealer depois de repostas as flores, é curinga: suas peças substituem qualquer peça da sua mão e cada uma vale um ponto. Elas não podem formar chow, pung nem kong, e um assento que descarta uma só pode vencer por compra própria.';

  @override
  String get glossaryDefFlowersFuzhou =>
      'Cada vento, dragão, flor e estação é uma flor. Ao comprar uma, você a mostra e pega uma de reposição da muralha. Cada uma vale um ponto, e um conjunto completo de quatro vale mais.';

  @override
  String get playStart => 'Jogar';

  @override
  String get playPass => 'Passar';

  @override
  String get playRiichi => 'Riichi';

  @override
  String get playKita => 'Kita';

  @override
  String get playPlayOn => 'Continuar';

  @override
  String get playReset => 'Reiniciar';

  @override
  String get playEditHand => 'Editar mão';

  @override
  String get playNewWall => 'Nova muralha';

  @override
  String get playSameWall => 'Mesma muralha';

  @override
  String get playAbort => 'Abortar (9 tipos)';

  @override
  String playStatusTurn(int count) {
    return 'Sua vez: toque numa peça para descartá-la. Restam $count na muralha.';
  }

  @override
  String get playStatusRiichi => 'Riichi: toque na peça para descartar.';

  @override
  String playStatusCall(String seat, String tile) {
    return '$seat descartou $tile: faça a chamada, ou passe.';
  }

  @override
  String get playStatusFlower =>
      'Uma flor completou sua mão: vença, ou continue jogando.';

  @override
  String playStatusWaiting(String seat) {
    return 'Aguardando $seat…';
  }

  @override
  String playStatusYouWin(String result) {
    return 'Você venceu! $result';
  }

  @override
  String playStatusWon(String seat, String result) {
    return '$seat venceu: $result';
  }
}
