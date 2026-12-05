import 'package:flutter/material.dart' show MaterialApp, Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:khaminha/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App builds successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const PartyGameApp());
    await tester.pumpAndSettle();
  });

  testWidgets('Home layout adapts to small and large screens', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.devicePixelRatio = 1;

    for (final size in [
      const Size(280, 400),
      const Size(768, 1024),
      const Size(1440, 900),
    ]) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(const PartyGameApp());
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull, reason: 'Screen size: $size');
    }
  });

  testWidgets('Setup and category screens fit a narrow phone', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(280, 400);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final players = [
      {'name': 'Ayman', 'avatar': '🦊'},
      {'name': 'Sara', 'avatar': '🐼'},
    ];

    await tester.pumpWidget(const MaterialApp(home: PlayerSetupScreen()));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(
      MaterialApp(home: CategoryScreen(players: players, timeLimit: 60)),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(
      MaterialApp(home: CustomCategoryScreen(players: players, timeLimit: 60)),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const MaterialApp(home: AboutScreen()));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Game screens fit a narrow phone', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(280, 400);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final players = [
      {'name': 'Ayman', 'avatar': '🦊'},
      {'name': 'Sara', 'avatar': '🐼'},
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: GameScreen(
          players: players,
          categoryName: 'حيوانات',
          items: const [GameItem('قطة', '🐱'), GameItem('كلب', '🐶')],
          timeLimit: 60,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.text('كشف العنصر السري'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('كشف العنصر السري'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إخفاء وبدء التخمين'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
