import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The game is landscape only. Android locks phones in code and leaves large
/// screens unrestricted, as Google Play asks; the rotate prompt in main.dart
/// covers those, plus web and windows the OS lets turn anyway.
void main() {
  test('Android locks phones to landscape in code, not in the manifest', () {
    final manifest =
        File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    expect(manifest, isNot(contains('android:screenOrientation')));
    expect(manifest, contains('android:resizeableActivity="true"'));
    final activity = File(
            'android/app/src/main/kotlin/com/ericrxu/tilesense/MainActivity.kt')
        .readAsStringSync();
    expect(activity, contains('smallestScreenWidthDp < 600'));
    expect(activity, contains('SCREEN_ORIENTATION_SENSOR_LANDSCAPE'));
    expect(activity, contains('setDecorFitsSystemWindows(window, false)'));
  });

  test('iOS lists only landscape orientations, on iPhone and iPad', () {
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    for (final key in [
      'UISupportedInterfaceOrientations',
      'UISupportedInterfaceOrientations~ipad',
    ]) {
      final list = RegExp('<key>$key</key>\\s*<array>(.*?)</array>',
              dotAll: true)
          .firstMatch(plist)
          ?.group(1);
      expect(list, isNotNull, reason: key);
      expect(list, contains('UIInterfaceOrientationLandscapeLeft'));
      expect(list, contains('UIInterfaceOrientationLandscapeRight'));
      expect(list, isNot(contains('Portrait')), reason: key);
    }
  });
}
