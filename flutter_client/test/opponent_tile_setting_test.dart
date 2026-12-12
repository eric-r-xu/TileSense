import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tilesense/ui/opponent_tile_setting.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
      'orientation defaults to table view and restores the saved choice',
      () async {
    const channel = MethodChannel('tilesense/table_view');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    bool? stored;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'getOrientation':
          return stored;
        case 'setOrientation':
          stored = call.arguments as bool;
          return null;
        default:
          throw MissingPluginException();
      }
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(channel, null);
      OpponentTileSetting.enabled.value = false;
    });

    await OpponentTileSetting.load();
    expect(OpponentTileSetting.enabled.value, isFalse);
    await OpponentTileSetting.set(true);
    OpponentTileSetting.enabled.value = false;
    await OpponentTileSetting.load();
    expect(OpponentTileSetting.enabled.value, isTrue);
    await OpponentTileSetting.set(false);
    OpponentTileSetting.enabled.value = true;
    await OpponentTileSetting.load();
    expect(OpponentTileSetting.enabled.value, isFalse);
  });
}
