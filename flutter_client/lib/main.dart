import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/link.dart';
import 'package:url_launcher/url_launcher.dart';

import 'game/app_update.dart' as upd;
import 'game/fullscreen.dart' as fs;
import 'game/game_controller.dart';
import 'game/gesture_unlock.dart';
import 'game/guide_host.dart' show AutoplayBrain, GuideHost;
import 'game/sfx.dart';
import 'game/touch_device.dart';
import 'l10n/app_language.dart';
import 'l10n/l10n.dart';
import 'l10n/mahjong_terms.dart';
import 'l10n/guide_terms.dart';
import 'logic/efficiency_engine.dart' show HandFocus, PlayStyle, Strategy;
import 'logic/progress.dart';
import 'logic/quiz_rules.dart';
import 'net/guest_identity.dart';
import 'package:mahjong_core/hong_kong/hong_kong_rules.dart';
import 'package:mahjong_core/ruleset.dart';
import 'package:mahjong_core/taiwanese/taiwanese_rules.dart';
import 'package:mahjong_core/tile.dart' show Wind;
import 'ui/bar_back_button.dart';
import 'ui/beginner_guide.dart' show BeginnerGuide;
import 'ui/character_select_page.dart';
import 'ui/daily_quiz_page.dart' deferred as quiz;
import 'ui/e2e_id.dart';
import 'ui/table_tour.dart';
import 'ui/efficiency_overlay.dart';
import 'ui/hand_view.dart';
import 'ui/glossary.dart';
import 'ui/language_button.dart';
import 'ui/learn_to_play_page.dart';
import 'ui/online_page.dart' deferred as online;
import 'ui/phone_menu.dart';
import 'ui/tile_face.dart' show phoneTileBoost;
import 'ui/opponent_tile_setting.dart';
import 'ui/practice_page.dart';
import 'ui/ruleset_badge.dart';
import 'ui/feature_loader.dart';
import 'ui/scenario_page.dart' deferred as scenario;
import 'ui/scoring_view.dart';
import 'ui/ruleset_flag.dart';
import 'ui/rules_reader.dart';
import 'ui/small_window_hint.dart';
import 'ui/table_view.dart';
import 'ui/tilesensor.dart';
import 'ui/theme.dart';

bool get _nativeAndroid =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (_nativeAndroid) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  } else if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
    SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }
  // Arm a native (pre-Flutter) listener whose synchronous AudioContext.resume
  // call satisfies mobile browser autoplay policy. Its web implementation also
  // keeps the native stub a true no-op.
  armFirstGestureUnlock();
  await OpponentTileSetting.load();
  runApp(const TileSenseApp());
  // Paint the menu before warming shared effects. Voices wait for a table.
  if (kIsWeb) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(Sfx.i.preload());
    });
  }
}

/// Colour for a play style, so the setting reads at a glance wherever it is
/// shown: cool when it is folding, warm when it is pushing.
Color playStyleColor(PlayStyle style) => switch (style) {
      PlayStyle.defensive => AppColors.link,
      PlayStyle.balanced => AppColors.goldText,
      PlayStyle.aggressive => const Color(0xffff8a65),
    };

/// The caption every top-bar tile carries above its value.
const TextStyle _barCaptionStyle = TextStyle(
    color: Colors.white54,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.6);

/// One tile in the app bar: a dim fixed caption on top and the current value
/// (text in the control's own colour, or an icon) underneath, so every
/// control up there reads the same way at a glance.
///
/// The whole tile is the tap target, not just its value. The app is drawn on
/// the fixed [kDesignSize] canvas and scaled down to fit, to about half size
/// on a phone held sideways, so a target only as big as its label would end
/// up a few points tall under a thumb.
Widget _barTile({
  required String caption,
  required String? tooltip,
  required VoidCallback? onTap,
  required Widget value,
  Key? tapKey,
  double width = 84,
}) {
  final tile = Material(
    type: MaterialType.transparency,
    child: InkWell(
      key: tapKey,
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      // 44px tall: clears the 50px toolbar with the group's border.
      child: SizedBox(
        width: width,
        height: 44,
        // Scales down rather than overflowing once text is boosted on a
        // phone (see _FixedCanvas).
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(caption,
                  maxLines: 1, softWrap: false, style: _barCaptionStyle),
              const SizedBox(height: 3),
              value,
            ],
          ),
        ),
      ),
    ),
  );
  return tooltip == null ? tile : Tooltip(message: tooltip, child: tile);
}

/// A guide dial in the app bar — tapped to cycle. [buttonKey] marks the value
/// text, which sits inside the tile's tap area.
Widget _barDial({
  required String caption,
  required Key buttonKey,
  required String label,
  required Color colour,
  required String? tooltip,
  required VoidCallback onTap,
}) =>
    _barTile(
      caption: caption,
      tooltip: tooltip,
      onTap: onTap,
      value: KeyedSubtree(
        key: buttonKey,
        child: Text(label,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.fade,
            style: TextStyle(
                color: colour, fontSize: 12, fontWeight: FontWeight.w700)),
      ),
    );

/// A thin rule between tiles in the same app-bar group.
Widget _barDivider() =>
    Container(width: 1, height: 28, color: const Color(0x22ffffff));

/// TileSensor with a small play badge: the mascot that is the guide, now
/// playing your seat. Greyed and dimmed when Auto-Play is off, the same way
/// the guide toggle dims, and in full colour with a soft glow when on.
class _AutoPlayBadge extends StatelessWidget {
  const _AutoPlayBadge({required this.on, this.size = 24});
  final bool on;
  final double size;

  static const ColorFilter _greyscale = ColorFilter.matrix([
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0, 0, 0, 1, 0,
  ]);

  @override
  Widget build(BuildContext context) {
    final badge = size * 0.46;
    Widget mascot = Image.asset(
      kTileSensorAsset,
      width: size,
      height: size,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, __, ___) => Icon(Icons.school, size: size),
    );
    if (!on) {
      mascot = Opacity(
          opacity: 0.45,
          child: ColorFiltered(colorFilter: _greyscale, child: mascot));
    }
    return SizedBox(
      width: size + badge * 0.35,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          mascot,
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: badge,
              height: badge,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? AppColors.gold : const Color(0xff1c3534),
                border: Border.all(
                    color: on ? AppColors.gold : Colors.white38, width: 1),
                boxShadow: on
                    ? const [BoxShadow(color: Color(0x88caa24e), blurRadius: 6)]
                    : null,
              ),
              child: Icon(Icons.play_arrow,
                  size: badge * 0.8, color: on ? Colors.black : Colors.white54),
            ),
          ),
        ],
      ),
    );
  }
}

/// Colour for a hand focus, on a deliberately different axis from
/// [playStyleColor] so the two dials never read as one setting: this one runs
/// from the quick, cool blue of a fast cheap hand to the violet of a big slow
/// one.
Color handFocusColor(HandFocus focus) => switch (focus) {
      HandFocus.speed => const Color(0xff64b5f6),
      HandFocus.balanced => AppColors.goldText,
    };

/// Colour for a strategy, on a third axis again: points stays the same gold
/// every other dial's neutral setting uses, placement gets a podium-ish
/// magenta so the three dials never read as one setting even at a glance.
Color strategyColor(Strategy strategy) => switch (strategy) {
      Strategy.points => AppColors.goldText,
      Strategy.placement => const Color(0xffce93d8),
    };

/// Colour for who Auto-Play follows: the guide's green, or the Mortal
/// column's salmon.
Color brainColor(AutoplayBrain brain) => switch (brain) {
      AutoplayBrain.tilesense => const Color(0xff81c784),
      AutoplayBrain.mortal => const Color(0xffffab91),
    };

/// The dials the guide is playing right now, each in its own colour: points
/// early, placement in the final hands (see `autoDials`). Style and Strategy are left out under Hong Kong and Taiwanese
/// rules, which pin them.
Widget playingDialsText(GuideHost game, {Key? key, double fontSize = 12}) {
  final style = TextStyle(fontSize: fontSize, fontWeight: FontWeight.w700);
  const dot = TextSpan(text: ' · ', style: TextStyle(color: Colors.white38));
  return Text.rich(
    key: key,
    maxLines: 1,
    softWrap: false,
    TextSpan(style: style, children: [
      if (!game.round.ruleset.isChineseStyle) ...[
        TextSpan(
            text: game.playStyle.label,
            style: TextStyle(color: playStyleColor(game.playStyle))),
        dot,
      ],
      TextSpan(
          text: game.handFocus.label,
          style: TextStyle(color: handFocusColor(game.handFocus))),
      if (!game.round.ruleset.isChineseStyle) ...[
        dot,
        TextSpan(
            text: game.strategy.label,
            style: TextStyle(color: strategyColor(game.strategy))),
      ],
    ]),
  );
}

/// The design resolution the UI is authored at. Everything is laid out in these
/// logical pixels and then scaled as one unit. The ~2:1 ratio is deliberately
/// wide so a phone held in landscape fills almost the whole viewport with only
/// thin letterbox bars. This is also the shortest the canvas gets: a screen
/// squarer than this gets a taller one instead — see [canvasSizeFor].
const Size kDesignSize = Size(1600, 820);

/// The tallest canvas [canvasSizeFor] hands out, a little past a 4:3 screen.
const double kMaxCanvasHeight = 1200;

/// The shortest canvas the table is laid out on when it fills its window: the
/// 1600-wide hand across, and room for four pond rows above and below centre.
/// Below [kDesignSize]'s 820 so a phone's wider screen has no side bars.
const double kTableMinHeight = 780;

/// The canvas to lay the app out on for a window of [available] size. Always
/// [kDesignSize]'s width, so nothing reflows sideways; on a screen squarer
/// than 1600:820 (a tablet, most laptops) the height grows to match it, up to
/// [kMaxCanvasHeight], so the table gets taller instead of letterboxed. The
/// scale is the same either way — set by the width — so tiles don't change
/// size. Wider screens (phones) keep 820 and are letterboxed at the sides.
Size canvasSizeFor(Size available) {
  if (available.width <= 0 || available.height <= 0) return kDesignSize;
  final height = kDesignSize.width * available.height / available.width;
  return Size(kDesignSize.width,
      height.clamp(kDesignSize.height, kMaxCanvasHeight).toDouble());
}

