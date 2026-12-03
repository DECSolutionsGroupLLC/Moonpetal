import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:moonpetal/app.dart';
import 'package:moonpetal/src/about_view.dart';

import 'helpers/fakes.dart';

Finder _logoImage(Key key) =>
    find.descendant(of: find.byKey(key), matching: find.byType(Image));

Image _assetImage(WidgetTester tester, Key key) =>
    tester.widget<Image>(_logoImage(key));

void main() {
  testWidgets('the first-run home screen shows the Moonpetal logo', (
    tester,
  ) async {
    await tester.pumpWidget(
      MoonpetalApp(
        clock: FixedClock(DateTime(2026, 11, 18, 9)),
        store: InMemoryAppStore(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Moonpetal'), findsOneWidget);
    final image = _assetImage(tester, const Key('homeLogo'));
    expect(image.image, isA<AssetImage>());
    expect((image.image as AssetImage).assetName, 'assets/images/Logo.png');
  });

  testWidgets('the About screen shows the logo inside the phone layout', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MoonpetalApp(
        clock: FixedClock(DateTime(2026, 11, 18, 9)),
        store: InMemoryAppStore(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('aboutButton')));
    await tester.pumpAndSettle();

    expect(find.byType(AboutView), findsOneWidget);
    final image = _assetImage(tester, const Key('aboutLogo'));
    expect((image.image as AssetImage).assetName, 'assets/images/Logo.png');
    final rect = tester.getRect(_logoImage(const Key('aboutLogo')));
    expect(rect.left, greaterThanOrEqualTo(0));
    expect(rect.right, lessThanOrEqualTo(390));
    expect(tester.takeException(), isNull);
  });
}
