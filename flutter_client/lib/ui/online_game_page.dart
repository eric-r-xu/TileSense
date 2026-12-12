/// The online table: the same `TableView`/`HandView`/`ScoringView` widgets
/// the offline game uses, composed against an [OnlineGameController] instead
/// of a [GameController]. No TileSense guide here — see [HandView] — and the
/// app bar is deliberately smaller than the offline one: no ruleset/hanchan/
/// fast-mode toggle and no pause, all single-player-only concepts — just the
/// room code and Leave Room. The personal (client-side only) riichi
/// auto-discard toggle lives in [HandView], beside the Sort chip.
library;

import 'package:flutter/material.dart';
import 'package:mahjong_core/game_timing.dart';

import '../game/guide_host.dart' show GamePhase;
import '../game/online_game_controller.dart';
import '../l10n/l10n.dart';
import '../main.dart' show isPhoneLayout;
import 'bar_back_button.dart';
import 'client_id_text.dart';
import 'hand_view.dart';
import 'language_button.dart';
import 'phone_menu.dart';
import 'opponent_tile_setting.dart';
import 'rules_reader.dart';
import 'ruleset_badge.dart';
import 'scoring_view.dart';
import 'small_window_hint.dart';
import 'table_view.dart';
import 'tilesensor.dart';
import 'theme.dart';

class OnlineGamePage extends StatefulWidget {
  const OnlineGamePage({
    super.key,
    required this.controller,
    required this.onExit,
  });

  final OnlineGameController controller;

  /// Leaves the room and returns to the main menu — used both by the app
  /// bar's Leave Room button and by the score panel's game-over button.
  final VoidCallback onExit;

  @override
  State<OnlineGamePage> createState() => _OnlineGamePageState();
}

class _OnlineGamePageState extends State<OnlineGamePage> {
  int? _lastShownTakeoverSeat;
  String? _lastShownError;

  OnlineGameController get game => widget.controller;

  void _leave() {
    game.leaveRoom();
    widget.onExit();
  }

