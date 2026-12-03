import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:moonpetal/app.dart';
import 'package:moonpetal/src/home_view.dart';
import 'package:moonpetal/src/opening_animation.dart';

import 'helpers/fakes.dart';

Widget _app() => MoonpetalApp(
  clock: FixedClock(DateTime(2026, 11, 18, 9)),
  store: InMemoryAppStore(),
);

Finder _openingImage() => find.descendant(
  of: find.byKey(const Key('openingAnimation')),
  matching: find.byType(Image),
);

void main() {
  testWidgets(
    'a cold launch plays the opening animation before the home screen',
    (tester) async {
      await tester.pumpWidget(_app());
      await tester.pump();

      expect(find.byKey(const Key('openingAnimation')), findsOneWidget);
      expect(find.byType(HomeView), findsNothing);
      final image = tester.widget<Image>(_openingImage());
      expect(
        (image.image as AssetImage).assetName,
        'assets/images/LogoAnimation.webp',
      );

      await tester.pumpAndSettle();

      expect(find.byKey(const Key('openingAnimation')), findsNothing);
      expect(find.byType(HomeView), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('tapping the opening animation skips to the home screen', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    await tester.pump();

    await tester.tap(find.byKey(const Key('openingAnimation')));
    await tester.pump();

    expect(find.byKey(const Key('openingAnimation')), findsNothing);
    expect(find.byType(HomeView), findsOneWidget);
  });

  testWidgets('the animation hands off when its duration elapses', (
    tester,
  ) async {
    var finished = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: OpeningAnimation(
          duration: const Duration(milliseconds: 600),
          onFinished: () => finished++,
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));
    expect(finished, 0);

    await tester.pumpAndSettle(
      const Duration(milliseconds: 100),
      EnginePhase.sendSemanticsUpdate,
      const Duration(seconds: 2),
    );
    expect(finished, 1);
  });

  testWidgets('a missing animation never traps the user on a blank screen', (
    tester,
  ) async {
    var finished = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: OpeningAnimation(
          asset: 'assets/images/does-not-exist.webp',
          duration: const Duration(seconds: 30),
          onFinished: () => finished++,
        ),
      ),
    );

    await tester.pumpAndSettle(
      const Duration(milliseconds: 50),
      EnginePhase.sendSemanticsUpdate,
      const Duration(seconds: 2),
    );

    expect(finished, 1);
  });
}
