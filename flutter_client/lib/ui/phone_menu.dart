/// The game bar's controls for a phone, where the bar is drawn at about half
/// size and its tiles end up far too small to tap. The bar folds them all
/// into one Menu button, which opens this sheet.
///
/// The sheet goes on the root navigator, outside the scaled canvas, so it is
/// drawn at the device's real size: every control here is at least 48pt tall.
/// The guide dials show every setting at once rather than cycling on tap, so
/// one tap is always the setting you meant.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../game/game_controller.dart';
import '../game/guide_host.dart' show AutoplayBrain;
import '../l10n/l10n.dart';
import '../main.dart' show brainColor;
import 'glossary.dart';
import 'language_button.dart';
import 'opponent_tile_setting.dart';
import 'rules_reader.dart';
import 'theme.dart';

Future<void> showPhoneMenu(
  BuildContext context,
  GameController game, {
  required VoidCallback onMainMenu,
  required VoidCallback onNewGame,
  required VoidCallback onToggleLength,
  VoidCallback? onTableTour,
}) =>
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
            builder: (context, _) => SingleChildScrollView(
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
                      // The table screen's language picker, on a phone.
                      const LanguageButton(),
                      TextButton(
                        key: const Key('phoneMenuDone'),
                        onPressed: () => Navigator.pop(sheet),
                        child: Text(context.l10n.done,
                            style: const TextStyle(fontSize: 16)),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: phoneMenuRows([
                          [
                            phoneMenuAction(
                              key: const Key('phoneMenuPause'),
                              icon:
                                  game.paused ? Icons.play_arrow : Icons.pause,
                              label: game.paused
                                  ? context.l10n.resume
                                  : context.l10n.pause,
                              onTap: game.togglePause,
                            ),
                            phoneMenuAction(
                              key: const Key('phoneMenuNewGame'),
                              icon: Icons.add_circle_outline,
                              label: context.l10n.newGame,
                              onTap: closeThen(onNewGame),
                            ),
                          ],
                          [
                            phoneMenuAction(
                              key: const Key('phoneMenuMainMenu'),
                              icon: Icons.arrow_back,
                              label: context.l10n.mainMenu,
                              onTap: closeThen(onMainMenu),
                            ),
                            phoneMenuAction(
                              key: const Key('phoneMenuRules'),
                              icon: Icons.menu_book,
                              label: context.l10n.rules,
                              onTap: () => showRulesReader(context, game.ruleset,
                                  minimumFaan: game.minimumFaan,
                                  minimumPoints: game.minimumPoints),
                            ),
                          ],
                          [
                            phoneMenuAction(
                              key: const Key('phoneMenuGlossary'),
                              icon: Icons.help_outline,
                              label: context.l10n.glossaryTitle,
                              onTap: () => showGlossary(context, game.ruleset),
                            ),
                            // The table tour again, for anyone who skipped
                            // it or wants a reminder.
                            if (onTableTour != null)
                              phoneMenuAction(
                                key: const Key('phoneMenuTableTour'),
                                icon: Icons.tour_outlined,
                                label: context.l10n.tableTourMenu,
                                onTap: closeThen(onTableTour),
                              ),
                          ],
                          [
                            phoneMenuAction(
                              key: const Key('phoneMenuSound'),
                              icon: game.soundOn
                                  ? Icons.volume_up
                                  : Icons.volume_off,
                              label: game.soundOn
                                  ? context.l10n.soundOn
                                  : context.l10n.soundOff,
                              on: game.soundOn,
                              onTap: () => game.setSoundOn(!game.soundOn),
                            ),
                            phoneMenuAction(
                              key: const Key('phoneMenuSpeed'),
                              icon: Icons.speed,
                              label: game.fastMode
                                  ? context.l10n.bots2x
                                  : context.l10n.bots1x,
                              on: game.fastMode,
                              onTap: () => game.setFastMode(!game.fastMode),
                            ),
                          ],
                          [
                            phoneMenuAction(
                              key: const Key('phoneMenuLength'),
                              icon: Icons.timelapse,
                              label: game.hanchan
                                  ? (game.ruleset.isSichuan
                                      ? context.l10n.sichuanFullGame
                                      : game.ruleset.isMcr
                                          ? context.l10n.mcrFullGame
                                          : context.l10n.hanchan)
                                  : (game.ruleset.isSichuan
                                      ? context.l10n.sichuanPractice
                                      : context.l10n.eastOnly),
                              onTap: closeThen(onToggleLength),
                            ),
                          ],
                          [const OpponentTileToggle(showLabel: true)],
                        ]),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: phoneMenuRows([
                          [
                            phoneMenuAction(
                              key: const Key('phoneMenuAutoplay'),
                              icon: Icons.smart_toy_outlined,
                              label: game.autoplay
                                  ? context.l10n.autoPlayOn
                                  : context.l10n.autoPlayOff,
                              on: game.autoplay,
                              onTap: () => game.setAutoplay(!game.autoplay),
                            ),
                          ],
                          if (game.mortalAvailable)
                            [
                              phoneMenuDial<AutoplayBrain>(
                                caption: context.l10n.algorithm,
                                keyPrefix: 'phoneMenuBrain',
                                values: AutoplayBrain.values,
                                current: game.autoplayBrain,
                                label: (v) => v == AutoplayBrain.mortal
                                    ? context.l10n.mortalBot
                                    : 'TileSense',
                                colour: brainColor,
                                onPick: game.setAutoplayBrain,
                              ),
                            ],
                        ]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

/// A phone's Menu: under the right thumb, mirroring the guide button under
/// the left, and square enough to clear 44pt each way on a phone. Says when
/// the game is [paused], since the phone's bar has no Pause of its own.
class PhoneMenuButton extends StatelessWidget {
  const PhoneMenuButton({super.key, required this.onTap, this.paused = false});

  final VoidCallback onTap;
  final bool paused;

  @override
  Widget build(BuildContext context) => Material(
        type: MaterialType.transparency,
        child: InkWell(
          key: const Key('phoneMenu'),
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Container(
            width: 120,
            height: 96,
            decoration: BoxDecoration(
              color: const Color(0x14ffffff),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.gold, width: 1.5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.menu, size: 40, color: AppColors.goldText),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                      paused ? context.l10n.pausedCaps : context.l10n.menuCaps,
                      style: const TextStyle(
                          color: AppColors.goldText,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8)),
                ),
              ],
            ),
          ),
        ),
      );
}