/// Use compact controls when the canvas scales below 0.65x.
bool isPhoneLayout(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(1) > 1;

/// Colour shown in the letterbox bars around the scaled canvas.
const Color kLetterboxColor = AppColors.background;

class TileSenseApp extends StatelessWidget {
  const TileSenseApp({super.key});

  @override
  Widget build(BuildContext context) => Listener(
        // Redundant fallback for the native browser listener installed in
        // main(). Repeated resume calls are idempotent, and this is a no-op on
        // native platforms.
        behavior: HitTestBehavior.translucent,
        onPointerUp: (_) => Sfx.i.unlock(),
        // The chosen language (see [AppLanguageController]): a new one rebuilds
        // the app in it on the spot, keeping every screen's state.
        child: ValueListenableBuilder<AppLanguage>(
          valueListenable: AppLanguageController.instance,
          builder: (context, language, _) => MaterialApp(
            onGenerateTitle: (context) => context.l10n.appTitle,
            locale: language.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: AppColors.gold,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
            // Every size in this app is authored in kDesignSize's fixed logical
            // pixels and scaled as one unit by _FixedCanvas — but browsers each
            // set their own default system/accessibility text-scale factor
            // independently of that (e.g. Chrome for Android can differ from
            // Safari/Firefox on the very same device), which scales Text
            // separately from everything else and was exactly why things like
            // the centre status block or the rotate-landscape prompt rendered
            // taller / more loosely spaced on some browsers than others. Pin it
            // to 1.0 everywhere — including _LandscapeGate, which sits outside
            // _FixedCanvas's own MediaQuery override — so text renders at the
            // size it was authored at. The one exception is _FixedCanvas's
            // own phone boost, which depends only on how far the canvas is
            // shrunk, never on the browser.
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.noScaling),
              // Protect the root navigator too: dialogs and bottom sheets
              // open outside the scaled game canvas.
              child: _nativeAndroid
                  ? AnnotatedRegion<SystemUiOverlayStyle>(
                      value: const SystemUiOverlayStyle(
                        statusBarColor: Colors.transparent,
                        statusBarIconBrightness: Brightness.light,
                        systemNavigationBarColor: Colors.transparent,
                        systemNavigationBarIconBrightness: Brightness.light,
                        systemNavigationBarContrastEnforced: false,
                      ),
                      child: ColoredBox(
                        color: kLetterboxColor,
                        child: SafeArea(child: _LandscapeGate(child: child!)),
                      ),
                    )
                  : _LandscapeGate(child: child!),
            ),
            home: const GamePage(),
          ),
        ),
      );
}

/// Fits the design canvas inside the safe area. The playing table can use
/// the whole window, including space beyond the menu's authored dimensions.
class _FixedCanvas extends StatefulWidget {
  const _FixedCanvas({required this.child, required this.fillWindow});
  final Widget child;
  final bool fillWindow;

  /// Pinch-to-zoom is offered on touch platforms only. On a desktop browser a
  /// stray trackpad pinch scaling the table would be a nuisance, so the raw
  /// gesture is left unbound there — desktop gets [_deliberateZoom] instead,
  /// which only ever fires on purpose.
  ///
  /// An iPad running Safari in its "desktop" mode reports macOS and so misses
  /// out on pinch; it picks up the buttons in exchange.
  static bool get _pinchZoomable => switch (defaultTargetPlatform) {
        TargetPlatform.android ||
        TargetPlatform.iOS ||
        TargetPlatform.fuchsia =>
          true,
        _ => false,
      };

  /// The other half: on-screen buttons, a modifier-held wheel, and the zoom
  /// shortcuts every other desktop app uses. Everything here needs a
  /// deliberate act — a click, or a held Ctrl/Cmd — so nothing scales the
  /// table by accident the way a bare pinch or a bare scroll would.
  static bool get _deliberateZoom => !_pinchZoomable;

  @override
  State<_FixedCanvas> createState() => _FixedCanvasState();
}

class _FixedCanvasState extends State<_FixedCanvas> {
  final TransformationController _zoom = TransformationController();

  /// Panning is off until you have actually zoomed in. At rest the canvas
  /// exactly fills its box so there is nowhere to pan to anyway, and leaving it
  /// on would have one-finger drags fighting the hand strip and the builder's
  /// tile palette for the same gesture.
  bool _zoomedIn = false;

  /// Keyboard focus for the zoom shortcuts. Kept unfocusable by traversal so
  /// it never steals a tab stop from the game itself; it only ever holds focus
  /// because it is the outermost scope.
  final FocusNode _keys = FocusNode(debugLabel: 'zoom', skipTraversal: true);

  static const double _minScale = 1;
  static const double _maxScale = 4;

  /// One press of a button or a shortcut. A ratio rather than a step, so the
  /// same press feels the same at every magnification.
  static const double _zoomStep = 1.25;

  @override
  void initState() {
    super.initState();
    _zoom.addListener(_onZoom);
  }

  @override
  void dispose() {
    _zoom.removeListener(_onZoom);
    _zoom.dispose();
    _keys.dispose();
    super.dispose();
  }

  void _onZoom() {
    final zoomedIn = _zoom.value.getMaxScaleOnAxis() > 1.01;
    if (zoomedIn != _zoomedIn) setState(() => _zoomedIn = zoomedIn);
  }

  double get _scale => _zoom.value.getMaxScaleOnAxis();

  /// Scale to [target], keeping the middle of the viewport where it is.
  ///
  /// [InteractiveViewer] owns the translation as well as the scale, so this
  /// cannot just write a scale in: at 2x the canvas is twice the size of its
  /// box and the offset decides which half you are looking at. Rebuilding the
  /// matrix around the centre is what stops a button press from jumping you
  /// to a corner.
  void _zoomTo(double target, {Offset? focalPoint}) {
    final clamped = target.clamp(_minScale, _maxScale);
    final box = context.findRenderObject() as RenderBox?;
    final size = box?.size ?? kDesignSize;
    final focal = focalPoint ?? size.center(Offset.zero);

    final current = _scale;
    if ((clamped - current).abs() < 0.001) return;

    // The scene point under [focal] has to stay under it afterwards.
    final translation = _zoom.value.getTranslation();
    final scenePoint = Offset(
      (focal.dx - translation.x) / current,
      (focal.dy - translation.y) / current,
    );
    final next = Matrix4.identity()
      ..translateByDouble(focal.dx - scenePoint.dx * clamped,
          focal.dy - scenePoint.dy * clamped, 0, 1)
      ..scaleByDouble(clamped, clamped, clamped, 1);

    // Never leave the box showing letterbox where canvas should be: at 1x the
    // canvas fills it exactly, so the offset has to come back to zero.
    _zoom.value = clamped <= _minScale ? Matrix4.identity() : next;
  }

  void _zoomBy(double factor, {Offset? focalPoint}) =>
      _zoomTo(_scale * factor, focalPoint: focalPoint);

  /// Ctrl/Cmd + wheel, the way every map and document viewer does it. A bare
  /// scroll is deliberately left alone — it belongs to whatever is under the
  /// pointer, and hijacking it would make the table lurch while you were
  /// reading the guide panel.
  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    if (!HardwareKeyboard.instance.isControlPressed &&
        !HardwareKeyboard.instance.isMetaPressed) {
      return;
    }
    final box = context.findRenderObject() as RenderBox?;
    final focal = box?.globalToLocal(event.position) ?? event.localPosition;
    _zoomBy(event.scrollDelta.dy < 0 ? _zoomStep : 1 / _zoomStep,
        focalPoint: focal);
  }

  /// The desktop zoom surface: the same [InteractiveViewer] the touch build
  /// uses, but driven only on purpose — a held Ctrl/Cmd with the wheel, the
  /// usual keyboard shortcuts, or the buttons. Dragging to pan still works
  /// once zoomed, and is still off at 1x so it cannot fight the hand strip.
  Widget _desktopZoomable(Widget canvas) {
    return Shortcuts(
      shortcuts: <ShortcutActivator, Intent>{
        // Both the main-row and numpad forms, and with shift held, because
        // "+" on most layouts *is* shift-equals.
        for (final key in [
          LogicalKeyboardKey.equal,
          LogicalKeyboardKey.add,
          LogicalKeyboardKey.numpadAdd,
        ]) ...{
          SingleActivator(key, control: true): const _ZoomIntent(_zoomStep),
          SingleActivator(key, meta: true): const _ZoomIntent(_zoomStep),
          SingleActivator(key, control: true, shift: true):
              const _ZoomIntent(_zoomStep),
          SingleActivator(key, meta: true, shift: true):
              const _ZoomIntent(_zoomStep),
        },
        for (final key in [
          LogicalKeyboardKey.minus,
          LogicalKeyboardKey.numpadSubtract,
        ]) ...{
          SingleActivator(key, control: true): const _ZoomIntent(1 / _zoomStep),
          SingleActivator(key, meta: true): const _ZoomIntent(1 / _zoomStep),
        },
        for (final key in [
          LogicalKeyboardKey.digit0,
          LogicalKeyboardKey.numpad0,
        ]) ...{
          SingleActivator(key, control: true): const _ZoomIntent(null),
          SingleActivator(key, meta: true): const _ZoomIntent(null),
        },
      },
      child: Actions(
        actions: <Type, Action<Intent>>{
          _ZoomIntent: CallbackAction<_ZoomIntent>(
            onInvoke: (intent) {
              final factor = intent.factor;
              if (factor == null) {
                _zoomTo(_minScale);
              } else {
                _zoomBy(factor);
              }
              return null;
            },
          ),
        },
        child: Focus(
          focusNode: _keys,
          autofocus: true,
          child: Listener(
            onPointerSignal: _onPointerSignal,
            child: InteractiveViewer(
              transformationController: _zoom,
              minScale: _minScale,
              maxScale: _maxScale,
              panEnabled: _zoomedIn,
              // The wheel is handled above, under a modifier. Leaving the
              // viewer's own scale gesture on would also bind a bare trackpad
              // pinch, which is the accident this build avoids.
              scaleEnabled: false,
              child: canvas,
            ),
          ),
        ),
      ),
    );
  }

  /// The zoom controls. Only built on desktop;
  /// on touch, pinch is the natural gesture and the buttons would only cover
  /// the table. Reset is only offered once there is something to reset.
  Widget _zoomControls() {
    Widget button(IconData icon, String tip, VoidCallback? onTap, Key key) =>
        Tooltip(
          message: tip,
          child: IconButton(
            key: key,
            icon: Icon(icon, size: 18),
            onPressed: onTap,
            visualDensity: VisualDensity.compact,
            constraints: const BoxConstraints.tightFor(width: 30, height: 30),
            padding: EdgeInsets.zero,
            color: Colors.white70,
            disabledColor: Colors.white24,
            hoverColor: const Color(0x22ffffff),
          ),
        );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x99000000),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          button(
              Icons.remove,
              context.l10n.zoomOut,
              _scale > _minScale + 0.001 ? () => _zoomBy(1 / _zoomStep) : null,
              const Key('zoomOut')),
          button(
              Icons.add,
              context.l10n.zoomIn,
              _scale < _maxScale - 0.001 ? () => _zoomBy(_zoomStep) : null,
              const Key('zoomIn')),
          button(
              Icons.crop_free,
              context.l10n.zoomReset,
              _zoomedIn ? () => _zoomTo(_minScale) : null,
              const Key('zoomReset')),
        ],
      ),
    );
  }

  /// The zoom controls, bottom-right over the letterbox bar. Desktop only.
  Widget _corner() => _FixedCanvas._deliberateZoom
      ? Positioned(right: 6, bottom: 6, child: _zoomControls())
      : const SizedBox.shrink();

  @override
  Widget build(BuildContext context) {
    Widget canvasFor(Size size, double fit, Size window) {
      final scaled = FittedBox(
        fit: widget.fillWindow ? BoxFit.contain : BoxFit.scaleDown,
        child: SizedBox(
          width: size.width,
          height: size.height,
          // Give the subtree a MediaQuery that reflects the canvas, not
          // the browser window, so SafeArea / layout math stays stable.
          // The real insets are handled by the SafeArea below, before the
          // canvas is sized, so there is nothing left for the subtree to
          // dodge.
          child: MediaQuery(
            // A phone shrinks the canvas to about half size, which
            // leaves authored text a few points tall, so text grows by
            // up to 1.35x once the canvas is shrunk below 0.65x. Desktop
            // and large tablets stay at 1.0.
            data: MediaQuery.of(context).copyWith(
              size: size,
              padding: EdgeInsets.zero,
              viewInsets: EdgeInsets.zero,
              viewPadding: EdgeInsets.zero,
              textScaler: TextScaler.linear((0.65 / fit).clamp(1.0, 1.35)),
            ),
            child: widget.child,
          ),
        ),
      );
      // Centre loosens the constraints, and a loose FittedBox never grows past
      // its child. The table sizes its canvas to the window's own shape, so
      // the box in between pins it to the window and it scales up as well as
      // down. The tree keeps the same shape either way, so going from a menu
      // to the table updates this subtree instead of rebuilding it.
      return Center(
        child: SizedBox(
          width: widget.fillWindow ? window.width : null,
          height: widget.fillWindow ? window.height : null,
          child: scaled,
        ),
      );
    }

    return ColoredBox(
      color: kLetterboxColor,
      // Fit the canvas inside the real safe area rather than under it. A
      // notched iPhone held in landscape insets ~59px on the notch side, which
      // is more than the letterbox bars this aspect ratio leaves — so without
      // this the guide panel's outer edge sits under the notch. The letterbox
      // colour fills the inset, so nothing looks cut off.
      child: SafeArea(
        child: Padding(
          // The canvas consumes the keyboard inset before scaling. Its
          // descendants see zero viewInsets in their virtual coordinates.
          padding: _nativeAndroid
              ? MediaQuery.viewInsetsOf(context)
              : EdgeInsets.zero,
          child: LayoutBuilder(builder: (context, c) {
            var size = canvasSizeFor(c.biggest);
            if (widget.fillWindow && !c.biggest.isEmpty) {
              // Keep the full hand across and the table's minimum height, and
              // give any extra width or height to the felt.
              final scale = math.min(c.maxWidth / kDesignSize.width,
                  c.maxHeight / kTableMinHeight);
              size = c.biggest / scale;
            }
            final fit = math.min(
                c.biggest.width / size.width, c.biggest.height / size.height);
            final canvas = canvasFor(size, fit, c.biggest);
            return Stack(
              children: [
                Positioned.fill(
                  child: _FixedCanvas._deliberateZoom
                      ? _desktopZoomable(canvas)
                      : _FixedCanvas._pinchZoomable
                          ? InteractiveViewer(
                              transformationController: _zoom,
                              minScale: _minScale,
                              maxScale: _maxScale,
                              panEnabled: _zoomedIn,
                              child: canvas,
                            )
                          : canvas,
                ),
                _corner(),
              ],
            );
          }),
        ),
      ),
    );
  }
}

