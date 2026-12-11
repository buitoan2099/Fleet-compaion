import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/widgets/icon_square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pump(WidgetTester tester, IconSquareButton button) =>
      tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: Center(child: button)),
        ),
      );

  testWidgets('loading → vòng quay, bấm không gọi onPressed', (tester) async {
    var taps = 0;
    await pump(
      tester,
      IconSquareButton(
        icon: AppIcons.sync,
        tooltip: 'sync',
        loading: true,
        onPressed: () => taps++,
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.byType(IconSquareButton));
    expect(taps, 0);
  });

  testWidgets('không loading → bấm gọi onPressed', (tester) async {
    var taps = 0;
    await pump(
      tester,
      IconSquareButton(
        icon: AppIcons.sync,
        tooltip: 'sync',
        onPressed: () => taps++,
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await tester.tap(find.byType(IconSquareButton));
    expect(taps, 1);
  });
}