/// Rows of equal-width controls, 8pt apart each way.
Widget phoneMenuRows(List<List<Widget>> rows) => Column(
      children: [
        for (final (i, row) in rows.indexed) ...[
          if (i > 0) const SizedBox(height: 8),
          Row(
            children: [
              for (final (j, cell) in row.indexed) ...[
                if (j > 0) const SizedBox(width: 8),
                Expanded(child: cell),
              ],
            ],
          ),
        ],
      ],
    );

/// Text that wraps at spaces and, when its longest word is still wider than
/// the room it has, shrinks just enough for that word to fit whole. Nothing is
/// ellipsised or split mid-word, and [minFontSize] keeps it readable.
///
/// The sheet is drawn at the device's real size, so a long label in a narrow
/// phone's half-width column (Japanese 'メインメニュー', say, which has no space
/// to wrap at) would otherwise break in two or be cut off.
class PhoneMenuLabel extends StatelessWidget {
  const PhoneMenuLabel(
    this.text, {
    super.key,
    required this.style,
    this.textAlign,
    this.minFontSize = 10,
  });

  final String text;

  /// Must give a [TextStyle.fontSize]: the size used when the label fits.
  final TextStyle style;
  final TextAlign? textAlign;
  final double minFontSize;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final base = DefaultTextStyle.of(context).style.merge(style);
          final size = style.fontSize!;
          var fitted = size;
          if (constraints.hasBoundedWidth) {
            final painter = TextPainter(
              text: TextSpan(text: text, style: base),
              textDirection: Directionality.of(context),
              textScaler: MediaQuery.textScalerOf(context),
              locale: Localizations.maybeLocaleOf(context),
            )..layout();
            // The widest word, which is as narrow as this text can wrap.
            final longestWord = painter.minIntrinsicWidth;
            painter.dispose();
            if (longestWord > constraints.maxWidth) {
              // Width grows with size, and a little under keeps rounding off
              // the edge.
              fitted = math.max(minFontSize,
                  size * constraints.maxWidth / longestWord * 0.98);
            }
          }
          return Text(text,
              textAlign: textAlign, style: style.copyWith(fontSize: fitted));
        },
      );
}

/// A button at least 48pt tall; [on] lights it gold for a toggle that is switched on.
Widget phoneMenuAction({
  required Key key,
  required IconData icon,
  required String label,
  required VoidCallback onTap,
  bool on = false,
}) =>
    ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: OutlinedButton.icon(
        key: key,
        onPressed: onTap,
        icon: Icon(icon, size: 22),
        label: PhoneMenuLabel(label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15)),
        style: OutlinedButton.styleFrom(
          foregroundColor: on ? AppColors.goldText : Colors.white,
          backgroundColor: on ? const Color(0x33caa24e) : null,
          side: BorderSide(color: on ? AppColors.goldText : Colors.white30),
          padding: const EdgeInsets.symmetric(horizontal: 10),
        ),
      ),
    );

/// A guide dial with every setting showing, the current one lit in its own
/// colour. Each setting's label carries `'${keyPrefix}_${value.name}'` — or
/// `'${keyPrefix}_$value'` for a number.
Widget phoneMenuDial<T extends Object>({
  required String caption,
  required String keyPrefix,
  required List<T> values,
  required T current,
  required String Function(T) label,
  required Color Function(T) colour,
  required ValueChanged<T> onPick,
  String Function(T)? tooltip,
}) =>
    Row(
      children: [
        SizedBox(
          width: 64,
          child: PhoneMenuLabel(caption,
              minFontSize: 9,
              style: const TextStyle(color: Colors.white70, fontSize: 13)),
        ),
        Expanded(
          child: SegmentedButton<T>(
            showSelectedIcon: false,
            segments: [
              for (final v in values)
                ButtonSegment(
                  value: v,
                  tooltip: tooltip?.call(v),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(label(v),
                        key: Key('${keyPrefix}_${v is Enum ? v.name : v}'),
                        softWrap: false),
                  ),
                ),
            ],
            selected: {current},
            onSelectionChanged: (s) => onPick(s.single),
            style: SegmentedButton.styleFrom(
              minimumSize: const Size(0, 48),
              foregroundColor: Colors.white70,
              selectedForegroundColor: colour(current),
              selectedBackgroundColor: colour(current).withValues(alpha: 0.2),
              textStyle: const TextStyle(fontSize: 14),
              padding: const EdgeInsets.symmetric(horizontal: 4),
            ),
          ),
        ),
      ],
    );