  /// Leave from the bar or a phone's Menu: asks first while the game is
  /// still on, since a bot then plays your seat until you rejoin.
  Future<void> _confirmLeave() async {
    if (game.phase == GamePhase.playing) {
      final go = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(context.l10n.leaveGameTitle),
          content: Text(context.l10n.leaveGameBody),
          actions: [
            TextButton(
              key: const Key('leaveStay'),
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(context.l10n.stay),
            ),
            FilledButton(
              key: const Key('leaveConfirm'),
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(context.l10n.leave),
            ),
          ],
        ),
      );
      if (!(go ?? false) || !mounted) return;
    }
    _leave();
  }

  /// A phone's Menu, under the right thumb as in the offline game: the bar's
  /// controls at full size — see [showPhoneMenu].
  void _showMenu() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.sheet,
      builder: (sheet) {
        // Closes the sheet first, so whatever the action opens isn't under it.
        VoidCallback closeThen(VoidCallback action) => () {
              Navigator.pop(sheet);
              action();
            };
        return SafeArea(
          child: AnimatedBuilder(
            animation: game,
            builder: (_, __) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(context.l10n.menu,
                          style: const TextStyle(
                              color: AppColors.goldText,
                              fontSize: 18,
                              fontWeight: FontWeight.w800)),
                      const Spacer(),
                      // The online table's language picker, on a phone.
                      const LanguageButton(),
                      TextButton(
                        key: const Key('onlineMenuDone'),
                        onPressed: () => Navigator.pop(sheet),
                        child: Text(context.l10n.done,
                            style: const TextStyle(fontSize: 16)),
                      ),
                    ],
                  ),
                  phoneMenuRows([
                    [
                      phoneMenuAction(
                        key: const Key('onlineMenuLeave'),
                        icon: Icons.arrow_back,
                        label: context.l10n.leaveRoom,
                        onTap: closeThen(() => _confirmLeave()),
                      ),
                      phoneMenuAction(
                        key: const Key('onlineMenuSound'),
                        icon: game.soundOn ? Icons.volume_up : Icons.volume_off,
                        label: game.soundOn
                            ? context.l10n.soundOn
                            : context.l10n.soundOff,
                        on: game.soundOn,
                        onTap: () => game.setSoundOn(!game.soundOn),
                      ),
                      phoneMenuAction(
                        key: const Key('onlineMenuClientId'),
                        icon: Icons.badge_outlined,
                        label: context.l10n.clientId,
                        onTap: closeThen(() => showClientIdDialog(context)),
                      ),
                      phoneMenuAction(
                        key: const Key('onlineMenuRules'),
                        icon: Icons.menu_book,
                        label: context.l10n.rules,
                        onTap: () => showRulesReader(context, game.ruleset,
                            minimumFaan: game.minimumFaan,
                            minimumPoints: game.minimumPoints),
                      ),
                    ],
                    [const OpponentTileToggle(showLabel: true)],
                  ]),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.noPauseOnlineTooltip,
                    key: const Key('onlineMenuNoPause'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _maybeNotify(BuildContext context) {
    if (game.lastBotTakeoverSeat != null &&
        game.lastBotTakeoverSeat != _lastShownTakeoverSeat) {
      _lastShownTakeoverSeat = game.lastBotTakeoverSeat;
      final seat = _lastShownTakeoverSeat!;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text(context.l10n.nowBotControlled(game.seatLabel(seat)))),
        );
      });
    }
    if (game.lastError != null && game.lastError != _lastShownError) {
      _lastShownError = game.lastError;
      final message =
          context.l10n.errorText(game.lastErrorCode, game.lastError!);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: game,
      builder: (context, _) {
        _maybeNotify(context);
        // On a phone every control in this bar is too small to tap, so, as
        // in the offline game, the bar keeps only its information and the
        // controls move to one Menu button under the right thumb.
        final phone = isPhoneLayout(context);
        final leaveInBar = !phone || !SmallWindowHint.touchPlatform;
        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 50,
            titleSpacing: 12,
            leadingWidth: BarBackButton.leadingWidth,
            // A labelled Leave with nothing beside it to mis-tap: the client
            // id is behind the ID chip at the other end of the bar.
            // A phone keeps it in the Menu instead; a mouse user in a shrunken
            // window still gets it here, desktop-sized, as the bar is.
            leading: !leaveInBar
                ? null
                : BarBackButton(
                    phoneSized: false,
                    buttonKey: const Key('onlineLeave'),
                    label: context.l10n.leave,
                    tooltip: context.l10n.leaveRoom,
                    onPressed: _confirmLeave,
                  ),
            // The room's own details on the left, then the across seat — up
            // here rather than on the felt, so the ponds get that row's height.
            title: TableBarTitle(
              game: game,
              // leadingWidth, when there is a leading, + titleSpacing.
              titleStart: leaveInBar ? BarBackButton.leadingWidth + 12 : 12,
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // No TileSense here — see the module doc — but a dimmed,
                  // inert TileSensor still marks where it would be, so the
                  // tooltip can point back to offline play instead of the
                  // guide just silently vanishing.
                  Tooltip(
                    message: context.l10n.noGuideOnlineTooltip,
                    child: Opacity(
                      opacity: 0.35,
                      child: Image.asset(
                        kTileSensorAsset,
                        height: 28,
                        filterQuality: FilterQuality.high,
                        errorBuilder: (_, __, ___) => const Icon(Icons.school,
                            size: 28, color: Colors.white38),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(context.l10n.roomLabel(game.roomCode)),
                  if (game.connectionLost) ...[
                    const SizedBox(width: 10),
                    Tooltip(
                      message: context.l10n.connectionLost,
                      child: const Icon(Icons.wifi_off,
                          color: Colors.redAccent, size: 20),
                    ),
                  ],
                ],
              ),
            ),
            // The rules in play top right, as at the solo table, then (off a
            // phone, whose controls are in its Menu) the client id and sound.
            actions: [
              RulesetBadge(
                ruleset: game.ruleset,
                minimumFaan: game.minimumFaan,
                minimumPoints: game.minimumPoints,
                fontSize: phone ? 20 : 16,
              ),
              const SizedBox(width: 8),
              // How long the game is: full game (hanchan) or East-only.
              Tooltip(
                message: game.hanchan
                    ? context.l10n.lengthHanchan
                    : context.l10n.lengthEastOnly,
                child: Text(
                  (game.ruleset.isMcr || game.ruleset.isSichuan) && !phone
                      ? (game.ruleset.isSichuan
                          ? (game.hanchan
                              ? context.l10n.sichuanFullGame
                              : context.l10n.sichuanPractice)
                          : (game.hanchan
                              ? context.l10n.mcrFullGame
                              : context.l10n.mcrPractice))
                      : (game.hanchan
                          ? context.l10n.roomFullGame
                          : context.l10n.roomEastOnly),
                  key: const Key('gameLengthLabel'),
                  style: TextStyle(
                    color: AppColors.goldBright.withValues(alpha: 0.75),
                    fontSize: phone ? 14 : 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: phone ? 16 : 12),
              if (!phone) ...[
                // This screen's language picker (on a phone: the Menu sheet).
                const LanguageButton(compact: true),
                // Online play has no pause: a dimmed, inert one says why.
                Tooltip(
                  message: context.l10n.noPauseOnlineTooltip,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.pause,
                        key: Key('noPauseIcon'),
                        size: 24,
                        color: Colors.white24),
                  ),
                ),
                const ClientIdButton(),
                const SizedBox(width: 8),
                // The same rulebook as the solo table; a dialog, so it never
                // touches the live hand.
                IconButton(
                  key: const Key('rulesRead'),
                  tooltip: context.l10n.rules,
                  iconSize: 24,
                  icon: const Icon(Icons.menu_book),
                  color: AppColors.goldText,
                  onPressed: () => showRulesReader(context, game.ruleset,
                      minimumFaan: game.minimumFaan,
                      minimumPoints: game.minimumPoints),
                ),
                const OpponentTileToggle(),
                IconButton(
                  key: const Key('soundToggle'),
                  tooltip: game.soundOn
                      ? context.l10n.soundOnTooltip
                      : context.l10n.soundOffTooltip,
                  iconSize: 24,
                  icon: Icon(game.soundOn ? Icons.volume_up : Icons.volume_off),
                  color: game.soundOn ? AppColors.goldText : Colors.white38,
                  onPressed: () => game.setSoundOn(!game.soundOn),
                ),
                const SizedBox(width: 10),
              ],
            ],
          ),
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    // No other place on this screen names the ruleset, so
                    // the centre status does.
                    Expanded(
                        child: TableView(
                            game: game,
                            showRulesetInStatus: true,
                            acrossInBar: true)),
                    HandView(game: game, onMenu: phone ? _showMenu : null),
                  ],
                ),
                if (game.phase != GamePhase.playing)
                  ScoringView(
                      game: game,
                      onGameEnd: _leave,
                      reading: game.scoreReading,
                      onScoreHold: game.setScoreHold,
                      continueLock: game.scoreReading == null
                          ? kScoreContinueLock
                          : Duration.zero),
                const Positioned(
                    top: 6,
                    left: 0,
                    right: 0,
                    child: Center(child: SmallWindowHint(online: true))),
              ],
            ),
          ),
        );
      },
    );
  }
}
