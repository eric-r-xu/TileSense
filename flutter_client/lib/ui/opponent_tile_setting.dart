import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../telemetry/src/platform_web.dart'
    if (dart.library.io) '../telemetry/src/platform_stub.dart' as platform;

abstract final class OpponentTileSetting {
  static const _key = 'ts_face_opponent_tiles';
  static const _channel = MethodChannel('tilesense/table_view');
  static final enabled = ValueNotifier(false);

  static Future<void> load() async {
    if (kIsWeb) {
      enabled.value = platform.localStorageGet(_key) == '1';
    } else {
      try {
        enabled.value =
            await _channel.invokeMethod<bool>('getOrientation') ?? false;
      } on MissingPluginException {
        // Platforms without a mobile host use the session preference.
      }
    }
  }

  static Future<void> set(bool value) async {
    enabled.value = value;
    if (kIsWeb) {
      platform.localStorageSet(_key, value ? '1' : '0');
    } else {
      try {
        await _channel.invokeMethod<void>('setOrientation', value);
      } on MissingPluginException {
        // The in-memory selection is already active.
      }
    }
  }
}

class OpponentTileToggle extends StatelessWidget {
  const OpponentTileToggle({super.key, this.showLabel = false});
  final bool showLabel;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
        valueListenable: OpponentTileSetting.enabled,
        builder: (context, value, _) {
          final label = context.l10n.faceOpponentTiles;
          if (showLabel) {
            return SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(label),
              value: value,
              onChanged: OpponentTileSetting.set,
            );
          }
          return IconButton(
            tooltip: label,
            isSelected: value,
            icon: const Icon(Icons.screen_rotation_outlined),
            selectedIcon:
                const Icon(Icons.screen_rotation, color: Colors.amber),
            onPressed: () => OpponentTileSetting.set(!value),
          );
        },
      );
}