/// One suggestion for making the game harder, offered once enough hands have
/// been won (see `logic/progress.dart`). Asks first: nothing changes until its
/// button is pressed, and "Stop suggesting" ends them all.
class _NudgeCard extends StatelessWidget {
  const _NudgeCard({
    required this.ruleset,
    required this.minimumFaan,
    required this.onRuleset,
    required this.onMinimumFaan,
  });

  final Ruleset ruleset;
  final int minimumFaan;
  final ValueChanged<Ruleset> onRuleset;
  final ValueChanged<int> onMinimumFaan;

  @override
  Widget build(BuildContext context) {
    if (!ProgressStore.nudgesEnabled) return const SizedBox.shrink();
    final store = ProgressStore.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([store, BeginnerGuide.on]),
      builder: (context, _) {
        final nudge = dueNudge(store.value,
            simpleGuide: BeginnerGuide.on.value,
            ruleset: ruleset,
            minimumFaan: minimumFaan);
        if (nudge == null) return const SizedBox.shrink();
        final l10n = context.l10n;
        final wins = store.value.wins;
        final next = nextRuleset(ruleset);
        final nextName = next == null ? '' : l10n.rulesetName(next);
        final (text, action, accept) = switch (nudge) {
          Nudge.fullGuide => (
              l10n.nudgeFullGuide(wins),
              l10n.nudgeFullGuideAction,
              () => BeginnerGuide.set(false),
            ),
          Nudge.higherMinimum => (
              l10n.nudgeMinimum(wins),
              l10n.nudgeMinimumAction,
              () => onMinimumFaan(1),
            ),
          Nudge.newRuleset => (
              l10n.nudgeRuleset(wins, nextName),
              l10n.nudgeRulesetAction(nextName),
              () => onRuleset(next!),
            ),
        };
        return Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: Container(
            key: const Key('nudgeCard'),
            width: 640,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            decoration: BoxDecoration(
              color: const Color(0x2280cbc4),
              border: Border.all(color: AppColors.link),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text(text,
                    key: const Key('nudgeText'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 16, height: 1.4)),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  children: [
                    ElevatedButton(
                      key: const Key('nudgeAction'),
                      onPressed: () {
                        accept();
                        store.finish(nudge);
                      },
                      style: AppButtons.primary(),
                      child: Text(action,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    TextButton(
                      key: const Key('nudgeNotNow'),
                      onPressed: () => store.finish(nudge),
                      child: Text(l10n.nudgeNotNow),
                    ),
                    TextButton(
                      key: const Key('nudgeStop'),
                      onPressed: store.mute,
                      style:
                          TextButton.styleFrom(foregroundColor: Colors.white54),
                      child: Text(l10n.nudgeStop),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Full screen, as a labelled link or (on the title screen, under the
/// buttons) an icon alone.
class _FullscreenButton extends StatefulWidget {
  const _FullscreenButton({this.compact = false});

  /// Icon only, its name in the tooltip.
  final bool compact;

  @override
  State<_FullscreenButton> createState() => _FullscreenButtonState();
}

class _FullscreenButtonState extends State<_FullscreenButton> {
  void Function()? _unlisten;

  @override
  void initState() {
    super.initState();
    _unlisten = fs.listenFullscreenChange(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _unlisten?.call();
    super.dispose();
  }

  void _showInstallHelp() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.installTitle),
        content: Text(context.l10n.installBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.gotIt),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!fs.fullscreenButtonVisible) return const SizedBox.shrink();
    final full = fs.isFullscreen;
    final onPressed = fs.canFullscreen ? fs.toggleFullscreen : _showInstallHelp;
    if (widget.compact) {
      return _TitleIconButton(
        id: 'fullscreen',
        tooltip:
            full ? context.l10n.fullscreenExit : context.l10n.fullscreenTooltip,
        icon: Icon(full ? Icons.fullscreen_exit : Icons.fullscreen),
        onPressed: onPressed,
      );
    }
    return Tooltip(
      message:
          full ? context.l10n.fullscreenExit : context.l10n.fullscreenTooltip,
      child: TextButton.icon(
        key: const Key('fullscreen'),
        icon: Icon(full ? Icons.fullscreen_exit : Icons.fullscreen, size: 22),
        label:
            Text(full ? context.l10n.fullscreenExit : context.l10n.fullscreen),
        onPressed: fs.canFullscreen ? fs.toggleFullscreen : _showInstallHelp,
        style: AppButtons.link(fontSize: 16),
      ),
    );
  }
}

/// "Update" button, shown on the welcome screen. Web only. An installed or
/// home-screen app has no reload control and nothing in the bundle is
/// content-hashed, so this is how a player picks up a new deploy: it asks the
/// server which build it has, then reloads with every cache dropped. Only on
/// the welcome screen, so a reload never lands mid-match.
class _UpdateButton extends StatefulWidget {
  const _UpdateButton({this.compact = false});

  /// Icon only, its name in the tooltip.
  final bool compact;

  @override
  State<_UpdateButton> createState() => _UpdateButtonState();
}

class _UpdateButtonState extends State<_UpdateButton> {
  bool _busy = false;

  Future<void> _onPressed() async {
    setState(() => _busy = true);
    final status = await upd.checkForUpdate();
    if (!mounted) return;
    setState(() => _busy = false);
    final l10n = context.l10n;
    final (title, body, action) = switch (status) {
      upd.UpdateStatus.updateAvailable => (
          l10n.updateAvailableTitle,
          l10n.updateAvailableBody,
          l10n.updateNow,
        ),
      upd.UpdateStatus.upToDate => (
          l10n.upToDateTitle,
          l10n.upToDateBody,
          l10n.refreshAnyway,
        ),
      upd.UpdateStatus.unknown => (
          l10n.refreshTitle,
          l10n.refreshUnknownBody,
          l10n.refresh,
        ),
    };
    final go = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.notNow),
          ),
          TextButton(
            key: const Key('updateConfirm'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    );
    if (go != true || !mounted) return;
    setState(() => _busy = true);
    await upd.applyUpdate();
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    if (!upd.updateButtonVisible) return const SizedBox.shrink();
    if (widget.compact) {
      return _TitleIconButton(
        id: 'updateApp',
        tooltip: context.l10n.updateTooltip,
        icon: _busy
            ? const SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(strokeWidth: 3),
              )
            : const Icon(Icons.refresh),
        onPressed: _busy ? null : _onPressed,
      );
    }
    return Tooltip(
      message: context.l10n.updateTooltip,
      child: TextButton.icon(
        key: const Key('updateApp'),
        icon: _busy
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.refresh, size: 22),
        label: Text(_busy ? context.l10n.working : context.l10n.update),
        onPressed: _busy ? null : _onPressed,
        style: AppButtons.link(fontSize: 16),
      ),
    );
  }
}

/// Blocks portrait orientation: web can't reliably lock rotation, so instead of
/// squashing the landscape layout we show a rotate prompt until the viewport is
/// wider than it is tall.
///
/// The prompt is laid *over* [child] rather than swapped in for it. Swapping
/// unmounts the whole game subtree, which disposes [GameController] and drops
/// the match on the floor — so on web, where this gate is the only rotation
/// handling there is, turning a phone (or dragging a desktop window taller than
/// it is wide) silently restarted the game and bounced you back to the welcome
/// screen. Keeping the subtree mounted means the match you were playing is
/// still there, mid-hand, when the viewport goes back to landscape.
class _LandscapeGate extends StatelessWidget {
  const _LandscapeGate({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final landscape = size.width >= size.height;
    return Stack(
      fit: StackFit.expand,
      children: [
        // maintainState keeps the game alive while portrait hides it: no
        // painting, no hit testing, no ticking — but no teardown either.
        Visibility(
          visible: landscape,
          maintainState: true,
          child: child,
        ),
        // Keep open sheets and dialogs behind the prompt too. Its language
        // picker needs a navigator of its own while the game navigator is hidden.
        if (!landscape)
          HeroControllerScope.none(
            child: Navigator(
              onGenerateRoute: (_) => MaterialPageRoute<void>(
                builder: (_) => _RotatePrompt(canRotate: _canRotateDevice),
              ),
            ),
          ),
      ],
    );
  }
}

/// Whether the person can fix a portrait viewport by turning the device, as
/// opposed to widening a desktop browser window. iPadOS Safari reports a macOS
/// platform, so a Mac user agent with a multi-touch screen is an iPad.
bool get _canRotateDevice {
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
    case TargetPlatform.iOS:
    case TargetPlatform.fuchsia:
      return true;
    case TargetPlatform.macOS:
      return hasMultiTouch;
    case TargetPlatform.windows:
    case TargetPlatform.linux:
      return false;
  }
}

/// Full-screen cover shown while the viewport is portrait. Opaque to hit tests
/// so nothing reaches the game held behind it — all but its language picker,
/// so the prompt itself can be read in your own language.
class _RotatePrompt extends StatelessWidget {
  const _RotatePrompt({required this.canRotate});

  /// Phones and tablets are asked to turn; desktop browsers to widen the window.
  final bool canRotate;

  @override
  Widget build(BuildContext context) => Stack(
        fit: StackFit.expand,
        children: [
          const AbsorbPointer(child: ColoredBox(color: kLetterboxColor)),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(canRotate ? Icons.screen_rotation : Icons.open_in_full,
                      color: Colors.white70, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    canRotate
                        ? context.l10n.rotatePrompt
                        : context.l10n.widenPrompt,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Material(
                    type: MaterialType.transparency,
                    child: LanguageButton(),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
}

class GamePage extends StatefulWidget {
  const GamePage({super.key, this.createGame});

  /// Allows startup tests to observe when the first real game is created.
  final GameController Function(Ruleset, List<Character>, int, bool)?
      createGame;

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  GameController? _controller;
  GameController get _game => _controller!;

  /// A fresh random seating for the next single-player game; the
  /// character-select page still lets the player change any of it.
  void _rerollCharacters() =>
      _characters.setAll(0, randomSeatCharacters(null, _selectedRuleset));
  Ruleset _selectedRuleset = Ruleset.hongKong;
  final List<Character> _characters = randomSeatCharacters();
  int _startingDealer = 0;
  bool _hanchan = true;
  int _minimumFaan = HongKongRules.defaultMinimumFaan;
  int _minimumPoints = TaiwaneseRules.defaultMinimumPoints;
  bool _startingGame = false;
  // The first-run lesson is showing; [_learningThenStart] says whether
  // finishing it carries on to character select (it came from Start) or
  // back to the welcome screen (it came from the Learn to play link).
  bool _learning = false;
  // The practice hands are showing.
  bool _practicing = false;
  // The daily quiz is showing.
  bool _dailyQuiz = false;
  bool _learningThenStart = false;
  bool _startFailed = false;
  int _startRequest = 0;
  // Off by default so a new player sees the plain table first; the TileSensor
  // button beside the hand turns it on.
  bool _showGuide = false;
  // The table tour is up, over the first hand (or on request).
  bool _touring = false;
  // The Learn popup's Table tour asked for the tour with the next game.
  bool _tourRequested = false;
  // The tour paused the game itself, so it resumes it when done.
  bool _tourPaused = false;
  final _tourTargets = TableTourTargets();
  // Shown once per app load, ahead of the table; the Start button hides it
  // for the rest of the session.
  bool _showWelcome = true;

  // The Custom Hand & Context Builder, reached from the welcome screen. It
  // owns its own controller and never touches [_game], so a game in progress
  // is still here when you come back.
  bool _showBuilder = false;

  // Who sits where in the builder, drawn afresh each time it opens: it has no
  // character-select step of its own.
  Wind _builderWind = Wind.east;

  // The character-select screen between the welcome screen and the offline
  // table.
  bool _choosingCharacters = false;

  // Online multiplayer, reached from the welcome screen. Like the builder it
  // owns its own controller (an [OnlineGameController], not [_game]) so
  // leaving it back to the menu never disturbs an offline game in progress.
  bool _showOnline = false;

  // Prefilled into the join-code field from a shared `?join=CODE` link,
  // read once at startup.
  String? _joinCode;

  // An online game this device left while it was still going, picked from
  // the welcome screen's Rejoin button: the lobby opens straight back into it.
  String? _rejoinCode;

  // Push buffered telemetry when the tab is hidden or the app is torn down, so
  // completed rounds aren't stranded. No-op unless the app was built with
  // --dart-define=TELEMETRY=true.
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onHide: () => _controller?.flushTelemetry(),
    onDetach: () => _controller?.flushTelemetry(),
  );

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
    _lifecycle; // instantiate the listener
    // A shared room link (https://…/tilesense/?join=CODE) jumps straight
    // into the join flow instead of the welcome screen.
    final join = kIsWeb ? Uri.base.queryParameters['join'] : null;
    if (join != null && join.isNotEmpty) {
      _joinCode = join;
      _showWelcome = false;
      _showOnline = true;
    }
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    HardwareKeyboard.instance.removeHandler(_onKey);
    _controller?.dispose();
    super.dispose();
  }

  // Esc toggles pause and Ctrl/Cmd+Z takes back your last move (handled here
  // because on web widget shortcuts miss the canvas).
  bool _onKey(KeyEvent e) {
    if (e is! KeyDownEvent) return false;
    if (_showWelcome || _showBuilder || _showOnline || _startingGame) {
      return false;
    }
    if (e.logicalKey == LogicalKeyboardKey.escape) {
      _controller?.togglePause();
      return true;
    }
    final keys = HardwareKeyboard.instance;
    if (e.logicalKey == LogicalKeyboardKey.keyZ &&
        (keys.isControlPressed || keys.isMetaPressed) &&
        (_controller?.canUndo ?? false)) {
      _controller!.undo();
      return true;
    }
    return false;
  }

  /// ", 3-tai minimum" for the ruleset label's tooltip; empty under riichi.
  String _minimumSentence() => _game.ruleset.isHongKong
      ? context.l10n.minimumFaanSentence(_game.minimumFaan)
      : _game.ruleset.isTaiwanese
          ? context.l10n.minimumTaiSentence(_game.minimumPoints)
          : '';

  /// "3 tai min" beside the ruleset label, only when the table's minimum
  /// isn't its ruleset's default.
  String? _minimumTag() => _game.ruleset.isHongKong &&
          _game.minimumFaan != HongKongRules.defaultMinimumFaan
      ? context.l10n.minimumFaanTag(_game.minimumFaan)
      : _game.ruleset.isTaiwanese &&
              _game.minimumPoints != TaiwaneseRules.defaultMinimumPoints
          ? context.l10n.minimumTaiTag(_game.minimumPoints)
          : null;

  void _toggleGuide() => setState(() => _showGuide = !_showGuide);

  /// New game sits beside pause, an easy mis-tap on a phone, and throws away
  /// the game in progress — so a game that is still being played asks first.
  /// One that has already ended starts straight away.
  Future<void> _confirmNewGame() => _confirmLosingGame(
        keyPrefix: 'newGame',
        title: context.l10n.newGameConfirmTitle,
        confirm: context.l10n.newGame,
        then: _game.newGame,
      );

  /// Switching between the full game and East only deals a new game too, so
  /// it asks the same way.
  Future<void> _confirmToggleLength() {
    final full = !_game.hanchan;
    return _confirmLosingGame(
      keyPrefix: 'lengthChange',
      title: context.l10n.lengthChangeConfirmTitle(full
          ? (_game.ruleset.isSichuan
              ? context.l10n.sichuanFullGame
              : _game.ruleset.isMcr
                  ? context.l10n.mcrFullGame
                  : context.l10n.hanchan)
          : context.l10n.eastOnly),
      confirm: context.l10n.lengthChangeConfirm,
      then: () => _game.setHanchan(full),
    );
  }

  /// Runs [then], which abandons the game in progress, once the player
  /// confirms — or straight away if the game has already ended.
  Future<void> _confirmLosingGame({
    required String keyPrefix,
    required String title,
    required String confirm,
    required VoidCallback then,
  }) async {
    if (_game.phase == GamePhase.gameEnd) {
      then();
      return;
    }
    final go = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(context.l10n.newGameConfirmBody),
        actions: [
          TextButton(
            key: Key('${keyPrefix}Cancel'),
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.keepPlaying),
          ),
          FilledButton(
            key: Key('${keyPrefix}Confirm'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirm),
          ),
        ],
      ),
    );
    if ((go ?? false) && mounted) then();
  }

  // Leaving a game in progress for the welcome screen — the only way there to
  // reach the Custom Hand & Context Builder — pauses it so bots and autoplay
  // don't keep running unattended; Start un-pauses it again on the way back.
  void _backToMenu() {
    if (!_game.paused) _game.togglePause();
    setState(() {
      _selectedRuleset = _game.ruleset;
      _characters.setAll(0, _game.seatCharacters);
      _startingDealer = _game.startingDealer;
      _hanchan = _game.hanchan;
      _minimumFaan = _game.minimumFaan;
      _minimumPoints = _game.minimumPoints;
      _showWelcome = true;
    });
  }

  Future<void> _startOffline() async {
    final request = ++_startRequest;
    setState(() {
      _startingGame = true;
      _startFailed = false;
    });
    if (Sfx.i.enabled) unawaited(Sfx.i.preload(characters: _characters));
    // Give the loading screen a frame before dealing and analysing a hand.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || request != _startRequest) return;
    try {
      if (_controller == null) {
        _controller = widget.createGame?.call(
                _selectedRuleset, _characters, _startingDealer, _hanchan) ??
            GameController(
              ruleset: _selectedRuleset,
              seatCharacters: _characters,
              startingDealer: _startingDealer,
              hanchan: _hanchan,
              minimumFaan: _minimumFaan,
              minimumPoints: _minimumPoints,
            );
        _game.setMinimumFaan(_minimumFaan);
        _game.setMinimumPoints(_minimumPoints);
      } else {
        _game.setRuleset(_selectedRuleset);
        _game.setHanchan(_hanchan);
        _game.setMinimumFaan(_minimumFaan);
        _game.setMinimumPoints(_minimumPoints);
        _game.setStartingDealer(_startingDealer);
        for (var seat = 0; seat < _characters.length; seat++) {
          _game.setSeatCharacter(seat, _characters[seat]);
        }
        // Start picks up the game left under way, but one that has ended has
        // nothing to resume: deal a fresh game rather than show its final
        // scores under the characters just picked. (The setters above deal
        // one themselves when the rules, length or dealer changed.)
        if (_game.phase == GamePhase.gameEnd) _game.newGame();
        if (_game.paused) _game.togglePause();
      }
      setState(() {
        _startingGame = false;
        _choosingCharacters = false;
        _showWelcome = false;
      });
      // A newcomer's first hand, or a replay asked for from the Learn popup,
      // opens with the table tour.
      if (_tourRequested || TableTour.shouldAutoShow) _startTour();
      _tourRequested = false;
    } catch (_) {
      setState(() => _startFailed = true);
    }
  }

  @override
  Widget build(BuildContext context) => _FixedCanvas(
        fillWindow:
            _showOnline || (!_showWelcome && !_startingGame && !_showBuilder),
        child: Builder(builder: _buildPage),
      );

  Widget _buildPage(BuildContext context) {
    if (_startingGame) {
      return StartupScreen(
        label: context.l10n.loadingTable,
        onRetry: _startFailed ? _startOffline : null,
        onBack: () => setState(() {
          _startRequest++;
          _startingGame = false;
        }),
      );
    }
    if (_showBuilder) {
      return FeatureLoader(
        key: const Key('builderLoader'),
        load: scenario.loadLibrary,
        label: context.l10n.loadingBuilder,
        onBack: () => setState(() => _showBuilder = false),
        builder: (_) => scenario.ScenarioPage(
          initialRuleset: _selectedRuleset,
          seatWind: _builderWind,
          onExit: () => setState(() => _showBuilder = false),
        ),
      );
    }
    if (_showOnline) {
      void exitOnline() => setState(() {
            _showOnline = false;
            _joinCode = null;
            _rejoinCode = null;
            _showWelcome = true;
          });
      return FeatureLoader(
        key: const Key('onlineLoader'),
        load: online.loadLibrary,
        label: context.l10n.loadingMultiplayer,
        onBack: exitOnline,
        builder: (_) => online.OnlinePage(
          initialRuleset: _selectedRuleset,
          initialJoinCode: _joinCode,
          initialRejoinCode: _rejoinCode,
          onExit: exitOnline,
        ),
      );
    }
    if (_showWelcome) {
      if (_practicing) {
        return PracticePage(
          ruleset: _selectedRuleset,
          onExit: () => setState(() => _practicing = false),
        );
      }
      if (_dailyQuiz) {
        return FeatureLoader(
          key: const Key('quizLoader'),
          load: quiz.loadLibrary,
          label: context.l10n.loadingQuiz,
          onBack: () => setState(() => _dailyQuiz = false),
          builder: (_) => quiz.DailyQuizScreen(
            ruleset: _selectedRuleset,
            onExit: () => setState(() => _dailyQuiz = false),
          ),
        );
      }
      if (_learning) {
        return LearnToPlayPage(
          ruleset: _selectedRuleset,
          onBack: () => setState(() => _learning = false),
          onFinish: () => setState(() {
            LearnToPlay.markSeen();
            _learning = false;
            _choosingCharacters = _learningThenStart;
          }),
        );
      }
      if (_choosingCharacters) {
        return CharacterSelectPage(
          seatCharacters: _characters,
          onSeatCharacter: (seat, c) => setState(() => _characters[seat] = c),
          startingDealer: _startingDealer,
          onStartingDealer: (seat) => setState(() => _startingDealer = seat),
          onRandomize: () => setState(() {
            _characters.setAll(
                0, randomSeatCharacters(null, _selectedRuleset));
            _startingDealer = randomStartingDealer();
          }),
          advanceLabel: context.l10n.start,
          ruleset: _selectedRuleset,
          onRuleset: (r) => setState(() {
            // Riichi and sanma seat Saeko and Nagomi, the bots on Mortal.
            if (r.isJapanese && r != _selectedRuleset) {
              botSeatCharacters(r).forEach((s, c) => _characters[s] = c);
            }
            _selectedRuleset = r;
          }),
          soundOn: Sfx.i.enabled,
          onSoundOn: (on) => setState(() {
            Sfx.i.enabled = on;
            if (on) Sfx.i.unlock();
          }),
          hanchan: _hanchan,
          onHanchan: (h) => setState(() => _hanchan = h),
          minimumFaan: _minimumFaan,
          onMinimumFaan: (n) => setState(() => _minimumFaan = n),
          minimumPoints: _minimumPoints,
          onMinimumPoints: (n) => setState(() => _minimumPoints = n),
          onBack: () => setState(() => _choosingCharacters = false),
          onAdvance: _startOffline,
        );
      }
      return _WelcomeScreen(
        ruleset: _selectedRuleset,
        onRuleset: (r) => setState(() => _selectedRuleset = r),
        onStart: () => setState(() {
          _rerollCharacters();
          // A first-time player gets the lesson before choosing characters.
          if (LearnToPlay.shouldAutoShow) {
            _learning = true;
            _learningThenStart = true;
          } else {
            _choosingCharacters = true;
          }
        }),
        onLearn: () => setState(() {
          _learning = true;
          _learningThenStart = false;
        }),
        onPractice: () => setState(() => _practicing = true),
        onDailyQuiz: () => setState(() => _dailyQuiz = true),
        // The tour runs over a real table: start a game, as Start does.
        onTableTour: () => setState(() {
          _tourRequested = true;
          _rerollCharacters();
          _choosingCharacters = true;
        }),
        minimumFaan: _minimumFaan,
        onMinimumFaan: (n) => setState(() => _minimumFaan = n),
        onBuild: () => setState(() {
          _builderWind = Wind.values[randomStartingDealer()];
          _showBuilder = true;
        }),
        onPlayOnline: () => setState(() => _showOnline = true),
        rejoinCode: GuestIdentity.load().activeRoomCode,
        onRejoin: (code) => setState(() {
          _rejoinCode = code;
          _showOnline = true;
        }),
      );
    }
    _game.guideVisible = _showGuide; // read only by telemetry
    // On a phone every control in this bar is too small to tap, so the bar
    // keeps only its information and the controls move to one Menu button
    // under the right thumb, beside your hand, which opens them at full size.
    final phone = isPhoneLayout(context);
    // The table tour, when it is up, covers the whole screen, bar included.
    return Stack(children: [
      _gameScaffold(context, phone),
      if (_touring)
        Positioned.fill(
          child: TableTourOverlay(
            targets: _tourTargets,
            phone: phone,
            onDone: _endTour,
            onOpenRules: () => showRulesReader(context, _game.ruleset,
                minimumFaan: _game.minimumFaan,
                minimumPoints: _game.minimumPoints),
          ),
        ),
    ]);
  }

  /// Opens the table tour, holding the game still while it is up.
  void _startTour() {
    _tourPaused = !_game.paused;
    if (_tourPaused) _game.togglePause();
    setState(() => _touring = true);
  }

  void _endTour() {
    if (_tourPaused && _game.paused) _game.togglePause();
    _tourPaused = false;
    setState(() => _touring = false);
  }

  Widget _gameScaffold(BuildContext context, bool phone) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50,
        titleSpacing: 12,
        leadingWidth: BarBackButton.leadingWidth,
        leading: phone
            ? null
            : KeyedSubtree(
                // The tour's last step points here on a larger screen.
                key: _tourTargets.menu,
                child: BarBackButton(
                  buttonKey: const Key('backToMenu'),
                  label: context.l10n.menu,
                  tooltip: context.l10n.menuTooltip,
                  onPressed: _backToMenu,
                ),
              ),
        // The bar's own controls on the left, then the across seat — up here
        // rather than on the felt, so the ponds get that row's height.
        title: AnimatedBuilder(
          animation: _game,
          builder: (context, _) => TableBarTitle(
            game: _game,
            // The leading width plus the titleSpacing above.
            titleStart: phone ? 12 : BarBackButton.leadingWidth + 12,
            leading: phone
                ? const Text('TileSense')
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // No TileSensor up here: the guide toggle is the big one beside
                      // your hand, and the TileSensor in this bar is Auto-Play's — one
                      // mascot button per bar, so neither reads as the other.
                      const Text('TileSense'),
                      const SizedBox(width: 16),
                      // Which rules the table plays — a label, not a switch: the style
                      // is fixed for the game once it is under way. It is chosen on the
                      // welcome and character screens, reached with the back arrow.
                      AnimatedBuilder(
                        animation: _game,
                        builder: (context, _) => Tooltip(
                          message: context.l10n.playingRulesTooltip(
                              context.l10n.rulesetTooltipName(_game.ruleset),
                              _minimumSentence()),
                          child: Padding(
                            key: const Key('ruleset'),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 6),
                            child: RulesetFlagLabel(
                              _game.ruleset,
                              tooltip: false,
                              suffix: _minimumTag(),
                              style: const TextStyle(
                                color: AppColors.goldBright,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // The current table’s native rules summary and external reference.
                      AnimatedBuilder(
                        animation: _game,
                        builder: (context, _) => KeyedSubtree(
                          // The tour's rulebook step points here.
                          key: _tourTargets.rules,
                          child: IconButton(
                            key: const Key('rulesPdf'),
                            tooltip: context.l10n.rulesRead,
                            iconSize: 18,
                            visualDensity: VisualDensity.compact,
                            color: Colors.white54,
                            icon: const Icon(Icons.menu_book),
                            onPressed: () => showRulesReader(
                                context, _game.ruleset,
                                minimumFaan: _game.minimumFaan,
                                minimumPoints: _game.minimumPoints),
                          ),
                        ),
                      ),
                      // The terms a new player meets, in this game's rules.
                      AnimatedBuilder(
                        animation: _game,
                        builder: (context, _) => IconButton(
                          key: const Key('glossaryButton'),
                          tooltip: context.l10n.glossaryTitle,
                          iconSize: 18,
                          visualDensity: VisualDensity.compact,
                          color: Colors.white54,
                          icon: const Icon(Icons.help_outline),
                          onPressed: () => showGlossary(context, _game.ruleset),
                        ),
                      ),
                      // East-only vs. full game length (the full game is the default).
                      AnimatedBuilder(
                        animation: _game,
                        builder: (context, _) {
                          // The hand counts each length advertises are a floor, not
                          // a promise: the hand is replayed whenever the dealership
                          // holds (under Hong Kong and Taiwanese rules, on any draw).
                          final l10n = context.l10n;
                          final caveat = _game.ruleset.isChineseStyle
                              ? l10n.hanchanCaveatChinese
                              : l10n.hanchanCaveatRiichi;
                          return Tooltip(
                            message: _game.ruleset.isSanma
                                ? (_game.hanchan
                                    ? l10n.hanchanOnTooltipSanma(caveat)
                                    : l10n.eastOnlyTooltipSanma(caveat))
                                : _game.hanchan
                                ? l10n.hanchanOnTooltip(caveat)
                                : (_game.ruleset.isChineseStyle
                                    ? l10n.eastOnlyTooltipChinese(caveat)
                                    : l10n.eastOnlyTooltipRiichi(caveat)),
                            child: TextButton(
                              key: const Key('hanchan'),
                              onPressed: _confirmToggleLength,
                              style: TextButton.styleFrom(
                                visualDensity: VisualDensity.compact,
                                foregroundColor: AppColors.goldText,
                              ),
                              child: Text(
                                _game.hanchan
                                    ? (_game.ruleset.isSichuan
                                        ? context.l10n.sichuanFullGame
                                        : _game.ruleset.isMcr
                                            ? context.l10n.mcrFullGame
                                            : context.l10n.hanchan)
                                    : (_game.ruleset.isSichuan
                                        ? context.l10n.sichuanPractice
                                        : context.l10n.eastOnly),
                                style: const TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.w600),
                              ),
                            ),
                          );
                        },
                      ),
                      // Bot speed: normal (1x) or fast (2x), in the same
                      // caption-over-value tile as the guide dials.
                      AnimatedBuilder(
                        animation: _game,
                        builder: (context, _) => _barDial(
                          caption: context.l10n.botSpeedCaption,
                          buttonKey: const Key('fastMode'),
                          label: _game.fastMode ? '2x' : '1x',
                          colour: _game.fastMode
                              ? AppColors.goldBright
                              : Colors.white60,
                          tooltip: _game.fastMode
                              ? context.l10n.botSpeedFastTooltip
                              : context.l10n.botSpeedNormalTooltip,
                          onTap: () => _game.setFastMode(!_game.fastMode),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        // A phone's bar has room for no controls, but it still names the
        // rules in play (and the table's minimum), top right.
        actions: phone
            ? [
                AnimatedBuilder(
                  animation: _game,
                  builder: (context, _) => RulesetBadge(
                    ruleset: _game.ruleset,
                    minimumFaan: _game.minimumFaan,
                    minimumPoints: _game.minimumPoints,
                  ),
                ),
                const SizedBox(width: 16),
              ]
            : [
                // Auto-Play and the dials it plays in one panel: Auto-Play plays
                // from the guide's own scores, weighed on the dials the game sets
                // as it goes (points early, placement in the final hands; see
                // autoDials). The panel's border lights up gold while it is on,
                // the cue that the guide is now playing your seat, not just
                // advising. The dials themselves are not shown here.
                AnimatedBuilder(
                  animation: _game,
                  builder: (context, _) {
                    final on = _game.autoplay;
                    final dials = <Widget>[
                      // Who Auto-Play follows, where the Goal used to be. Riichi
                      // with Mortal only; tapping flips between the two. Under
                      // TileSense its tooltip names the dials the guide is playing.
                      if (_game.mortalAvailable)
                        _barDial(
                          caption: context.l10n.algorithmCaption,
                          buttonKey: const Key('autoplayBrain'),
                          label: _game.autoplayBrain == AutoplayBrain.mortal
                              ? context.l10n.mortalBot
                              : 'TileSense',
                          colour: brainColor(_game.autoplayBrain),
                          tooltip: _game.autoplayBrain == AutoplayBrain.mortal
                              ? null
                              : context.l10n.algorithmTooltip(
                                  context.l10n.playStyleName(_game.playStyle),
                                  context.l10n.handFocusName(_game.handFocus),
                                  context.l10n.strategyName(_game.strategy)),
                          onTap: () => _game.setAutoplayBrain(
                              _game.autoplayBrain == AutoplayBrain.mortal
                                  ? AutoplayBrain.tilesense
                                  : AutoplayBrain.mortal),
                        ),
                    ];
                    return AnimatedContainer(
                      key: const Key('autoplayGroup'),
                      duration: const Duration(milliseconds: 200),
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: const Color(0x14ffffff),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: on ? AppColors.gold : const Color(0x33ffffff),
                          width: on ? 1.5 : 1,
                        ),
                        boxShadow: on
                            ? const [
                                BoxShadow(
                                    color: Color(0x44caa24e), blurRadius: 8)
                              ]
                            : null,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _barTile(
                            caption: context.l10n.autoPlayCaption,
                            tapKey: const Key('autoplay'),
                            width: 92,
                            tooltip: on
                                ? context.l10n.autoPlayOnTooltip
                                : context.l10n.autoPlayOffTooltip,
                            onTap: () => _game.setAutoplay(!on),
                            value: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _AutoPlayBadge(on: on, size: 22),
                                const SizedBox(width: 5),
                                Text(on ? context.l10n.on : context.l10n.off,
                                    style: TextStyle(
                                        color: on
                                            ? AppColors.gold
                                            : Colors.white54,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                          for (final dial in dials) ...[_barDivider(), dial],
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(width: 20),
                // The game's own controls, together at the edge: sound, pause and
                // a new game. Plus-in-a-circle for the new game rather than a
                // circular arrow, which reads as "go back" — and would be mistaken
                // for the take-back button over your hand.
                AnimatedBuilder(
                  animation: _game,
                  builder: (context, _) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // The language picker on this screen (on a phone it is in
                      // the Menu sheet instead).
                      const LanguageButton(compact: true),
                      const OpponentTileToggle(),
                      const SizedBox(width: 4),
                      _barTile(
                        caption: context.l10n.soundCaption,
                        tapKey: const Key('soundToggle'),
                        width: 56,
                        tooltip: _game.soundOn
                            ? context.l10n.soundOnTooltip
                            : context.l10n.soundOffTooltip,
                        onTap: () => _game.setSoundOn(!_game.soundOn),
                        value: Icon(
                          _game.soundOn ? Icons.volume_up : Icons.volume_off,
                          size: 22,
                          color: _game.soundOn
                              ? AppColors.goldText
                              : Colors.white38,
                        ),
                      ),
                      const SizedBox(width: 8),
                      _barTile(
                        caption: _game.paused
                            ? context.l10n.resumeCaption
                            : context.l10n.pauseCaption,
                        width: 56,
                        tooltip: _game.paused
                            ? context.l10n.resume
                            : context.l10n.pause,
                        onTap: _game.togglePause,
                        value: Icon(
                            _game.paused ? Icons.play_arrow : Icons.pause,
                            size: 22,
                            color: AppColors.goldText),
                      ),
                      const SizedBox(width: 8),
                      _barTile(
                        caption: context.l10n.newCaption,
                        tapKey: const Key('newGame'),
                        width: 56,
                        tooltip: context.l10n.newGame,
                        onTap: _confirmNewGame,
                        value: const Icon(Icons.add_circle_outline,
                            size: 22, color: AppColors.goldText),
                      ),
                    ],
                  ),
                ),
                // Keep the actions off the very edge.
                const SizedBox(width: 10),
              ],
      ),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _game,
          builder: (context, _) {
            return Stack(
              children: [
                Column(
                  children: [
                    Expanded(
                        child: TableView(
                            game: _game,
                            autoplaying: _game.autoplay,
                            acrossInBar: true)),
                    HandView(
                      game: _game,
                      showGuide: _showGuide,
                      onToggleGuide: _toggleGuide,
                      tourTargets: _tourTargets,
                      onMenu: phone
                          ? () => showPhoneMenu(context, _game,
                              onMainMenu: _backToMenu,
                              onNewGame: _confirmNewGame,
                              onToggleLength: _confirmToggleLength,
                              onTableTour: _startTour)
                          : null,
                    ),
                  ],
                ),
                // The guide runs from the table's top-left corner down to just
                // above the hand's tile row — so it grows with the window
                // instead of stopping at a fixed cut-off, while never covering
                // a tile you might want to discard.
                if (_showGuide)
                  Positioned.fill(
                    child: LayoutBuilder(
                      builder: (context, c) => Stack(
                        children: [
                          Positioned(
                            left: 8,
                            top: TableView.guidePanelTop,
                            child: EfficiencyOverlay(
                              game: _game,
                              report: _game.report,
                              maxHeight: c.maxHeight -
                                  TableView.guidePanelTop -
                                  HandView.tileRowBandHeight -
                                  8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                // The tour holds the game still without the pause cover, so
                // the table it points at stays in view.
                if (_game.paused && !_touring)
                  Positioned.fill(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _game.togglePause,
                      child: ColoredBox(
                        color: const Color(0xcc000000),
                        child: Center(
                          child: Text(
                            context.l10n.pausedOverlay,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                if (_game.phase != GamePhase.playing) ScoringView(game: _game),
                const Positioned(
                    top: 6,
                    left: 0,
                    right: 0,
                    child: Center(child: SmallWindowHint())),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// First thing shown on app load: the TileSensor mascot, the app name, a short
/// explanation of what TileSense does, and a Start button into the table.
class _WelcomeScreen extends StatelessWidget {
  const _WelcomeScreen({
    required this.ruleset,
    required this.onRuleset,
    required this.onStart,
    required this.onLearn,
    required this.onPractice,
    required this.onDailyQuiz,
    required this.onTableTour,
    required this.minimumFaan,
    required this.onMinimumFaan,
    required this.onBuild,
    required this.onPlayOnline,
    this.rejoinCode,
    required this.onRejoin,
  });

  /// The rules Start and the builder will use, and how to change them.
  final Ruleset ruleset;
  final ValueChanged<Ruleset> onRuleset;

  final VoidCallback onStart;

  /// Opens the Learn to play lesson.
  final VoidCallback onLearn;

  /// Opens the guided practice hands.
  final VoidCallback onPractice;

  /// Opens today's daily quiz puzzle.
  final VoidCallback onDailyQuiz;

  /// Starts a game with the table tour over its first hand.
  final VoidCallback onTableTour;

  /// Hong Kong's minimum faan for the next game, and how to change it.
  final int minimumFaan;
  final ValueChanged<int> onMinimumFaan;

  /// Opens the Custom Hand & Context Builder — a posed table, scored by the
  /// same guide, with no game running behind it.
  final VoidCallback onBuild;

  /// Opens the online lobby — create a private room or join one by code.
  final VoidCallback onPlayOnline;

  /// The room of an online game this device left while it was still going,
  /// or null. Shows a Rejoin button that takes you back to your seat.
  final String? rejoinCode;
  final ValueChanged<String> onRejoin;

  /// One ruleset in the Rules popup: pick it (which closes the popup), or open
  /// its native summary or external reference beneath.
  Widget _rulesetOption(
      BuildContext context, Ruleset value, String subtitle, double side) {
    final selected = ruleset == value;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Semantics(
            selected: selected,
            child: OutlinedButton(
              key: Key('ruleset_${value.name}'),
              onPressed: () {
                Navigator.of(context).pop();
                onRuleset(value);
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: selected ? const Color(0x33caa24e) : null,
                foregroundColor: selected ? AppColors.goldBright : Colors.white,
                side: BorderSide(
                    color: selected ? AppColors.gold : Colors.white24,
                    width: selected ? 2 : 1),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  RulesetFlagLabel(value,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  SizedBox(
                      width: 112,
                      child: Text(subtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 11,
                              height: 1.15,
                              color: Colors.white70))),
                ]),
              ),
            ),
          ),
        ),
        SizedBox(
          height: math.min(40.0, side * 0.28),
          child: Row(children: [
            Expanded(
                child: e2eId(
                    'rulesRead_${value.name}',
                    IconButton(
                      key: Key('rulesRead_${value.name}'),
                      tooltip: '${l10n.rulesRead} · ${l10n.rulesetName(value)}',
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.menu_book, size: 17),
                      color: AppColors.link,
                      onPressed: () => showRulesReader(context, value),
                    ))),
            Expanded(
                child: IconButton(
              key: Key('rulesPdf_${value.name}'),
              tooltip: l10n.rulesLinkLabel(value),
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.open_in_new, size: 15),
              color: AppColors.link,
              onPressed: () => openRules(value),
            )),
          ]),
        ),
      ],
    );
  }

  void _showLearn(BuildContext context) => _showTitlePopup(
        context,
        key: const Key('learnPopup'),
        title: context.l10n.learnTile,
        children: [
          // First, beside the glossary: where a learner looks for the rules.
          _PopupAction(
            id: 'rulebookLink',
            icon: Icons.menu_book,
            label: context.l10n.rulesRead,
            onPressed: () => showRulesReader(context, ruleset),
          ),
          _DailyQuizAction(ruleset: ruleset, onPressed: onDailyQuiz),
          _PopupAction(
            id: 'learnToPlay',
            icon: Icons.school_outlined,
            label: context.l10n.learnNewLink,
            onPressed: onLearn,
          ),
          _PopupAction(
            id: 'practiceLink',
            icon: Icons.fitness_center,
            label: context.l10n.practiceLink,
            onPressed: onPractice,
          ),
          _PopupAction(
            id: 'tableTourLink',
            icon: Icons.tour_outlined,
            label: context.l10n.tableTourLink,
            onPressed: onTableTour,
          ),
          _PopupAction(
            id: 'glossaryLink',
            icon: Icons.help_outline,
            label: context.l10n.glossaryTitle,
            onPressed: () => showGlossary(context, ruleset),
          ),
        ],
      );

  void _showRules(BuildContext context) => _showTitlePopup(
        context,
        key: const Key('rulesPopup'),
        title: context.l10n.rules,
        maxWidth: 760,
        fittedBody: (context) => LayoutBuilder(builder: (context, box) {
          final l10n = context.l10n;
          final options = [
            (Ruleset.riichi, l10n.rulesetSubtitleRiichi),
            (Ruleset.sanma, l10n.rulesetSubtitleSanma),
            (Ruleset.hongKong, l10n.rulesetSubtitleHongKong),
            (Ruleset.taiwanese, l10n.rulesetSubtitleTaiwanese),
            (Ruleset.mcr, l10n.rulesetSubtitleMcr),
            (Ruleset.sichuan, l10n.rulesetSubtitleSichuan),
            (Ruleset.fuzhou, l10n.rulesetSubtitleFuzhou),
          ];
          // Choose the largest square that fits every choice in both dimensions.
          const gap = 6.0;
          var columns = 1;
          var side = 0.0;
          for (var n = 1; n <= options.length; n++) {
            final rows = (options.length / n).ceil();
            final fit = math.min((box.maxWidth - (n - 1) * gap) / n,
                (box.maxHeight - (rows - 1) * gap) / rows);
            if (fit > side) {
              columns = n;
              side = fit;
            }
          }
          side = math.min(side, 158);
          return Column(mainAxisSize: MainAxisSize.min, children: [
            for (var i = 0; i < options.length; i += columns) ...[
              if (i > 0) const SizedBox(height: gap),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                for (var j = i;
                    j < math.min(i + columns, options.length);
                    j++) ...[
                  if (j > i) const SizedBox(width: gap),
                  SizedBox.square(
                      dimension: side,
                      child: _rulesetOption(
                          context, options[j].$1, options[j].$2, side)),
                ],
              ]),
            ],
          ]);
        }),
      );

  @override
  Widget build(BuildContext context) {
    // Material ancestor: without one, Text on web can render with a stray
    // underline decoration (every other screen gets this for free via
    // Scaffold's own Material).
    final page = Material(
      color: kLetterboxColor,
      // Scrollable rather than fixed: this screen can be taller than the
      // design canvas leaves room for at some window sizes. At least as tall
      // as the screen, so on a taller canvas it sits in the middle rather
      // than at the top.
      child: LayoutBuilder(
        builder: (context, c) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: c.maxHeight),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // The mascot beside the name, a lockup rather than a
                    // greeting: scaled down together where the screen is
                    // narrow.
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        key: const Key('welcomeLockup'),
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TileSensorTooltip(
                            child: Image.asset(
                              kTileSensorAsset,
                              height: 104,
                              filterQuality: FilterQuality.high,
                              errorBuilder: (_, __, ___) =>
                                  const SizedBox.shrink(),
                            ),
                          ),
                          const SizedBox(width: 18),
                          const Text(
                            'TileSense',
                            style: TextStyle(
                              color: AppColors.goldText,
                              fontSize: 72,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Two balanced lines, broken by hand rather than by the
                    // wrapper. Left to itself at a snug width a line can land
                    // within a pixel of the limit, so any browser whose default
                    // face runs a hair wider than Roboto spills it onto a third.
                    // The box is well wider than the longest line needs ("Sharpen
                    // your Taiwanese Mahjong decisions", ~450px in Roboto), which
                    // keeps these two lines two lines. Re-balance the breaks if
                    // the text changes.
                    SizedBox(
                      width: 840,
                      child: _Tagline(
                          ruleset: ruleset,
                          onPressed: () => _showRules(context)),
                    ),
                    const SizedBox(height: 10),
                    _NudgeCard(
                      ruleset: ruleset,
                      minimumFaan: minimumFaan,
                      onRuleset: onRuleset,
                      onMinimumFaan: onMinimumFaan,
                    ),
                    const SizedBox(height: 18),
                    // Four equal buttons, two by two: three that start
                    // something, then Learn, which opens a popup.
                    SizedBox(
                      width: _TitleButton.gridWidth,
                      child: Wrap(
                        key: const Key('titleButtons'),
                        alignment: WrapAlignment.center,
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _TitleButton(
                            key: const Key('singlePlayer'),
                            primary: true,
                            onPressed: onStart,
                            // The mascot that toggles the guide at the table,
                            // as the button's icon: the guide comes with
                            // offline play.
                            icon: Image.asset(
                              kTileSensorAsset,
                              key: const Key('startGuideMascot'),
                              height: 36,
                              filterQuality: FilterQuality.high,
                              errorBuilder: (_, __, ___) =>
                                  const SizedBox.shrink(),
                            ),
                            title: context.l10n.singlePlayer,
                            subtitle: context.l10n.singlePlayerSubtitle,
                          ),
                          _TitleButton(
                            key: const Key('playOnline'),
                            onPressed: onPlayOnline,
                            // A globe: play with anyone, anywhere.
                            icon: const Text('🌐',
                                key: Key('playOnlineEmoji'),
                                style: TextStyle(fontSize: 28)),
                            title: context.l10n.playOnline,
                          ),
                          _TitleButton(
                            key: const Key('openBuilder'),
                            id: 'builderTile',
                            onPressed: onBuild,
                            // A red dragon tile: you set the tiles out yourself.
                            icon: const Text('🀄',
                                key: Key('openBuilderEmoji'),
                                style: TextStyle(fontSize: 28)),
                            title: context.l10n.builder,
                            subtitle: context.l10n.builderSubtitle,
                          ),
                          // Learn carries the daily quiz: gold while today's
                          // puzzle is waiting.
                          ListenableBuilder(
                            listenable: ProgressStore.instance,
                            builder: (context, _) {
                              final done = ProgressStore.instance.value
                                  .quizAnsweredOn(DateTime.now());
                              return _TitleButton(
                                key: const Key('learnTile'),
                                id: 'learnTile',
                                accent: hasDailyQuiz(ruleset) && !done,
                                onPressed: () => _showLearn(context),
                                icon: const Icon(Icons.school_outlined, size: 28),
                                title: context.l10n.learnTile,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    // Under the buttons, as wide as their grid: full screen and
                    // update spaced for a thumb, the links out at the far
                    // right.
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: SizedBox(
                        width: _TitleButton.gridWidth,
                        child: Row(
                          key: const Key('titleIcons'),
                          children: [
                            const _FullscreenButton(compact: true),
                            const SizedBox(width: 40),
                            const _UpdateButton(compact: true),
                            const SizedBox(width: 40),
                            // Named rather than an icon alone: the rulebook
                            // for the variant picked above, one tap away.
                            e2eId(
                              'titleRulebook',
                              TextButton.icon(
                                key: const Key('titleRulebook'),
                                onPressed: () =>
                                    showRulesReader(context, ruleset),
                                icon: const Icon(Icons.menu_book, size: 28),
                                label: Text(context.l10n.rulesRead),
                                style: AppButtons.link(fontSize: 18),
                              ),
                            ),
                            const Spacer(),
                            const _Credits(),
                          ],
                        ),
                      ),
                    ),
                    if (rejoinCode case final code?) ...[
                      const SizedBox(height: 14),
                      // Back into an online game left by accident; the bot
                      // that played your seat meanwhile hands it back.
                      FilledButton.icon(
                        key: const Key('rejoinOnline'),
                        onPressed: () => onRejoin(code),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xff1e6b5c),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 52),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                        icon: const Text('🔁', style: TextStyle(fontSize: 22)),
                        label: Text(context.l10n.rejoinOnline(code),
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ],
                    if (kIsWeb)
                      Link(
                        uri: Uri.parse(
                            'https://apps.apple.com/us/app/tilesense/id6838486878'),
                        target: LinkTarget.blank,
                        builder: (context, followLink) => TextButton(
                          onPressed: followLink,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(context.l10n.alsoOnAppStore,
                                  style: const TextStyle(fontSize: 18, color: Colors.white70)),
                              Padding(
                                padding: EdgeInsets.all(16 * phoneTileBoost(context)),
                                child: Image.asset('assets/app_store_badge.png',
                                    height: 64 * phoneTileBoost(context),
                                    excludeFromSemantics: true),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        page,
        // This screen's language picker.
        const Positioned(
          right: 16,
          top: 12,
          child: Material(
            type: MaterialType.transparency,
            child: LanguageButton(),
          ),
        ),
      ],
    );
  }
}

/// The welcome tagline, its rules' name a button that opens the rules popup:
/// where the player switches rules, reads them, or opens the PDF.
class _Tagline extends StatelessWidget {
  const _Tagline({required this.ruleset, required this.onPressed});

  final Ruleset ruleset;
  final VoidCallback onPressed;

  static const _style =
      TextStyle(color: Colors.white70, fontSize: 22.5, height: 1.4);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // The translation decides where the name sits, so split it there.
    const mark = '\u0000';
    final parts = l10n.welcomeTagline(mark).split(mark);
    final name = l10n.rulesetName(ruleset);
    return Text.rich(
      TextSpan(children: [
        TextSpan(text: parts.first),
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Tooltip(
            message: l10n.rulesTileTooltip,
            child: e2eId(
              'rulesTile',
              Material(
                type: MaterialType.transparency,
                child: InkWell(
                  key: const Key('rulesTile'),
                  onTap: onPressed,
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.fromLTRB(12, 2, 4, 2),
                    decoration: BoxDecoration(
                      color: const Color(0x22caa24e),
                      border: Border.all(color: AppColors.gold, width: 1.5),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RulesetFlag(ruleset, size: 22, tooltip: false),
                        const SizedBox(width: 8),
                        Text(name,
                            style: _style.copyWith(
                                color: AppColors.goldText,
                                fontWeight: FontWeight.bold)),
                        const Icon(Icons.arrow_drop_down,
                            key: Key('rulesTileSwitch'),
                            size: 30,
                            color: AppColors.goldText),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        for (final rest in parts.skip(1)) TextSpan(text: rest),
      ]),
      textAlign: TextAlign.center,
      style: _style,
    );
  }
}

const _supportPage =
    'https://app.ericrxu.com/static/tilesense-mobile/support.html';

/// Where this build can be rated: the Play listing on Android, the App Store's
/// review form on iOS, and nowhere elsewhere.
@visibleForTesting
Uri? storeReviewUri(TargetPlatform platform) => switch (platform) {
      TargetPlatform.android => Uri.parse(
          'https://play.google.com/store/apps/details?id=com.ericrxu.tilesense'),
      TargetPlatform.iOS => Uri.parse(
          'https://apps.apple.com/app/id6838486878?action=write-review'),
      _ => null,
    };

/// Opens an email to support in the player's mail app, or the support page,
/// which gives the same address, when there is no mail app to open.
Future<void> _sendFeedback() async {
  final mail = Uri(
    scheme: 'mailto',
    path: 'support@ericrxu.com',
    query: 'subject=${Uri.encodeComponent('TileSense feedback')}',
  );
  var opened = false;
  try {
    opened = await launchUrl(mail, mode: LaunchMode.externalApplication);
  } on Exception {
    opened = false;
  }
  if (!opened) {
    await launchUrl(Uri.parse(_supportPage),
        mode: LaunchMode.externalApplication);
  }
}

/// The source on GitHub and the "Built with Flutter" logo, at the right end of
/// the icons under the buttons: links out of the app rather than controls of
/// it, so they stay away from the table, where a phone's Menu button now sits.
/// In the store builds they follow ways to rate the app and to send feedback.
class _Credits extends StatelessWidget {
  const _Credits();

  @override
  Widget build(BuildContext context) => Material(
        type: MaterialType.transparency,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!kIsWeb)
              if (storeReviewUri(defaultTargetPlatform) case final review?)
                IconButton(
                  key: const Key('rateLink'),
                  tooltip: context.l10n.rateApp,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.star_outline, size: 22),
                  color: Colors.white54,
                  onPressed: () =>
                      launchUrl(review, mode: LaunchMode.externalApplication),
                ),
            if (!kIsWeb)
              IconButton(
                key: const Key('feedbackLink'),
                tooltip: context.l10n.sendFeedback,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.feedback_outlined, size: 22),
                color: Colors.white54,
                onPressed: _sendFeedback,
              ),
            if (!kIsWeb)
              IconButton(
                key: const Key('privacyLink'),
                tooltip: context.l10n.mobilePrivacyPolicy,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.privacy_tip_outlined, size: 22),
                color: Colors.white54,
                onPressed: () => launchUrl(
                  Uri.parse(
                      'https://app.ericrxu.com/static/tilesense-mobile/privacy.html'),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            IconButton(
              key: const Key('githubLink'),
              tooltip: context.l10n.viewOnGitHub,
              iconSize: 22,
              visualDensity: VisualDensity.compact,
              icon: const FaIcon(FontAwesomeIcons.github, size: 22),
              color: Colors.white38,
              onPressed: () => launchUrl(
                Uri.parse('https://github.com/eric-r-xu/TileSense'),
                mode: LaunchMode.externalApplication,
              ),
            ),
            Tooltip(
              message: context.l10n.builtWithFlutter,
              child: InkWell(
                key: const Key('flutterLink'),
                borderRadius: BorderRadius.circular(6),
                onTap: () => launchUrl(
                  Uri.parse('https://flutter.dev'),
                  mode: LaunchMode.externalApplication,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: FlutterLogo(size: 20),
                ),
              ),
            ),
          ],
        ),
      );
}

/// One of the icons under the buttons (full screen, update): its name is in
/// the tooltip. Big enough, with room around it, to tap on a phone, where the
/// canvas is scaled down.
class _TitleIconButton extends StatelessWidget {
  const _TitleIconButton({
    required this.id,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String id;
  final String tooltip;
  final Widget icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => e2eId(
        id,
        IconButton(
          key: Key(id),
          tooltip: tooltip,
          iconSize: 44,
          padding: const EdgeInsets.all(16),
          color: Colors.white54,
          icon: icon,
          onPressed: onPressed,
        ),
      );
}

/// A title-screen button: every one is the same size, whether it starts a game
/// or opens a popup. [primary] fills it in gold.
class _TitleButton extends StatelessWidget {
  const _TitleButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.title,
    this.subtitle,
    this.primary = false,
    this.accent = false,
    this.id,
  });

  static const double width = 330;
  static const double height = 108;

  /// Two buttons and the gap between them: the title screen's 2x2 grid.
  static const double gridWidth = 2 * width + 12;

  final VoidCallback onPressed;
  final Widget icon;
  final String title;
  final String? subtitle;
  final bool primary;

  /// Outlined in gold to say something here is waiting (today's quiz).
  final bool accent;

  /// The Playwright handle, when the e2e suite drives this button.
  final String? id;

  @override
  Widget build(BuildContext context) {
    final sub = primary ? Colors.black54 : Colors.white60;
    final label = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: sub)),
              ],
            ],
          ),
        ),
      ],
    );
    const padding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    final button = SizedBox(
      width: width,
      height: height,
      child: primary
          ? ElevatedButton(
              onPressed: onPressed,
              style: AppButtons.primary(padding: padding),
              child: label,
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: accent
                  ? AppButtons.secondary(padding: padding).copyWith(
                      side: const WidgetStatePropertyAll(
                          BorderSide(color: AppColors.gold, width: 3)))
                  : AppButtons.secondary(padding: padding),
              child: label,
            ),
    );
    return id == null ? button : e2eId(id!, button);
  }
}

/// A title-screen popup in the glossary's frame: [title] and a close button
/// over a scrolling list of [children].
Future<void> _showTitlePopup(
  BuildContext context, {
  required Key key,
  required String title,
  List<Widget> children = const [],
  WidgetBuilder? fittedBody,
  double maxWidth = 560,
}) =>
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        key: key,
        backgroundColor: const Color(0xff0c3030),
        insetPadding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth, maxHeight: 640),
          child: Material(
            type: MaterialType.transparency,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(title,
                            style: const TextStyle(
                                color: AppColors.goldText,
                                fontSize: 24,
                                fontWeight: FontWeight.bold)),
                      ),
                      IconButton(
                        key: const Key('titlePopupClose'),
                        tooltip: dialogContext.l10n.done,
                        icon: const Icon(Icons.close),
                        color: Colors.white70,
                        onPressed: () =>
                            Navigator.of(dialogContext, rootNavigator: true)
                                .pop(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Flexible(
                    child: fittedBody?.call(dialogContext) ??
                        SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: children,
                          ),
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

/// The Learn popup's first row: today's quiz, whether its puzzle is waiting or
/// done, and the rules the puzzle is posed in. Under rules with no
/// quiz (sanma) it says so instead, and opens nothing.
class _DailyQuizAction extends StatelessWidget {
  const _DailyQuizAction({required this.ruleset, required this.onPressed});

  Widget _unavailable(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Container(
          key: const Key('dailyQuizUnavailable'),
          constraints: const BoxConstraints(minHeight: 76),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white24),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const Icon(Icons.quiz_outlined, size: 28, color: Colors.white38),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.l10n.quizTitle,
                        style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 17,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 2),
                    Text(context.l10n.quizNoneSanma,
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 14)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );

  /// The rules selected on the welcome screen; the puzzle is posed in these
  /// where the quiz has them, and in [kQuizFallback]'s where it does not.
  final Ruleset ruleset;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => !hasDailyQuiz(ruleset)
      ? _unavailable(context)
      : ListenableBuilder(
        listenable: ProgressStore.instance,
        builder: (context, _) {
          final l10n = context.l10n;
          final today = DateTime.now();
          final progress = ProgressStore.instance.value;
          final done = progress.quizAnsweredOn(today);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: e2eId(
              'dailyQuizCard',
              OutlinedButton(
                key: const Key('dailyQuizCard'),
                onPressed: () {
                  Navigator.of(context, rootNavigator: true).pop();
                  onPressed();
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.link,
                  side: BorderSide(
                      color: done ? Colors.white24 : AppColors.gold,
                      width: done ? 1 : 2),
                  minimumSize: const Size(0, 76),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  alignment: Alignment.centerLeft,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.quiz_outlined, size: 28),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.quizTitle,
                              style: const TextStyle(
                                  color: AppColors.goldText,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 2),
                          Text(
                            done ? l10n.quizCardDone : l10n.quizCardToday,
                            key: const Key('dailyQuizStatus'),
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 14),
                          ),
                          const SizedBox(height: 2),
                          QuizRulesBadge(quizRulesetFor(ruleset), fontSize: 12),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
}

/// One row in a title-screen popup. Closes the popup first, then runs
/// [onPressed].
class _PopupAction extends StatelessWidget {
  const _PopupAction({
    required this.id,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final String id;
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: e2eId(
          id,
          OutlinedButton.icon(
            key: Key(id),
            onPressed: () {
              Navigator.of(context, rootNavigator: true).pop();
              onPressed();
            },
            icon: Icon(icon, size: 24),
            label: Align(
              alignment: Alignment.centerLeft,
              child: Text(label, style: const TextStyle(fontSize: 17)),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.link,
              side: const BorderSide(color: Colors.white24),
              minimumSize: const Size(0, 56),
              alignment: Alignment.centerLeft,
            ),
          ),
        ),
      );
}

/// Opens [ruleset]'s rules PDF in a new tab or the system browser.
void openRules(Ruleset ruleset) => launchUrl(
      Uri.parse(ruleset.rulesUrl),
      mode: LaunchMode.externalApplication,
    );

/// Zoom by [factor], or reset when it is null.
class _ZoomIntent extends Intent {
  const _ZoomIntent(this.factor);
  final double? factor;
}
