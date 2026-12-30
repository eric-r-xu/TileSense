// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'TileSense';

  @override
  String get languageTooltip => 'Language';

  @override
  String get rulesetRiichi => 'Riichi';

  @override
  String get rulesetHongKong => 'Hong Kong';

  @override
  String get rulesetTaiwanese => 'Taiwanese';

  @override
  String get windEast => 'East';

  @override
  String get windSouth => 'South';

  @override
  String get windWest => 'West';

  @override
  String get windNorth => 'North';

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
  String get callRonHongKong => 'Win';

  @override
  String get callRonTaiwanese => 'Hu';

  @override
  String get callTsumoRiichi => 'Tsumo';

  @override
  String get callTsumoHongKong => 'Self-pick';

  @override
  String get callTsumoTaiwanese => 'Self-pick';

  @override
  String get hanchanCaveatRiichi =>
      'That is with the dealership passing every hand. Under standard riichi rules a dealer who wins, or who is tenpai at an exhaustive draw, keeps it and the hand is replayed — so either length can run longer.';

  @override
  String get hanchanCaveatChinese =>
      'That is with the dealership passing every hand. A dealer who wins, or any exhaustive draw, keeps it and the hand is replayed — so either length can run longer.';

  @override
  String get zoomOut => 'Zoom out  (Ctrl/Cmd -)';

  @override
  String get zoomIn => 'Zoom in  (Ctrl/Cmd +)';

  @override
  String get zoomReset => 'Reset zoom  (Ctrl/Cmd 0)';

  @override
  String get installTitle => 'Install TileSense';

  @override
  String get installBody =>
      'This browser can\'t go full screen from a web page. Install TileSense as a web app instead and it opens full screen, with no browser bars:\n\n• iPhone / iPad: tap Share, then \"Add to Home Screen\"\n• Chrome / Edge: use the install icon in the address bar, or menu > \"Install app\"';

  @override
  String get gotIt => 'Got it';

  @override
  String get fullscreenExit => 'Exit full screen';

  @override
  String get fullscreenTooltip =>
      'Full screen. For the best experience, install TileSense as a web app (browser menu > Install / Add to Home Screen).';

  @override
  String get fullscreen => 'Full screen';

  @override
  String get updateAvailableTitle => 'Update available';

  @override
  String get updateAvailableBody =>
      'A newer version of TileSense is ready. Update now to get it.';

  @override
  String get updateNow => 'Update now';

  @override
  String get upToDateTitle => 'You\'re up to date';

  @override
  String get upToDateBody =>
      'This is the latest version. Refresh anyway to re-download every file.';

  @override
  String get refreshAnyway => 'Refresh anyway';

  @override
  String get refreshTitle => 'Refresh TileSense';

  @override
  String get refreshUnknownBody =>
      'Couldn\'t tell whether a newer version exists. Refresh to download the latest files.';

  @override
  String get refresh => 'Refresh';

  @override
  String get notNow => 'Not now';

  @override
  String get updateTooltip => 'Check for a newer version and refresh the app';

  @override
  String get working => 'Working…';

  @override
  String get update => 'Update';

  @override
  String get rotatePrompt =>
      'Rotate your device to landscape to play TileSense';

  @override
  String get widenPrompt => 'Make your browser window wider to play TileSense';

  @override
  String minimumFaanSentence(int n) {
    return ', $n-faan minimum';
  }

  @override
  String minimumTaiSentence(int n) {
    return ', $n-tai minimum';
  }

  @override
  String minimumFaanTag(int n) {
    return '$n faan min';
  }

  @override
  String minimumTaiTag(int n) {
    return '$n tai min';
  }

  @override
  String minimumFanTag(int n) {
    return '$n fan min';
  }

  @override
  String get newGameConfirmTitle => 'Start a new game?';

  @override
  String get newGameConfirmBody => 'The game in progress will be lost.';

  @override
  String get keepPlaying => 'Keep playing';

  @override
  String lengthChangeConfirmTitle(String length) {
    return 'Switch to $length?';
  }

  @override
  String get lengthChangeConfirm => 'Switch';

  @override
  String get newGame => 'New game';

  @override
  String get loadingTable => 'Preparing your table…';

  @override
  String get loadingBuilder => 'Loading hand builder…';

  @override
  String get loadingMultiplayer => 'Loading multiplayer…';

  @override
  String get start => 'Start';

  @override
  String get menu => 'Menu';

  @override
  String get menuTooltip =>
      'Main menu — pauses this game; Start resumes it. Change the style there (a new game), or open the Custom Hand & Context Builder';

  @override
  String playingRulesTooltip(String rules, String minimum) {
    return 'Playing $rules rules$minimum.\nTo play another style, go back to the main menu.';
  }

  @override
  String rulesPdf(String rules) {
    return '$rules rules (PDF)';
  }

  @override
  String hanchanOnTooltip(String caveat) {
    return 'Hanchan — East and South (半庄) rounds, 8+ hands.\n$caveat\nTap for East only (东风战), 4+ hands.';
  }

  @override
  String eastOnlyTooltipChinese(String caveat) {
    return 'East only — the East round, 4+ hands.\n$caveat\nTap for hanchan (半庄): East and South (半庄), 8+ hands.';
  }

  @override
  String eastOnlyTooltipRiichi(String caveat) {
    return 'East only (东风战/tonpuusen) — the East round, 4+ hands.\n$caveat\nTap for hanchan (半庄): East and South (半庄), 8+ hands.';
  }

  @override
  String get hanchan => 'Hanchan';

  @override
  String get eastOnly => 'East only';

  @override
  String get botSpeedCaption => 'BOT SPEED';

  @override
  String get botSpeedFastTooltip =>
      'Bots and draws move at double speed.\nTap for normal speed.';

  @override
  String get botSpeedNormalTooltip =>
      'Bots and draws move at normal speed.\nTap for double speed.';

  @override
  String get algorithmCaption => 'ALGORITHM';

  @override
  String get mortalBot => 'Model';

  @override
  String algorithmTooltip(String style, String focus, String strategy) {
    return 'TileSense guide, playing $style · $focus · $strategy.\nSet for you as the game goes: Aggressive · Speed · Points early to build a lead; Balanced · Speed · Placement in the final two hands to protect or climb the standings.';
  }

  @override
  String get autoPlayCaption => 'AUTO-PLAY';

  @override
  String get autoPlayOnTooltip =>
      'Auto-Play is on — TileSensor plays your seat by the guide: points early, placement in the final two hands.\nTap to take your seat back.';

  @override
  String get autoPlayOffTooltip =>
      'Auto-Play is off — you play your seat.\nTap to let TileSensor play it by the guide.';

  @override
  String get on => 'On';

  @override
  String get off => 'Off';

  @override
  String get alsoOnAppStore => 'Also available on the App Store';

  @override
  String get faceOpponentTiles => 'Face opponent tiles toward me';

  @override
  String get soundCaption => 'SOUND';

  @override
  String get soundOnTooltip => 'Sound on — tap to mute';

  @override
  String get soundOffTooltip => 'Sound off — tap to unmute';

  @override
  String get resumeCaption => 'RESUME';

  @override
  String get pauseCaption => 'PAUSE';

  @override
  String get resume => 'Resume';

  @override
  String get pause => 'Pause';

  @override
  String get newCaption => 'NEW';

  @override
  String get pausedOverlay => 'PAUSED\ntap, or press Esc, to resume';

  @override
  String get rulesetSubtitleRiichi => 'yaku, dora, riichi';

  @override
  String get rulesetSubtitleHongKong => '0–3 faan minimum';

  @override
  String get rulesetSubtitleTaiwanese => '16 tiles, 1–5 tai minimum';

  @override
  String welcomeTagline(String rules) {
    return 'Sharpen your $rules Mahjong decisions\nwith a guide that sees only what you see.';
  }

  @override
  String get singlePlayer => 'Single Player';

  @override
  String get singlePlayerSubtitle => 'Includes the TileSense guide';

  @override
  String get playOnline => 'Play Online';

  @override
  String get builder => 'Hand Builder';

  @override
  String get builderSubtitle => 'Have the TileSense guide score it';

  @override
  String rejoinOnline(String code) {
    return 'Rejoin your online game · Room $code';
  }

  @override
  String get viewOnGitHub => 'View on GitHub';

  @override
  String get mobilePrivacyPolicy => 'Mobile privacy policy';

  @override
  String get rateApp => 'Rate TileSense';

  @override
  String get sendFeedback => 'Send feedback';

  @override
  String get builtWithFlutter => 'Built with Flutter';

  @override
  String get seatYou => 'You';

  @override
  String get seatRight => 'Right';

  @override
  String get seatAcross => 'Across';

  @override
  String get seatLeft => 'Left';

  @override
  String get youStartAs => 'You start as';

  @override
  String get style => 'Style';

  @override
  String get gameLength => 'Game length';

  @override
  String get lengthHanchan => '半庄 Hanchan';

  @override
  String get lengthEastOnly => '东风战 East only';

  @override
  String get minFaan => 'Min faan';

  @override
  String get minFaanTooltip =>
      'The fewest faan a hand needs to win.\n0 lets any complete hand, even a chicken hand, win.';

  @override
  String get minTai => 'Min tai';

  @override
  String get minTaiTooltip =>
      'The fewest tai a hand needs to win.\n5 is the San Diego club sheet\'s rule; 1 and 3 are common house minimums.';

  @override
  String get chooseCharacters => 'CHOOSE YOUR CHARACTERS';

  @override
  String get dealerNoteYou => 'East deals first — that is you.';

  @override
  String dealerNoteOther(String seat) {
    return 'East deals first — that is $seat.';
  }

  @override
  String get randomizeCharacters => 'Randomize characters & seats';

  @override
  String get sound => 'Sound';

  @override
  String get back => 'Back';

  @override
  String get backToMainMenu => 'Back to the main menu';

  @override
  String get done => 'Done';

  @override
  String get mainMenu => 'Main menu';

  @override
  String get rules => 'Rules';

  @override
  String get soundOn => 'Sound on';

  @override
  String get soundOff => 'Sound off';

  @override
  String get bots2x => 'Bots 2x';

  @override
  String get bots1x => 'Bots 1x';

  @override
  String get autoPlayOn => 'Auto-Play on';

  @override
  String get autoPlayOff => 'Auto-Play off';

  @override
  String get algorithm => 'Algorithm';

  @override
  String get pausedCaps => 'PAUSED';

  @override
  String get menuCaps => 'MENU';

  @override
  String get loadFailed => 'Couldn’t finish loading. Try again.';

  @override
  String get retry => 'Retry';

  @override
  String get clientIdTitle => 'Your client ID';

  @override
  String get clientIdShort => 'ID';

  @override
  String get clientIdHelp => 'Include this if you report a problem.';

  @override
  String get close => 'Close';

  @override
  String get copied => 'Copied';

  @override
  String get copy => 'Copy';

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
    return 'Playing $rules rules$minimum.';
  }

  @override
  String badgeMinimum(String min) {
    return ', $min minimum';
  }

  @override
  String get yakuRiichi => 'Riichi';

  @override
  String get yakuDoubleRiichi => 'Double Riichi';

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
  String get yakuRoundWind => 'Round Wind';

  @override
  String get yakuSeatWind => 'Seat Wind';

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
  String get faanAllFlowers => 'All Flowers';

  @override
  String get faanAllSeasons => 'All Seasons';

  @override
  String get faanAllHonours => 'All Honours';

  @override
  String get faanAllSequences => 'All Sequences';

  @override
  String get faanAllTerminals => 'All Terminals';

  @override
  String get faanAllTriplets => 'All Triplets';

  @override
  String get faanAllQuadruplets => 'All Quadruplets';

  @override
  String get faanAllQuadrupletsUpgrade => 'All Quadruplets (upgrade)';

  @override
  String get faanAllConcealedTriplets => 'All Concealed Triplets';

  @override
  String get faanAllConcealedTripletsUpgrade =>
      'All Concealed Triplets (upgrade)';

  @override
  String get faanBigFourWinds => 'Big Four Winds';

  @override
  String get faanBigThreeDragons => 'Big Three Dragons';

  @override
  String get faanBlessingOfEarth => 'Blessing of Earth';

  @override
  String get faanBlessingOfHeaven => 'Blessing of Heaven';

  @override
  String get faanBlessingOfMan => 'Blessing of Man';

  @override
  String get faanChickenHand => 'Chicken Hand';

  @override
  String get faanConcealedHand => 'Concealed Hand';

  @override
  String get faanDoubleKongReplacement => 'Double Kong Replacement';

  @override
  String get faanFullFlush => 'Full Flush';

  @override
  String get faanMixedFlush => 'Mixed Flush';

  @override
  String get faanMixedTerminals => 'Mixed Terminals';

  @override
  String get faanMoonUnderTheSea => 'Moon Under the Sea';

  @override
  String get faanNineGates => 'Nine Gates';

  @override
  String get faanNoFlowersOrSeasons => 'No Flowers or Seasons';

  @override
  String get faanRobbingTheKong => 'Robbing the Kong';

  @override
  String get faanRoundWind => 'Round Wind';

  @override
  String get faanSeatWind => 'Seat Wind';

  @override
  String get faanSelfPick => 'Self-Pick';

  @override
  String get faanSevenPairs => 'Seven Pairs';

  @override
  String get faanSmallFourWinds => 'Small Four Winds';

  @override
  String get faanSmallThreeDragons => 'Small Three Dragons';

  @override
  String get faanThirteenOrphans => 'Thirteen Orphans';

  @override
  String get faanWinByKongReplacement => 'Win by Kong Replacement';

  @override
  String get faanSevenFlowers => 'Seven Flowers';

  @override
  String get faanEightFlowers => 'Eight Flowers';

  @override
  String get taiAllChowsWithFlowersOrHonors =>
      'All Chows with Flowers or Honors';

  @override
  String get taiAllChows => 'All Chows';

  @override
  String get taiAllPungs => 'All Pungs';

  @override
  String get taiAllFlowers => 'All Flowers';

  @override
  String get taiBigFourWinds => 'Big Four Winds';

  @override
  String get taiBigThreeDragons => 'Big Three Dragons';

  @override
  String get taiBigThreeWinds => 'Big Three Winds';

  @override
  String get taiBlessingsOfEarth => 'Blessings of Earth';

  @override
  String get taiBlessingsOfHeaven => 'Blessings of Heaven';

  @override
  String get taiClosedWait => 'Closed Wait';

  @override
  String get taiConcealedHand => 'Concealed Hand';

  @override
  String get taiConcealedKong => 'Concealed Kong';

  @override
  String get taiFiveConcealedPungs => 'Five Concealed Pungs';

  @override
  String get taiFourConcealedPungs => 'Four Concealed Pungs';

  @override
  String get taiThreeConcealedPungs => 'Three Concealed Pungs';

  @override
  String get taiTwoConcealedPungs => 'Two Concealed Pungs';

  @override
  String get taiFlowerTile => 'Flower Tile';

  @override
  String get taiFullyConcealedHand => 'Fully Concealed Hand';

  @override
  String get taiFullFlush => 'Full Flush';

  @override
  String get taiHalfFlush => 'Half Flush';

  @override
  String get taiLastTileDraw => 'Last Tile Draw';

  @override
  String get taiLittleFourWinds => 'Little Four Winds';

  @override
  String get taiLittleThreeDragons => 'Little Three Dragons';

  @override
  String get taiLittleThreeWinds => 'Little Three Winds';

  @override
  String get taiMeldedHand => 'Melded Hand';

  @override
  String get taiMeldedKong => 'Melded Kong';

  @override
  String get taiNoFlowerOrHonorTiles => 'No Flower or Honor Tiles';

  @override
  String get taiNoFlowerTiles => 'No Flower Tiles';

  @override
  String get taiNoHonors => 'No Honors';

  @override
  String get taiPureStraight => 'Pure Straight';

  @override
  String get taiRobbingTheKong => 'Robbing the Kong';

  @override
  String get taiSelfDrawn => 'Self-Drawn';

  @override
  String get taiSevenPairsAndAPung => 'Seven Pairs and a Pung';

  @override
  String get taiSingleWait => 'Single Wait';

  @override
  String get taiValueHonor => 'Value Honor';

  @override
  String get taiWinWithin5Discards => 'Win Within 5 Discards';

  @override
  String get taiWinWithin5To10Discards => 'Win Within 5 to 10 Discards';

  @override
  String get resultKyuushuKyuuhaiNineTerminalsHonors =>
      'Kyuushu Kyuuhai — nine terminals/honors';

  @override
  String get resultExhaustiveDraw => 'Exhaustive Draw';

  @override
  String scorePaidTo(String player) {
    return 'Paid to $player';
  }

  @override
  String get scoreHandValue => 'Hand value';

  @override
  String get scoreHonbaPayout => 'Honba payout';

  @override
  String get scoreRiichiStickPayout => 'Riichi stick payout';

  @override
  String get resultNagashiMangan => 'Nagashi Mangan';

  @override
  String get nagashiSettlement =>
      'Mangan payments replace tenpai payments. No honba bonus; riichi sticks carry forward.';

  @override
  String get resultMultipleWins => 'Multiple Wins';

  @override
  String get resultRobbingAKong => 'Robbing a Kong';

  @override
  String get resultWinOnDiscard => 'Win on Discard';

  @override
  String get resultMultipleRon => 'Multiple Ron';

  @override
  String get resultChankan => 'Chankan';

  @override
  String get resultRon => 'Ron';

  @override
  String get resultSelfDraw => 'Self Draw';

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
  String get limit13FaanCap => '13+ faan cap';

  @override
  String get tileTon => 'East';

  @override
  String get tileNan => 'South';

  @override
  String get tileShaa => 'West';

  @override
  String get tilePei => 'North';

  @override
  String get tileHaku => 'White Dragon';

  @override
  String get tileHatsu => 'Green Dragon';

  @override
  String get tileChun => 'Red Dragon';

  @override
  String get tilePlum => 'Plum';

  @override
  String get tileOrchid => 'Orchid';

  @override
  String get tileChrysanthemum => 'Chrysanthemum';

  @override
  String get tileBamboo => 'Bamboo Flower';

  @override
  String get tileSpring => 'Spring';

  @override
  String get tileSummer => 'Summer';

  @override
  String get tileAutumn => 'Autumn';

  @override
  String get tileWinter => 'Winter';

  @override
  String yakuYakuhai(String tile) {
    return 'Yakuhai ($tile)';
  }

  @override
  String faanHonorPung(String tile) {
    return '$tile Pung';
  }

  @override
  String limitMultipleYakuman(int n) {
    return '$n× Yakuman';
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
  String get noCalls => 'calls';

  @override
  String get autoPlaySeatTooltip =>
      'Auto-Play — TileSensor is playing your seat';

  @override
  String get furiten => 'FURITEN';

  @override
  String get noYaku => 'NO YAKU';

  @override
  String underFaan(int n) {
    return 'UNDER $n FAAN';
  }

  @override
  String underTai(int n) {
    return 'UNDER $n TAI';
  }

  @override
  String underFan(int n) {
    return 'UNDER $n FAN';
  }

  @override
  String get noWin => 'NO WIN';

  @override
  String get minimumRonOnlyTooltip =>
      'Ron unavailable: no wait reaches the minimum off a discard, but a self-draw can still win';

  @override
  String get minimumDeadTooltip =>
      'No wait reaches the minimum, even self-drawn, so this hand cannot win as it stands';

  @override
  String secondsShort(int n) {
    return '${n}s';
  }

  @override
  String statusWall(int n) {
    return 'Wall $n';
  }

  @override
  String statusDealerRepeat(int n) {
    return 'Dealer repeat $n';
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
    return '$name (you)';
  }

  @override
  String seatLabelBot(String name) {
    return '$name (bot)';
  }

  @override
  String get seatBot => 'Bot';

  @override
  String seatNumber(int n) {
    return 'Seat $n';
  }

  @override
  String tileMan(int n) {
    return '$n Characters';
  }

  @override
  String tileManRun(String tiles) {
    return '$tiles Characters';
  }

  @override
  String tilePinRun(String tiles) {
    return '$tiles Dots';
  }

  @override
  String tileSouRun(String tiles) {
    return '$tiles Bamboo';
  }

  @override
  String tilePin(int n) {
    return '$n Dots';
  }

  @override
  String tileSou(int n) {
    return '$n Bamboo';
  }

  @override
  String get undoPass => 'Pass';

  @override
  String get undoContinueDrawing => 'Continue drawing';

  @override
  String undoRiichi(String tile) {
    return 'Riichi $tile';
  }

  @override
  String undoKan(String kan, String tile) {
    return '$kan $tile';
  }

  @override
  String get hideGuide => 'Hide guide';

  @override
  String get showGuide => 'Show guide';

  @override
  String get hideGuideFooter => 'Tap to hide my guide.';

  @override
  String get showGuideFooter => 'Tap to show my guide.';

  @override
  String get sortCaption => 'SORT';

  @override
  String get sortOff => 'Off';

  @override
  String get sortOffTooltip =>
      'Sort: Off — your own order.\nLong-press a tile and drag it to move it. Tap for Hand (tile order).';

  @override
  String get sortHand => 'Hand';

  @override
  String get sortHandTooltip =>
      'Sort: Hand — tiles kept in tile order, your drawn tile apart on the right.\nTap for Hand+draw, or drag a tile to start your own order.';

  @override
  String get sortHandDraw => 'Hand+draw';

  @override
  String get sortHandDrawTooltip =>
      'Sort: Hand+draw — your drawn tile is sorted straight into your hand.\nTap to freeze this order (Off), or drag a tile to start your own.';

  @override
  String get discardCaption => 'DISCARD';

  @override
  String get discardSingle => 'Single';

  @override
  String get discardDouble => 'Double';

  @override
  String get discardSingleTooltip =>
      'Discard: single tap — tapping a tile discards it.\nTap to raise a tile first and tap again to discard.';

  @override
  String get discardDoubleTooltip =>
      'Discard: double tap — the first tap raises a tile, a second discards it.\nTap to discard with a single tap.';

  @override
  String get autoWinCaption => 'AUTO-WIN';

  @override
  String get autoWinOnTooltip =>
      'Auto-win: on — ron and tsumo are declared for you as soon as you can win.\nTap to decide yourself.';

  @override
  String get autoWinOffTooltip =>
      'Auto-win: off — press the win button yourself.\nTap to declare ron/tsumo automatically.';

  @override
  String get autoPassCaption => 'AUTO-PASS';

  @override
  String get autoPassOnTooltip =>
      'Auto-pass: on — chi, pon and kan on other players\' discards are passed for you. A ron is still yours to take.\nTap to decide calls yourself.';

  @override
  String get autoPassOffTooltip =>
      'Auto-pass: off — you are asked about every call.\nTap to pass chi, pon and kan automatically.';

  @override
  String declareRiichiDiscard(String tile) {
    return 'Declare Riichi and discard $tile';
  }

  @override
  String justDiscard(String tile) {
    return 'Just discard $tile';
  }

  @override
  String get flowerWin => 'FLOWER WIN';

  @override
  String get continueDrawing => 'CONTINUE DRAWING';

  @override
  String get passCaps => 'PASS';

  @override
  String get kyuushuKyuuhai => 'KYUUSHU KYUUHAI';

  @override
  String get riichiAvailable => 'Riichi available';

  @override
  String get riichiAvailableRecommended => 'Riichi available — recommended';

  @override
  String get undoTooltip =>
      'Take back your last move this hand, and everything after it.\nPress again to keep stepping back. (Ctrl/Cmd+Z)';

  @override
  String get takeBack => 'Take back  ';

  @override
  String get scoreNewGame => 'New Game';

  @override
  String get scoreNext => 'Next winner';

  @override
  String scoreContinueLocked(int n) {
    return 'Continue ($n)';
  }

  @override
  String get scoreReady => 'Ready';

  @override
  String get scoreWaiting => 'Waiting for the other players';

  @override
  String scoreHoldRemaining(int n) {
    return 'Table paused · up to ${n}s left';
  }

  @override
  String get resultFourWinds => 'Four winds · abortive draw';

  @override
  String scoreDealerRepeat(String wind, int hand, int honba) {
    return 'Dealer won · $wind $hand repeats · $honba honba';
  }

  @override
  String get scoreContinue => 'Continue';

  @override
  String get autoContinuePaused => 'Auto Continue paused';

  @override
  String get autoContinueHeld => 'Auto Continue held — game paused';

  @override
  String autoContinueIn(int n) {
    return 'Auto Continue in ${n}s';
  }

  @override
  String get showPanel => 'Show panel';

  @override
  String get seeThroughPanel => 'See through panel';

  @override
  String get flowersSeasons => 'Flowers / seasons';

  @override
  String indicatorRowOne(String label) {
    return '$label indicator:';
  }

  @override
  String indicatorRowMany(String label) {
    return '$label indicators:';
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
    return '$n point';
  }

  @override
  String scorePointMany(int n) {
    return '$n points';
  }

  @override
  String scoreFaanChips(int faan, int points, String limit) {
    return '$faan faan — $points chips$limit';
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
  String get wallExhaustedNoPayments => 'Wall exhausted — no payments';

  @override
  String get allNoten => 'All players noten';

  @override
  String get tenpaiRevealed => 'Tenpai hands revealed';

  @override
  String get waits => 'waits';

  @override
  String get backToMenu => 'Back to menu';

  @override
  String get cantReachServer =>
      'Can\'t reach the multiplayer server — retrying…';

  @override
  String get noGuideOnline =>
      'Multiplayer has no TileSense guide — play single player for it.';

  @override
  String get yourName => 'Your name';

  @override
  String get yourNameHelper =>
      'Defaults to your character — edit to use your own';

  @override
  String get createARoom => 'Create a room';

  @override
  String get createRoomButton => 'Create Room';

  @override
  String get joinARoom => 'Join a room';

  @override
  String get roomCode => 'Room code';

  @override
  String get join => 'Join';

  @override
  String get chooseYourCharacter => 'Choose your character';

  @override
  String get pace => 'Pace';

  @override
  String get paceFast => 'Fast';

  @override
  String get paceStandard => 'Standard';

  @override
  String get paceRelaxed => 'Relaxed';

  @override
  String paceCaption(int turn, int call) {
    return '${turn}s per turn · ${call}s to call';
  }

  @override
  String get minimumFaanToWin => 'Minimum faan to win';

  @override
  String get minimumTaiToWin => 'Minimum tai to win';

  @override
  String get roomCodeShare => 'Room code — share this with the other players';

  @override
  String get copyCode => 'Copy code';

  @override
  String get roomCodeCopied => 'Room code copied';

  @override
  String roomFaanMin(int n) {
    return '$n-faan min';
  }

  @override
  String roomTaiMin(int n) {
    return '$n-tai min';
  }

  @override
  String get roomFullGame => 'full game';

  @override
  String get roomEastOnly => 'East-only';

  @override
  String roomClocks(int turn, int call) {
    return '${turn}s turn · ${call}s call';
  }

  @override
  String get startGameBots => 'Start Game — bots fill any empty seats';

  @override
  String get waitingForHost => 'Waiting for the host to start…';

  @override
  String get leaveRoomButton => 'Leave Room';

  @override
  String get emptySeat => 'Empty seat';

  @override
  String get host => 'HOST';

  @override
  String get rejoiningGame => 'Rejoining your game…';

  @override
  String gameStillGoing(String code) {
    return 'Your game in room $code is still going.';
  }

  @override
  String get rejoin => 'Rejoin';

  @override
  String get leaveGameTitle => 'Leave this game?';

  @override
  String get leaveGameBody =>
      'A bot plays your seat until you come back — Rejoin is on the main menu while the game is on.';

  @override
  String get noPauseOnlineHint =>
      'Online games can\'t be paused. Pick Relaxed for more time per turn.';

  @override
  String get noPauseOnlineTooltip =>
      'Online games can\'t be paused. If you need to step away, a bot covers your seat after a timeout or disconnect, and you can rejoin from the main menu.';

  @override
  String get smallWindowHint =>
      'The window is small, so the toolbar is in the Menu button by your hand. Enlarge the window for the full toolbar.';

  @override
  String get smallWindowHintOnline =>
      'The window is small, so sound, language and your ID are in the Menu button by your hand. Enlarge the window for the full toolbar.';

  @override
  String get stay => 'Stay';

  @override
  String get leave => 'Leave';

  @override
  String get leaveRoom => 'Leave room';

  @override
  String get clientId => 'Client ID';

  @override
  String nowBotControlled(String name) {
    return '$name is now bot-controlled';
  }

  @override
  String get noGuideOnlineTooltip =>
      'TileSensor sits out multiplayer, so no seat gets a guide the others lack.\nPlay single player to have me along!';

  @override
  String roomLabel(String code) {
    return 'Room $code';
  }

  @override
  String get connectionLost => 'Connection lost — reconnecting…';

  @override
  String get backToStart => 'Back to start';

  @override
  String get errorNotSeated => 'you are not seated in this room';

  @override
  String get errorSeatBotControlled => 'this seat is bot-controlled';

  @override
  String get errorMissingGuestId => 'missing guestId';

  @override
  String get errorServerFull => 'server is full, try again shortly';

  @override
  String get errorMissingRoom => 'missing roomCode or guestId';

  @override
  String get errorRoomNotFound => 'room not found';

  @override
  String get errorRoomStarted => 'that room has already started';

  @override
  String get errorRoomFull => 'room is full';

  @override
  String get errorNotHost => 'only the host can start the game';

  @override
  String get errorRoomGone => 'room no longer exists';

  @override
  String get errorUnknownType => 'unknown message type';

  @override
  String get errorMalformed => 'malformed message';

  @override
  String get errorBadRequest => 'bad request';

  @override
  String get errorIllegalAction =>
      'This move is unavailable for your current turn.';

  @override
  String get errorNoActionExpected =>
      'Your turn or call window has already closed.';

  @override
  String get errorGameEnded => 'That game has ended';

  @override
  String get guideTipTitle => 'GUIDE\n';

  @override
  String get guideGreen => 'Green tile';

  @override
  String get guideGreenBody => 'the recommended discard';

  @override
  String get guideYellow => 'Yellow tile';

  @override
  String get guideYellowBody => 'the tile you just drew';

  @override
  String get guidePause => 'pause the game';

  @override
  String get guideHover => '\nHover a heading or a dial for what it means.';

  @override
  String get tipAutoTitle => 'AUTO-PLAY\n';

  @override
  String get tipAutoBody =>
      'Who Auto-Play follows for your seat, and whose order the rows below are sorted in.\n';

  @override
  String get tipAutoChoices =>
      '• TileSense (default): the guide; its recommendation is on top.\n• Model: Model plays your seat, and its preferred move is on top. Any decision Model can\'t answer is played by the guide.';

  @override
  String get tipEvTitle => 'TILESENSE EV\n';

  @override
  String get tipFinishTitle => 'CHANCE OF FINISHING';

  @override
  String get tipFinishBody =>
      'Odds you win before the hand ends. More live tiles and more draws left raise it.\n';

  @override
  String get tipFinishMore =>
      'hover Ukeire · tap the EV (HMR) number for the chart';

  @override
  String get tipPayoutTitle => 'WHAT THE WIN PAYS';

  @override
  String get tipPayoutTw =>
      'A flat point total, the same from every payer, plus a dealer-streak bonus. Exact once ready; before that, estimated from the patterns shown.\n';

  @override
  String get tipPayoutHk =>
      'Faan as chips. Exact once ready; before that, estimated from the patterns shown.\n';

  @override
  String get tipPayoutRiichi =>
      'Points if it lands, plus honba and riichi sticks. Exact once tenpai; an estimate before.\n';

  @override
  String get tipPayoutMore => 'tap the EV (HMR) number for the working';

  @override
  String get tipCutTitle => 'WHAT THE CUT RISKS';

  @override
  String get tipCutChinese =>
      'Estimated loss to an opponent with 3+ exposed sets. No tile is fully safe.\n';

  @override
  String get tipCutRiichi =>
      'The riichi stick (lost unless you win). Against a live riichi, also how often this tile deals in and the turns it commits you to.\n';

  @override
  String get tipCutMore => 'hover Risk and Safety';

  @override
  String get tipFocusTitle => 'FOCUS';

  @override
  String get tipFocusBody =>
      'Speed pays some payout for a better chance of finishing. Balanced adds no tilt.\n';

  @override
  String get tipFocusMore => 'hover FOCUS';

  @override
  String get tipFocusPlacementMore =>
      'hover FOCUS · STRATEGY and Placement for the rest';

  @override
  String get tipEvHigher =>
      '\nHigher is better. A dangerous, cheap cut can go negative.';

  @override
  String get tipOrdinaryWide => 'Wider than ordinary';

  @override
  String get tipOrdinaryWideBody =>
      'steps forward faster, but never faster than an ordinary hand';

  @override
  String get tipOrdinaryTitle => 'AN ORDINARY HAND HAS';

  @override
  String get tipShantenLabel => 'Shanten';

  @override
  String get tipUkeireLabel => 'Ukeire';

  @override
  String get tipAwayLabel => 'Away';

  @override
  String get tipAcceptsLabel => 'Accepts';

  @override
  String get tipOrdinaryNote =>
      '\nMeans, not medians: the average ukeire of the best discard at each shanten, measured over simulated solo games by a greedy efficiency player (no defence, no calls).';

  @override
  String get tipSafetyTitle => 'SAFETY\n';

  @override
  String get tipSafetyChinese =>
      'How risky a tile is to cut against an opponent with an exposed hand. Higher = safer.\n';

  @override
  String get tipSafetyRiichi =>
      'How safe a tile is to cut against a riichi. 0 = dangerous, 15 = genbutsu.\n';

  @override
  String get tipNeverCertain => 'Never certain';

  @override
  String get tipNeverCertainBody =>
      'with no furiten, a tile an opponent discarded can still win';

  @override
  String get tipRatedWhen => 'Rated when';

  @override
  String get tipGenbutsu => 'Genbutsu';

  @override
  String get tipGenbutsuBody =>
      'a tile that player discarded, or that passed them after their riichi, cannot win their hand';

  @override
  String get tipSuji => 'Suji';

  @override
  String get tipSujiBody =>
      'a tile three away from one they discarded is safer';

  @override
  String get tipRatedRiichi =>
      'someone is in riichi — otherwise the column shows —';

  @override
  String get tipDealInTitle => 'CHANCE A CUT DEALS IN';

  @override
  String get tipRating => 'Rating';

  @override
  String get tipTile => 'Tile';

  @override
  String get tipDealsIn => 'Deals in';

  @override
  String get tipRating15 => 'Genbutsu — already discarded by that player';

  @override
  String get tipRating13 => 'Honor, 1 live';

  @override
  String get tipRating12 => 'Double suji';

  @override
  String get tipRating11 => 'Suji terminal';

  @override
  String get tipRating9 => 'Honor, 2 live';

  @override
  String get tipRating8 => 'No-chance tile';

  @override
  String get tipRating7 => 'Half suji';

  @override
  String get tipRating6 => 'Suji 2/3/7/8, or honor with 3 live';

  @override
  String get tipRating3 => 'Non-suji 2/3/7/8';

  @override
  String get tipRating2 => 'Non-suji middle tile';

  @override
  String get tipHkRating14 => 'Honor, none unseen';

  @override
  String get tipHkRating11 => 'Honor, 1 unseen';

  @override
  String get tipHkRating6 => 'Honor, 2 or more unseen';

  @override
  String get tipHkRating5 => 'Terminal';

  @override
  String get tipHkRating3 => 'Suit tile';

  @override
  String get tipRiskTitle => 'RISK\n';

  @override
  String get tipDealInChance => 'Deal-in chance';

  @override
  String get tipDealInChanceBody => 'from the tile\'s Safety rating';

  @override
  String get tipDealInCost => 'Deal-in cost';

  @override
  String get tipStyleWeight => 'Style weight';

  @override
  String get tipLaterTurns => 'Later turns';

  @override
  String get tipHowLong => 'How long';

  @override
  String get tipChineseHorizon =>
      'the hand\'s own expected length; a tile with no risk commits you to nothing';

  @override
  String get tipFormula => 'FORMULA';

  @override
  String get tipDetailTitle => 'DETAIL\n';

  @override
  String get tipDetailBody => 'Why this tile has the Safety rating it does.\n';

  @override
  String get tipShows => 'Shows';

  @override
  String get tipShowsBody =>
      'genbutsu, suji, honor with copies left, and so on';

  @override
  String get tipEmpty => 'Empty';

  @override
  String get tipEmptyBody =>
      'nobody is being defended against, so there is nothing to explain';

  @override
  String get tipPlacementTitle => 'PLACEMENT\n';

  @override
  String get tipPlacementBody =>
      'How a line moves your chance of finishing above the other three seats.\n';

  @override
  String get tipUses => 'Uses';

  @override
  String get tipUsesBody =>
      'the scores on the table and the hands left right now';

  @override
  String get tipNotPoints => 'Not points';

  @override
  String get tipNotPointsBody =>
      'scaled up ×1,000 so it reads at a glance; only its order against the other lines means anything';

  @override
  String get tipHeuristic => 'A heuristic';

  @override
  String get tipHeuristicBody => 'not a simulation';

  @override
  String get tipWorthTitle => 'WHAT 8,000 POINTS IS WORTH';

  @override
  String get tipSituation => 'Situation';

  @override
  String get tipHandsLeft => 'Hands left';

  @override
  String get tipEven => 'Even table';

  @override
  String get tipLead => 'Big lead';

  @override
  String get tipBehind => 'Far behind';

  @override
  String get tipEvenLast => 'Even table, last hand';

  @override
  String get tipLeadLast => 'Big lead, last hand';

  @override
  String get tipPlacementNote =>
      '\nPoints matter most in a close race and late in the game, and least when you are comfortably ahead.\n';

  @override
  String get tipNoWin => 'This line has no winning hand to score yet.\n';

  @override
  String get tipRiskRow => 'risk of this cut';

  @override
  String get tipFinishRow => 'chance of finishing';

  @override
  String get tipPayoutRow => 'what the win pays';

  @override
  String get tipSticksRow => 'honba and sticks';

  @override
  String get tipAverageRow => 'so on average';

  @override
  String get tipLockRow => 'less riichi lock-in';

  @override
  String get tipDealInRow => 'less deal-in risk';

  @override
  String get tipCommitRow => 'less turns committed';

  @override
  String get tipHmrBody =>
      'A plain comparison figure — it never changes the recommendation.\n';

  @override
  String get tipHmrExcludes =>
      '\nNo honba or sticks, no risk costs, no Style or Focus tilt.\n';

  @override
  String get tipHmrSource => '\nMirrors the \"E.V.\" stat in ';

  @override
  String get tipHmrSourceBody =>
      ', a solo tsumo-only trainer: points won ÷ hands played, which is win rate × average win.';

  @override
  String get tipYakuBody =>
      'Each bar: of the times this line wins, the share that include that yaku. One win usually has several yaku, so the bars don\'t add up to 100%. 100% means every win has it; Riichi is 100% when the plan is to riichi.\n\nMultiply by the chance to win for the overall odds.\n\nDora aren\'t yaku, so they\'re shown separately as the average extra han.\n\n≈ marks an estimate: short of tenpai, the guide assumes you keep cutting for the widest hand and scores the likeliest ready hands that leads to. It doesn\'t plan around yaku you\'d have to steer toward (yakuhai, flushes), so those can read low. More than 3 tiles away, nothing is shown yet.';

  @override
  String get tipMortalBody =>
      'What Model, a trained mahjong AI, would do in your seat, seeing only what your seat can see. ★ marks its discard (★R: it would declare riichi first); the numbers are its order of preference among the rest. Its pick is outlined in red and the guide\'s filled green; green with a red outline means they agree.\n\n';

  @override
  String get tipMortalAuto =>
      'With AUTO-PLAY on Model, Auto-Play plays these moves and the rows follow Model\'s order; on TileSense (the default) they follow the guide\'s, and this is a second opinion. The green tile is always the guide\'s pick. Whenever Model can\'t answer, the guide decides.\n\n';

  @override
  String get tipMortalSource =>
      'Riichi, single player. Mortal and its weights are AGPL-3.0 — source: github.com/Equim-chan/Mortal; the service that runs it: github.com/eric-r-xu/TileSense (mortal_sidecar).';

  @override
  String get tipYakuTitle => 'YAKU\n';

  @override
  String tipEvAverage(String unit) {
    return 'The average $unit this discard is worth to you (EV = Expected Value).\n';
  }

  @override
  String tipShantenBody(String ready) {
    return 'How many tiles you are from a ready hand (0 means $ready).';
  }

  @override
  String tipUkeireBody(String effect) {
    return 'Live tiles that $effect — how many draws help.\n';
  }

  @override
  String tipThreatSets(String count) {
    return 'an opponent shows $count or more exposed sets — otherwise the column shows —';
  }

  @override
  String tipChineseCost(String cost, String unit) {
    return '\nA deal-in is charged $cost $unit.';
  }

  @override
  String tipRiichiCost(String cost, String dealerCost) {
    return '$cost points ($dealerCost to a dealer), plus 300 a honba';
  }

  @override
  String tipRiichiCostNote(String cost, String dealerCost) {
    return '\nA deal-in costs $cost ($dealerCost to a dealer), plus 300 a honba.';
  }

  @override
  String tipRiskBody(String unit) {
    return '$unit taken off EV for the danger of this cut.\n';
  }

  @override
  String tipStyleWeights(String weights, String styles) {
    return '×$weights for $styles';
  }

  @override
  String tipCommitPercent(String percent) {
    return '$percent% of the charge again for each turn the cut commits you to';
  }

  @override
  String tipRiichiHorizon(String turns) {
    return 'as long as the riichi lasts, about $turns of your discards; a genbutsu cut commits you to nothing';
  }

  @override
  String tipThisCut(String tile) {
    return '\nTHIS CUT — $tile\n';
  }

  @override
  String tipFocusTilt(String focus) {
    return '$focus tilt';
  }

  @override
  String tipRankOrder(String name, String direction) {
    return '$name ($direction first)';
  }

  @override
  String tipRankDirection(String direction) {
    return '\n\n$direction is better — the arrow on the heading. ';
  }

  @override
  String tipRankBody(String first, String second, String third) {
    return 'Discards are ranked by $first, then $second, then $third; values count as equal when they show the same number. The green tile is the top of that order, and every tile equal to it on all three is green too.';
  }

  @override
  String get tipReady => 'ready';

  @override
  String get tipTenpai => 'tenpai';

  @override
  String get tipCloser => 'bring you closer to ready';

  @override
  String get tipReduce => 'reduce shanten';

  @override
  String get tipHigher => 'Higher';

  @override
  String get tipLower => 'Lower';

  @override
  String get tipHigherFirst => 'higher';

  @override
  String get tipLowerFirst => 'lower';

  @override
  String get tipPlacementLabel => 'Placement';

  @override
  String get tipPointsUnit => 'points';

  @override
  String get tipChipsUnit => 'chips';

  @override
  String get tipBalanced => 'Balanced';

  @override
  String get tipSpeed => 'Speed';

  @override
  String get tipAggressive => 'Aggressive';

  @override
  String get tipPoints => 'Points';

  @override
  String get tipDefensive => 'Defensive';

  @override
  String get mathChance => 'chance';

  @override
  String get mathFinish => 'finish';

  @override
  String get mathPayout => 'payout';

  @override
  String get mathWin => 'win';

  @override
  String get mathRisk => 'risk';

  @override
  String get mathCut => 'cut';

  @override
  String get mathDealIn => 'deal-in';

  @override
  String get mathCost => 'cost';

  @override
  String get mathWeight => 'weight';

  @override
  String get mathStyle => 'style';

  @override
  String get mathCharge => 'charge';

  @override
  String get mathLaterTurns => 'later turns';

  @override
  String get mathWorth => 'worth';

  @override
  String get mathGain => 'gain';

  @override
  String get mathScore => 'score';

  @override
  String get mathOthers => '3 other seats';

  @override
  String get mathTheirs => 'theirs';

  @override
  String get mathSpread => 'spread';

  @override
  String get mathHandsLeft => 'hands left';

  @override
  String get mathLogistic => 'logistic';

  @override
  String mascotIntro(String mascot, String app) {
    return 'I\'m $mascot: part prairie dog, part axolotl.\nI pick your best discards and calls.\nTurn on Auto-Play and I\'ll play your seat.\nMisplayed? Take it back and try again.\nPlay along and level up your $app.';
  }

  @override
  String get rulesetMcr => 'MCR';

  @override
  String get rulesetSubtitleMcr => '8 fan minimum';

  @override
  String get mcrFullGame => 'Full game · 16 hands';

  @override
  String get mcrPractice => 'East practice · 4 hands';

  @override
  String mcrScoreTotal(int fan, int flowers, int gain) {
    return '$fan fan + $flowers flowers · +$gain points';
  }

  @override
  String yakuLineMcr(String name, int n) {
    return '$name  $n fan';
  }

  @override
  String get tipPayoutMcr =>
      'Fan plus flowers (F): the discarder pays F + 8 and the others 8 each, or everyone pays F + 8 on a self-draw. Exact once ready, where only waits worth 8 fan without flowers can win; before that, an estimate.\n';

  @override
  String get rulesetSichuan => 'Sichuan';

  @override
  String get rulesetSubtitleSichuan => 'void suit, no chows';

  @override
  String get sichuanFullGame => 'Full game · 8 hands';

  @override
  String get sichuanPractice => 'Practice · 4 hands';

  @override
  String get voidSuitTitle => 'Choose your void suit';

  @override
  String get voidSuitHint =>
      'A hand holding this suit can\'t win, and any left after a draw incurs a large penalty.';

  @override
  String get voidSuitWaiting => 'Waiting for the other players to choose…';

  @override
  String get suitMan => 'Characters';

  @override
  String get suitPin => 'Dots';

  @override
  String get suitSou => 'Bamboo';

  @override
  String get voidSuitSuggested => 'Suggested';

  @override
  String voidSuitBadge(String suit) {
    return 'Void: $suit';
  }

  @override
  String get voidSuitUnknown => 'Void: ?';

  @override
  String get voidNote =>
      'Can\'t win holding your void suit; any left after a draw is a large penalty';

  @override
  String get huOutBadge => 'HU';

  @override
  String get sichuanPayHu => 'Hu';

  @override
  String get sichuanPayKong => 'Kong';

  @override
  String get sichuanPayReady => 'Unready pays ready';

  @override
  String get sichuanPayPenalty => 'Void-suit penalty';

  @override
  String get resultWallEnds => 'Wall ends';

  @override
  String get resultThreeHu => 'Three players out';

  @override
  String get scRoot => 'Root';

  @override
  String get scAllPungs => 'All Pungs';

  @override
  String get scFullFlush => 'Full Flush';

  @override
  String get scSevenPairs => 'Seven Pairs';

  @override
  String get scGoldenSingleWait => 'Golden Single Wait';

  @override
  String get scWinAfterKong => 'Win after Kong';

  @override
  String get scRobbingTheKong => 'Robbing the Kong';

  @override
  String get scShootAfterKong => 'Shoot after Kong';

  @override
  String get scUnderTheSea => 'Under the Sea';

  @override
  String statusHandNumber(int n) {
    return 'Hand $n';
  }

  @override
  String sichuanScoreTotal(int fan, int value) {
    return '$fan fan · hand value $value';
  }

  @override
  String get learnToPlay => 'Learn to play';

  @override
  String get learnNewLink => 'New to mahjong? Learn to play';

  @override
  String learnStepOf(int current, int total) {
    return '$current of $total';
  }

  @override
  String get learnNext => 'Next';

  @override
  String get learnSkip => 'Skip';

  @override
  String get learnDone => 'Let\'s play';

  @override
  String get learnGoalTitle => 'The goal';

  @override
  String get learnGoalBody =>
      'Build a hand of 14 tiles made of four sets plus one pair. Each turn you draw a tile and discard one, working toward that shape. The first player to complete it wins the hand.';

  @override
  String get learnTilesTitle => 'The tiles';

  @override
  String get learnTilesBody =>
      'There are three suits numbered 1 to 9 (characters, dots and bamboo), plus four winds and three dragons. Some rulesets, Hong Kong among them, add flower tiles: they score a bonus and are replaced from the wall.';

  @override
  String get learnSetsTitle => 'Sets and calls';

  @override
  String get learnSetsBody =>
      'A set is a run of three in one suit (a chow), three identical tiles (a pong), or four identical tiles (a kong). You can claim another player\'s discard to finish a set, and a chow only from the player on your left. A claimed set is shown face up.';

  @override
  String get learnWinTitle => 'Winning';

  @override
  String get learnWinBodyHongKong =>
      'Complete four sets and a pair, by drawing the last tile yourself or claiming a discard, and you win. With the default minimum of 0 faan, any complete hand wins, even the simplest. The guide at the table shows how far you are from a win.';

  @override
  String learnWinBodyOther(String rules) {
    return 'Complete four sets and a pair to win, as long as the hand also meets $rules\'s own requirements. The guide at the table shows how far you are from a win.';
  }

  @override
  String get guideViewSimple => 'Simple';

  @override
  String get guideViewFull => 'Full';

  @override
  String get guideViewToFullTip =>
      'Simple guide. Tap for the full table (shanten, EV, safety).';

  @override
  String get guideViewToSimpleTip => 'Full guide. Tap for the simple view.';

  @override
  String get guideStatusComplete => 'Your hand is complete!';

  @override
  String get guideBestDiscard => 'Best discard';

  @override
  String get guideOtherChoices => 'OTHER CHOICES';

  @override
  String get guideOutlookWins => 'Completes your hand!';

  @override
  String guideOutlookWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tiles',
      one: '1 tile',
    );
    return 'Leaves you waiting for $_temp0 to win.';
  }

  @override
  String guideOutlookOnTrack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n helpful tiles',
      one: '1 helpful tile',
    );
    return 'Keeps you on track, with $_temp0 left.';
  }

  @override
  String get guideOutlookFurther => 'Moves you further from winning.';

  @override
  String get guideCallTake => 'The guide would claim this tile.';

  @override
  String get guideCallPass => 'The guide would pass on this tile.';

  @override
  String handPromptWin(String tile, String call) {
    return 'You can win with the $tile! Tap $call.';
  }

  @override
  String handPromptTsumo(String call) {
    return 'Your hand is complete! Tap $call.';
  }

  @override
  String handPromptCall(String tile, String calls) {
    return 'You can $calls the $tile, or pass.';
  }

  @override
  String get handPromptDiscard => 'Your turn: tap a tile to discard it.';

  @override
  String guideAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tiles',
      one: '1 tile',
    );
    return '$_temp0 away from winning';
  }

  @override
  String guideWinningTiles(int n) {
    return 'Winning tiles · $n left';
  }

  @override
  String get guideOutlookOnTrackFar => 'Keeps you on track.';

  @override
  String get glossaryTitle => 'Glossary';

  @override
  String get glossarySearchHint => 'Search terms';

  @override
  String get glossaryNoMatch => 'No terms match your search.';

  @override
  String get glossaryUnitHan => 'Han';

  @override
  String get glossaryUnitFaan => 'Faan';

  @override
  String get glossaryUnitTai => 'Tai';

  @override
  String get glossaryUnitFan => 'Fan';

  @override
  String get glossaryTermSet => 'Set';

  @override
  String get glossaryDefSet =>
      'Three tiles that go together: a run of three in one suit, or three identical tiles. Four identical tiles also count, as a kong.';

  @override
  String get glossaryTermPair => 'Pair';

  @override
  String get glossaryDefPair =>
      'Two identical tiles. A winning hand is four sets and exactly one pair.';

  @override
  String get glossaryDefChi =>
      'Claim another player\'s discard to finish a run of three in one suit. Only from the player on your left; the set is then shown face up.';

  @override
  String get glossaryDefPon =>
      'Claim a discard that matches two tiles in your hand, from any player, to make three of a kind. The set is shown face up.';

  @override
  String get glossaryDefKan =>
      'Four identical tiles. You then draw a replacement tile from the end of the wall.';

  @override
  String get glossaryTermDiscard => 'Discard';

  @override
  String get glossaryDefDiscard =>
      'The tile you throw away at the end of your turn, face up in front of you. Other players may be able to claim it.';

  @override
  String get glossaryDefTsumo => 'Winning on a tile you drew yourself.';

  @override
  String get glossaryDefRon => 'Winning on a tile another player discarded.';

  @override
  String get glossaryTermDealer => 'Dealer';

  @override
  String get glossaryDefDealer =>
      'The player seated East, who plays first. Winning usually lets the dealer keep the seat for another hand.';

  @override
  String get glossaryTermWinds => 'Winds';

  @override
  String get glossaryDefWinds =>
      'Four tiles: East, South, West and North. They also name the seats and the round, and a set of your own seat wind or the round wind can be worth extra.';

  @override
  String get glossaryTermDragons => 'Dragons';

  @override
  String get glossaryDefDragons =>
      'Three tiles: White, Green and Red. A set of any dragon is worth extra.';

  @override
  String get glossaryTermFlowers => 'Flowers';

  @override
  String get glossaryDefFlowers =>
      'Bonus tiles. When you draw one, you show it and take a replacement from the wall. Each one can add to a winning hand\'s score.';

  @override
  String get glossaryTermVoid => 'Void suit';

  @override
  String get glossaryDefVoid =>
      'You give up one of the three suits at the start. A hand holding any of it can\'t win, and any left after a draw incurs a large penalty.';

  @override
  String get glossaryDefScore =>
      'What a winning hand earns. More means a more valuable hand. Some tables set a minimum a hand must reach before it can win.';

  @override
  String get glossaryTermRiichi => 'Riichi';

  @override
  String get glossaryDefRiichi =>
      'Declare a closed hand one tile from winning by betting 1,000 points. Your hand is then locked: you can only discard each tile you draw. It earns extra score.';

  @override
  String get glossaryTermDora => 'Dora';

  @override
  String get glossaryDefDora =>
      'Bonus tiles chosen by an indicator tile on the table. Each one in a winning hand adds a han.';

  @override
  String get glossaryTermFuriten => 'Furiten';

  @override
  String get glossaryDefFuriten =>
      'You can\'t win off a discard if a tile that would complete your hand is among your own discards. A self-draw still wins.';

  @override
  String get glossaryTermReady => 'Ready hand';

  @override
  String get glossaryDefReady =>
      'A hand one tile from winning. The guide shows which tiles would finish it.';

  @override
  String get glossaryTermAway => 'Tiles away';

  @override
  String get glossaryDefAway =>
      'How many more tiles your hand needs before it can win. One tile away means ready. The guide\'s meter and its Away or Shanten column show it.';

  @override
  String get glossaryTermHelpful => 'Helpful tiles';

  @override
  String get glossaryDefHelpful =>
      'Tiles you could draw that move your hand closer to winning. The guide counts how many are still unseen.';

  @override
  String get learnTile => 'Learn / Train';

  @override
  String get moreTile => 'More';

  @override
  String get practiceTitle => 'Practice';

  @override
  String get practiceLink => 'Practice hands';

  @override
  String practiceProgress(int current, int total) {
    return '$current of $total';
  }

  @override
  String get practiceAskWin =>
      'This hand is one tile from winning. Which tile completes it?';

  @override
  String get practiceAskDiscard =>
      'You\'ve drawn a tile. Which discard leaves you one tile from winning?';

  @override
  String get practiceAskClaim => 'What can you do with this discard?';

  @override
  String practiceDiscardedBy(String seat) {
    return 'Discarded by: $seat';
  }

  @override
  String get practiceYourHand => 'Your hand';

  @override
  String get practiceCorrect => 'Correct!';

  @override
  String get practiceWrong => 'Not quite.';

  @override
  String get practiceNext => 'Next';

  @override
  String get practiceSeeResults => 'See results';

  @override
  String practiceResult(int score, int total) {
    return 'You got $score of $total right.';
  }

  @override
  String get practiceAgain => 'Try again';

  @override
  String get practiceOptionPass => 'Pass';

  @override
  String get practiceWhyW1 =>
      'Three sets and the pair 55s are done. The 1p and 3p need a 2p in the middle to make the run 1-2-3.';

  @override
  String get practiceWhyW2 =>
      'The 1p and 2p can only become 1-2-3, so only a 3p wins. A wait on the edge like this has just one winning tile.';

  @override
  String get practiceWhyW3 =>
      'Four sets are done. The single 5s needs a second 5s to make the pair, so only a 5s wins.';

  @override
  String get practiceWhyD1 =>
      'Three sets, the pair 66p and 3p-4p all work together. The lone 9s joins nothing, so throw it: you\'re then one tile from winning, waiting for a 2p or a 5p.';

  @override
  String get practiceWhyD2 =>
      'The East tile joins nothing. Throw it and the 1s-2s waits for a 3s to finish.';

  @override
  String get practiceWhyD3 =>
      'The lone West joins nothing. Throw it and the 7s-8s waits for a 6s or a 9s.';

  @override
  String practiceWhyC1(String call) {
    return 'You hold two 5p, and a third from any player makes three of a kind. That is a $call.';
  }

  @override
  String practiceWhyC2(String call) {
    return 'The player on your left discarded the 5p, and it fits between your 4p and 6p to make a run. That is a $call.';
  }

  @override
  String get practiceWhyC3 =>
      'A run can only be claimed from the player on your left. This 5p came from someone else, so you can\'t use it for a run. Pass.';

  @override
  String get practiceWhyC4 =>
      'Nothing in your hand pairs with the East tile or forms a run with it, so there is nothing to claim. Pass.';

  @override
  String get practiceChoices => 'Choose a tile';

  @override
  String get practiceLegend => 'm = characters, p = dots, s = bamboo';

  @override
  String nudgeFullGuide(int n) {
    return 'You\'ve won $n hands. Ready for more detail? The full guide shows the numbers behind each suggestion.';
  }

  @override
  String get nudgeFullGuideAction => 'Show the full guide';

  @override
  String nudgeMinimum(int n) {
    return 'You\'ve won $n hands. Try a 1 faan minimum: a hand now needs a little extra to win.';
  }

  @override
  String get nudgeMinimumAction => 'Use a 1 faan minimum';

  @override
  String nudgeRuleset(int n, String rules) {
    return 'You\'ve won $n hands. Ready for a new challenge? Try $rules.';
  }

  @override
  String nudgeRulesetAction(String rules) {
    return 'Switch to $rules';
  }

  @override
  String get nudgeNotNow => 'Not now';

  @override
  String get nudgeStop => 'Stop suggesting';

  @override
  String get quizTitle => 'What would TileSensor do?';

  @override
  String get quizAskDiscard =>
      'It\'s your turn and you\'ve drawn. What do you do?';

  @override
  String quizAskCall(String seat) {
    return '$seat just discarded. What do you do?';
  }

  @override
  String get quizDiscard => 'Discard';

  @override
  String get quizRiichi => 'Riichi';

  @override
  String get quizYourHand => 'Your hand';

  @override
  String get quizChoose => 'Choose one';

  @override
  String get quizYouPicked => 'You picked';

  @override
  String get quizBestMove => 'Best move';

  @override
  String get quizAgree => 'TileSense and Model agree';

  @override
  String get quizTileSenseSays => 'Why TileSense likes it';

  @override
  String get quizMortalSays => 'What Model says';

  @override
  String get quizShanten => 'Shanten';

  @override
  String get quizUkeire => 'Ukeire';

  @override
  String get quizEv => 'EV';

  @override
  String get quizRisk => 'Risk';

  @override
  String quizMortalRank(int rank, int total) {
    return 'Model ranks your pick $rank of $total.';
  }

  @override
  String get quizMortalPicked => 'Model picked this too.';

  @override
  String get quizMortalRankFirst => 'Model\'s top pick.';

  @override
  String get quizMortalKan => 'Model declares the kan here too.';

  @override
  String get quizMortalNoKan => 'Model does not declare a kan here.';

  @override
  String get quizMortalNote =>
      'Model does not explain its choices; this is its ranking.';

  @override
  String get quizSeat => 'Seat';

  @override
  String get quizDora => 'Dora indicator';

  @override
  String quizProgress(int number, int total) {
    return 'Question $number of $total';
  }

  @override
  String get quizNext => 'Next question';

  @override
  String get quizSeeResults => 'See today\'s results';

  @override
  String get quizResultsTitle => 'Today\'s quiz is done';

  @override
  String quizResultsScore(int right, int total) {
    return 'You got $right of $total right.';
  }

  @override
  String get quizDone => 'Come back tomorrow for new puzzles.';

  @override
  String get quizLoadFailed => 'Today\'s puzzle could not be loaded.';

  @override
  String get quizLink => 'Daily quiz';

  @override
  String get quizCardToday => 'Today\'s puzzles are ready';

  @override
  String get quizCardDone => 'Done for today. Back tomorrow!';

  @override
  String get loadingQuiz => 'Loading the daily quiz…';

  @override
  String get quizDama => 'Dama';

  @override
  String get quizAskRiichi =>
      'That cut leaves you ready. Riichi, or stay quiet (dama)?';

  @override
  String get quizMortalRiichi => 'Model declares riichi here.';

  @override
  String get quizMortalDama => 'Model stays quiet (dama) here.';

  @override
  String get quizSituation => 'The situation';

  @override
  String quizRoundLine(String wind, int hand, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left hands left',
      one: 'the last hand',
    );
    return '$wind $hand: $_temp0.';
  }

  @override
  String get quizStageEarly => 'Early in the hand';

  @override
  String get quizStageMiddle => 'Midway through the hand';

  @override
  String get quizStageLate => 'Late in the hand';

  @override
  String quizTimingLine(String stage, int wall) {
    return '$stage: $wall tiles left in the wall.';
  }

  @override
  String get quizDealerYes =>
      'You are the dealer: a win pays half again as much and the deal stays with you.';

  @override
  String get quizDealerNo => 'You are not the dealer.';

  @override
  String quizPlaceEven(String points) {
    return 'Scores are level at $points, so placement is not in play.';
  }

  @override
  String quizPlaceLead(int rank, String lead) {
    return 'Placement: $rank of 4, $lead points ahead of the next seat.';
  }

  @override
  String quizPlaceBehind(int rank, String gap) {
    return 'Placement: $rank of 4, $gap points behind 1st.';
  }

  @override
  String quizThreat(String seat, int turns) {
    String _temp0 = intl.Intl.pluralLogic(
      turns,
      locale: localeName,
      other: '$turns turns ago',
      one: 'this turn',
    );
    return '$seat is in riichi, declared $_temp0.';
  }

  @override
  String get quizNoThreat => 'Nobody else is in riichi.';

  @override
  String get quizFocusPlacement =>
      'Final hands: TileSense weighs how each option moves your finishing place, not just your points.';

  @override
  String get quizFocusPoints =>
      'Plenty of hands left: TileSense plays for points.';

  @override
  String get quizGoalPlacement => 'Goal: improve final placement';

  @override
  String get quizGoalPoints => 'Goal: maximize points';

  @override
  String get quizTsumogiriLegend =>
      'Greyed tiles were cut straight from the draw (tsumogiri).';

  @override
  String get rulesetSanma => 'Sanma';

  @override
  String get rulesetSanmaLong => 'Sanma (3-player riichi mahjong)';

  @override
  String get rulesetSubtitleSanma => '3 players, no 2–8 Characters';

  @override
  String get sanmaTooltip =>
      'Sanma (三麻) is 3-player riichi mahjong: three players, 108 tiles (the 2–8 Characters are removed), no chi, and North tiles set aside as kita for an extra dora.';

  @override
  String rulesWeb(String rules) {
    return '$rules rules (web)';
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
  String get emptySeatSanma => 'No player: sanma is played by three';

  @override
  String hanchanOnTooltipSanma(String caveat) {
    return 'Hanchan — East and South (半庄) rounds of 3-player sanma, 6+ hands (3 a round, one per player).\n$caveat\nTap for East only (东风战), 3+ hands.';
  }

  @override
  String eastOnlyTooltipSanma(String caveat) {
    return 'East only (东风战/tonpuusen) — the East round of 3-player sanma, 3+ hands.\n$caveat\nTap for hanchan (半庄): East and South, 6+ hands.';
  }

  @override
  String get glossaryTermSanma => 'Sanma';

  @override
  String get glossaryDefSanma =>
      'Three-player riichi mahjong (三麻). The 2–8 Characters are taken out, leaving 108 tiles; there is no chi; seats go East, South, West; everyone starts on 35,000. A self-draw is paid by the two others only, so it is worth less than the same hand by ron.';

  @override
  String get glossaryTermKita => 'Kita (North set aside)';

  @override
  String get glossaryDefKita =>
      'In sanma, a North can be set aside instead of kept: it counts as a dora, and you draw a replacement from the dead wall. An opponent may ron it.';

  @override
  String get quizNoneSanma =>
      'There is no daily quiz for Sanma yet. Switch to Riichi or Hong Kong to play it.';

  @override
  String get tourHandTitle => 'Your hand';

  @override
  String get tourHandBody =>
      'Tap a tile to raise it, then tap it again to discard it. To rearrange your hand, press and hold a tile, then drag it to a new spot.';

  @override
  String get tourButtonsTitle => 'The buttons beside your hand';

  @override
  String get tourButtonsBody =>
      'Four switches for how your hand plays. Each is filled in when it is on.';

  @override
  String get tourLegendSortBody =>
      'taps through three modes. Hand keeps your tiles in order with the drawn tile set apart on the right; Hand+draw sorts the drawn tile straight in; Off leaves every tile where you drag it.';

  @override
  String get tourLegendDiscardBody =>
      'one tap to discard, or two (raise, then discard).';

  @override
  String get tourLegendAutoWinBody =>
      'declares a win for you the moment you can.';

  @override
  String get tourLegendAutoPassBody =>
      'skips calls on other players\' tiles, so you aren\'t asked.';

  @override
  String get tourGuideTitle => 'TileSensor, your guide';

  @override
  String get tourGuideBody =>
      'Tap TileSensor to show the guide. It ranks every discard, marks the best one in green and explains why. Tap again to hide it.';

  @override
  String get tourRulesTitle => 'The rulebook';

  @override
  String get tourRulesBodyDesktop =>
      'The book icon in the top bar opens the rulebook for this game: every scoring pattern with tile examples, plus how to win, minimums and payments. Search it any time.';

  @override
  String get tourRulesBodyPhone =>
      'Open Menu, then Rules, for the rulebook for this game: every scoring pattern with tile examples, plus how to win, minimums and payments. Search it any time.';

  @override
  String get tourRulesOpen => 'Open the rulebook';

  @override
  String get tourMenuTitle => 'Settings and help';

  @override
  String get tourMenuBodyPhone =>
      'The Menu button holds pause, sound, speed, Auto-Play and the glossary. You can replay this tour from there.';

  @override
  String get tourMenuBodyDesktop =>
      'Settings run along the top bar, with the glossary beside the ruleset. Menu, top left, takes you back to the main menu, where Learn replays this tour.';

  @override
  String get tourSkip => 'Skip tour';

  @override
  String get tourNext => 'Next';

  @override
  String get tourDone => 'Start playing';

  @override
  String get tableTourLink => 'Table tour: how to play the table';

  @override
  String get tableTourMenu => 'How the table works';

  @override
  String tourStepOf(int step, int total) {
    return '$step of $total';
  }

  @override
  String get builderTourPaletteTitle => 'Pick your tiles';

  @override
  String get builderTourPaletteBody =>
      'Tap a tile to add it to the part of the table you are filling. The small number under each tile is how many copies are left; a tile with none left goes dim, so the table never holds more than four of anything.';

  @override
  String get builderTourContentsTitle => 'What you have placed';

  @override
  String get builderTourContentsBody =>
      'The tiles in the selected part of the table are listed here. Tap one to take it back off.';

  @override
  String get builderTourChipsTitle => 'Choose what to fill';

  @override
  String get builderTourChipsBody =>
      'These chips pick where the next tile goes: your hand, the tile on offer, the dora or flowers, and each player\'s discards and calls. Your hand is selected to begin with.';

  @override
  String get builderTourTableTitle => 'The table follows along';

  @override
  String get builderTourTableBody =>
      'Everything you place appears on the table. You can also tap a discard area, a call area or the dora on the table itself to start filling it.';

  @override
  String get builderTourStatusTitle => 'Is the table ready?';

  @override
  String get builderTourStatusBody =>
      'This line says what the table needs next. 13 tiles get a call read, a 14th tile gets a discard read, and 14 tiles that make a complete hand are scored as a win.';

  @override
  String get builderTourGuideTitle => 'TileSensor\'s read';

  @override
  String get builderTourGuideBody =>
      'The guide panel reads your table: it ranks each discard, or scores a winning hand. It updates every time you add or remove a tile.';

  @override
  String get builderTourSample => 'Try a sample hand';

  @override
  String get builderTourMenuTitle => 'Table setup';

  @override
  String get builderTourMenuBody =>
      'Menu has Random and Clear, the rulebook, the wall count, honba and sticks, the round and seat wind, and the Rules dial to switch between riichi, sanma, Hong Kong, Taiwanese, MCR, Sichuan and Fuzhou. You can replay this tour from there.';

  @override
  String get builderTourDone => 'Start building';

  @override
  String get builderTourMenuLink => 'How the builder works';

  @override
  String get rulesTileTooltip =>
      'Choose which mahjong rules to play: Riichi, Sanma, Hong Kong, Taiwanese, MCR, Sichuan or Fuzhou.';

  @override
  String get rulesRead => 'Read rules';

  @override
  String get rulesSearchHint => 'Search rules';

  @override
  String get rulesClearSearch => 'Clear search';

  @override
  String get rulesNoMatch => 'No rules match your search. Try another word.';

  @override
  String get rulesSummaryNotice =>
      'Quick guide to TileSense’s rules, with every scoring pattern the app counts. The external reference is the source these rules follow.';

  @override
  String get rulesReferenceFailed =>
      'Could not open the reference. Please try again.';

  @override
  String get mcrFanBigFourWinds => 'Big Four Winds';

  @override
  String get mcrFanBigThreeDragons => 'Big Three Dragons';

  @override
  String get mcrFanAllGreen => 'All Green';

  @override
  String get mcrFanNineGates => 'Nine Gates';

  @override
  String get mcrFanFourKongs => 'Four Kongs';

  @override
  String get mcrFanSevenShiftedPairs => 'Seven Shifted Pairs';

  @override
  String get mcrFanThirteenOrphans => 'Thirteen Orphans';

  @override
  String get mcrFanAllTerminals => 'All Terminals';

  @override
  String get mcrFanLittleFourWinds => 'Little Four Winds';

  @override
  String get mcrFanLittleThreeDragons => 'Little Three Dragons';

  @override
  String get mcrFanAllHonors => 'All Honors';

  @override
  String get mcrFanFourConcealedPungs => 'Four Concealed Pungs';

  @override
  String get mcrFanPureTerminalChows => 'Pure Terminal Chows';

  @override
  String get mcrFanQuadrupleChow => 'Quadruple Chow';

  @override
  String get mcrFanFourPureShiftedPungs => 'Four Pure Shifted Pungs';

  @override
  String get mcrFanFourShiftedChows => 'Four Shifted Chows';

  @override
  String get mcrFanThreeKongs => 'Three Kongs';

  @override
  String get mcrFanAllTerminalsAndHonors => 'All Terminals and Honors';

  @override
  String get mcrFanSevenPairs => 'Seven Pairs';

  @override
  String get mcrFanGreaterHonorsAndKnittedTiles =>
      'Greater Honors and Knitted Tiles';

  @override
  String get mcrFanAllEvenPungs => 'All Even Pungs';

  @override
  String get mcrFanFullFlush => 'Full Flush';

  @override
  String get mcrFanPureTripleChow => 'Pure Triple Chow';

  @override
  String get mcrFanPureShiftedPungs => 'Pure Shifted Pungs';

  @override
  String get mcrFanUpperTiles => 'Upper Tiles';

  @override
  String get mcrFanMiddleTiles => 'Middle Tiles';

  @override
  String get mcrFanLowerTiles => 'Lower Tiles';

  @override
  String get mcrFanPureStraight => 'Pure Straight';

  @override
  String get mcrFanThreeSuitedTerminalChows => 'Three-Suited Terminal Chows';

  @override
  String get mcrFanPureShiftedChows => 'Pure Shifted Chows';

  @override
  String get mcrFanAllFives => 'All Fives';

  @override
  String get mcrFanTriplePung => 'Triple Pung';

  @override
  String get mcrFanThreeConcealedPungs => 'Three Concealed Pungs';

  @override
  String get mcrFanLesserHonorsAndKnittedTiles =>
      'Lesser Honors and Knitted Tiles';

  @override
  String get mcrFanKnittedStraight => 'Knitted Straight';

  @override
  String get mcrFanUpperFour => 'Upper Four';

  @override
  String get mcrFanLowerFour => 'Lower Four';

  @override
  String get mcrFanBigThreeWinds => 'Big Three Winds';

  @override
  String get mcrFanMixedStraight => 'Mixed Straight';

  @override
  String get mcrFanReversibleTiles => 'Reversible Tiles';

  @override
  String get mcrFanMixedTripleChow => 'Mixed Triple Chow';

  @override
  String get mcrFanMixedShiftedPungs => 'Mixed Shifted Pungs';

  @override
  String get mcrFanChickenHand => 'Chicken Hand';

  @override
  String get mcrFanLastTileDraw => 'Last Tile Draw';

  @override
  String get mcrFanLastTileClaim => 'Last Tile Claim';

  @override
  String get mcrFanOutWithReplacementTile => 'Out with Replacement Tile';

  @override
  String get mcrFanRobbingTheKong => 'Robbing the Kong';

  @override
  String get mcrFanTwoConcealedKongs => 'Two Concealed Kongs';

  @override
  String get mcrFanAllPungs => 'All Pungs';

  @override
  String get mcrFanHalfFlush => 'Half Flush';

  @override
  String get mcrFanMixedShiftedChows => 'Mixed Shifted Chows';

  @override
  String get mcrFanAllTypes => 'All Types';

  @override
  String get mcrFanMeldedHand => 'Melded Hand';

  @override
  String get mcrFanTwoDragonPungs => 'Two Dragon Pungs';

  @override
  String get mcrFanOutsideHand => 'Outside Hand';

  @override
  String get mcrFanFullyConcealed => 'Fully Concealed';

  @override
  String get mcrFanTwoMeldedKongs => 'Two Melded Kongs';

  @override
  String get mcrFanLastTile => 'Last Tile';

  @override
  String get mcrFanDragonPung => 'Dragon Pung';

  @override
  String get mcrFanPrevalentWind => 'Prevalent Wind';

  @override
  String get mcrFanSeatWind => 'Seat Wind';

  @override
  String get mcrFanConcealedHand => 'Concealed Hand';

  @override
  String get mcrFanAllChows => 'All Chows';

  @override
  String get mcrFanTileHog => 'Tile Hog';

  @override
  String get mcrFanDoublePung => 'Double Pung';

  @override
  String get mcrFanTwoConcealedPungs => 'Two Concealed Pungs';

  @override
  String get mcrFanConcealedKong => 'Concealed Kong';

  @override
  String get mcrFanAllSimples => 'All Simples';

  @override
  String get mcrFanPureDoubleChow => 'Pure Double Chow';

  @override
  String get mcrFanMixedDoubleChow => 'Mixed Double Chow';

  @override
  String get mcrFanShortStraight => 'Short Straight';

  @override
  String get mcrFanTwoTerminalChows => 'Two Terminal Chows';

  @override
  String get mcrFanPungOfTerminalsOrHonors => 'Pung of Terminals or Honors';

  @override
  String get mcrFanMeldedKong => 'Melded Kong';

  @override
  String get mcrFanOneVoidedSuit => 'One Voided Suit';

  @override
  String get mcrFanNoHonors => 'No Honors';

  @override
  String get mcrFanEdgeWait => 'Edge Wait';

  @override
  String get mcrFanClosedWait => 'Closed Wait';

  @override
  String get mcrFanSingleWait => 'Single Wait';

  @override
  String get mcrFanSelfDrawn => 'Self-Drawn';

  @override
  String get mcrFanFlowerTiles => 'Flower Tiles';

  @override
  String get mcrFanMeldedAndConcealedKongs => 'Melded and Concealed Kongs';

  @override
  String get rulesetFuzhou => 'Fuzhou';

  @override
  String get rulesetSubtitleFuzhou => '16 tiles, wild Gold tile';

  @override
  String get fzBasePoints => 'Base Points';

  @override
  String get fzFlowerPoints => 'Flower Points';

  @override
  String get fzFullBloom => 'Full Bloom';

  @override
  String get fzGoldPoints => 'Gold Points';

  @override
  String get fzDealerContinuation => 'Dealer Continuation';

  @override
  String get fzOpenKong => 'Open Kong';

  @override
  String get fzConcealedKong => 'Concealed Kong';

  @override
  String get fzDoubled => 'Doubled';

  @override
  String get fzAllSequences => 'All Sequences';

  @override
  String get fzOneFlower => 'One Flower';

  @override
  String get fzGoldenPair => 'Golden Pair';

  @override
  String get fzThreeGoldKnockdown => 'Three Gold Knockdown';

  @override
  String get fzGoldenDragon => 'Golden Dragon';

  @override
  String get fzRobbingTheGold => 'Robbing the Gold';

  @override
  String get fzBlessingOfHeaven => 'Blessing of Heaven';

  @override
  String get fzBlessingOfEarth => 'Blessing of Earth';

  @override
  String get fzGold => 'Gold';

  @override
  String get fzGoldTooltip =>
      'Gold: every tile of this kind is wild and can stand in for any tile in your hand. It can\'t be chowed, punged or konged, and if you discard one you may only win by self-draw.';

  @override
  String get fzGoldFlower => 'Gold: the other seven flowers and seasons';

  @override
  String get glossaryUnitPoints => 'Points';

  @override
  String get glossaryTermGold => 'Gold';

  @override
  String get glossaryDefGold =>
      'One tile kind, flipped by the dealer after the flowers are replaced, is wild: its tiles stand in for any tile in your hand and each scores a point. They can\'t be chowed, punged or konged, and a seat that discards one may only win by self-draw.';

  @override
  String get glossaryDefFlowersFuzhou =>
      'Every wind, dragon, flower and season is a flower. When you draw one, you show it and take a replacement from the wall. Each scores a point, and a full set of four scores more.';

  @override
  String get playStart => 'Play';

  @override
  String get playPass => 'Pass';

  @override
  String get playRiichi => 'Riichi';

  @override
  String get playKita => 'Kita';

  @override
  String get playPlayOn => 'Play on';

  @override
  String get playReset => 'Reset';

  @override
  String get playEditHand => 'Edit hand';

  @override
  String get playNewWall => 'New wall';

  @override
  String get playSameWall => 'Same wall';

  @override
  String get playAbort => 'Abort (9 kinds)';

  @override
  String playStatusTurn(int count) {
    return 'Your turn: tap a tile to discard it. $count left in the wall.';
  }

  @override
  String get playStatusRiichi => 'Riichi: tap the tile to discard.';

  @override
  String playStatusCall(String seat, String tile) {
    return '$seat discarded $tile: call it, or pass.';
  }

  @override
  String get playStatusFlower =>
      'A flower completed your hand: win, or play on.';

  @override
  String playStatusWaiting(String seat) {
    return 'Waiting for $seat…';
  }

  @override
  String playStatusYouWin(String result) {
    return 'You win! $result';
  }

  @override
  String playStatusWon(String seat, String result) {
    return '$seat won: $result';
  }
}
