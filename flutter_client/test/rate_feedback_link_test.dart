import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tilesense/main.dart';

void main() {
  test('each store build rates the app on its own store', () {
    expect(storeReviewUri(TargetPlatform.android).toString(),
        'https://play.google.com/store/apps/details?id=com.ericrxu.tilesense');
    expect(storeReviewUri(TargetPlatform.iOS).toString(),
        'https://apps.apple.com/app/id6838486878?action=write-review');
    for (final other in [
      TargetPlatform.macOS,
      TargetPlatform.windows,
      TargetPlatform.linux,
      TargetPlatform.fuchsia,
    ]) {
      expect(storeReviewUri(other), isNull, reason: '$other');
    }
  });

  testWidgets(
      'the welcome screen offers feedback, and a rating where the '
      'build has a store', (tester) async {
    await tester.binding.setSurfaceSize(kDesignSize);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const TileSenseApp());
    await tester.pump();
    final rate = !kIsWeb && storeReviewUri(defaultTargetPlatform) != null;
    final icons = find.byKey(const Key('titleIcons'));
    expect(
        find.descendant(of: icons, matching: find.byKey(const Key('rateLink'))),
        rate ? findsOneWidget : findsNothing);
    expect(
        find.descendant(
            of: icons, matching: find.byKey(const Key('feedbackLink'))),
        kIsWeb ? findsNothing : findsOneWidget);
    expect(
        find.byTooltip('Rate TileSense'), rate ? findsOneWidget : findsNothing);
    expect(find.byTooltip('Send feedback'),
        kIsWeb ? findsNothing : findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  },
      variant: TargetPlatformVariant(const {
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.macOS,
      }));
}
