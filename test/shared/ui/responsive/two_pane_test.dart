import 'package:fleet_companion/shared/ui/responsive/two_pane.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pump(WidgetTester tester, double width) async {
    tester.view.physicalSize = Size(width, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(
        home: TwoPane(primary: Text('primary'), secondary: Text('secondary')),
      ),
    );
  }

  testWidgets('hẹp hơn 800 → chỉ pane chính', (tester) async {
    await pump(tester, 799);
    expect(find.text('primary'), findsOneWidget);
    expect(find.text('secondary'), findsNothing);
  });

  testWidgets('từ 800 → hai pane, trái rộng 400', (tester) async {
    await pump(tester, 1200);
    expect(find.text('secondary'), findsOneWidget);
    final left = tester.getRect(
      find.ancestor(of: find.text('primary'), matching: find.byType(SizedBox)),
    );
    expect(left.width, TwoPane.primaryWidth);
    expect(tester.getTopLeft(find.text('secondary')).dx, greaterThan(400));
  });

  group('TwoPane.builder', () {
    Future<void> pumpBuilder(
      WidgetTester tester,
      double width, {
      bool withSecondary = true,
    }) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: TwoPane.builder(
            primary: (_, {required split}) => Text(split ? 'split' : 'single'),
            secondary: withSecondary ? (_) => const Text('secondary') : null,
          ),
        ),
      );
    }

    testWidgets('hẹp → pane trái biết không chia', (tester) async {
      await pumpBuilder(tester, 799);
      expect(find.text('single'), findsOneWidget);
      expect(find.text('secondary'), findsNothing);
    });

    testWidgets('rộng → pane trái biết đang chia', (tester) async {
      await pumpBuilder(tester, 1200);
      expect(find.text('split'), findsOneWidget);
      expect(find.text('secondary'), findsOneWidget);
    });

    testWidgets('rộng nhưng không có pane phải → không chia', (tester) async {
      await pumpBuilder(tester, 1200, withSecondary: false);
      expect(find.text('single'), findsOneWidget);
      expect(find.byType(VerticalDivider), findsNothing);
    });
  });
}
