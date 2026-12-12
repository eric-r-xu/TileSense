import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tilesense/main.dart';
import 'package:url_launcher/link.dart';

void main() {
  testWidgets('the web welcome screen links its badge to the TileSense listing',
      (tester) async {
    await tester.pumpWidget(const TileSenseApp());
    await tester.pump();
    final link = find.widgetWithText(Link, 'Also available on the App Store');
    if (kIsWeb) {
      expect(tester.widget<Link>(link).uri.toString(),
          'https://apps.apple.com/us/app/tilesense/id6838486878');
      expect(find.descendant(of: link, matching: find.byType(Image)),
          findsOneWidget);
    } else {
      expect(link, findsNothing);
    }
  });
}
