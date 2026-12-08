import 'package:fleet_companion/features/settings/widgets/app_switch.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pump(
    WidgetTester tester, {
    required bool value,
    ValueChanged<bool>? onChanged,
  }) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: Center(
          child: AppSwitch(value: value, onChanged: onChanged),
        ),
      ),
    ),
  );

  testWidgets('rãnh 46 × 28, vùng chạm cao 44', (tester) async {
    await pump(tester, value: false, onChanged: (_) {});
    expect(tester.getSize(find.byType(AnimatedContainer)), const Size(46, 28));
    expect(tester.getSize(find.byType(GestureDetector)).height, 44);
  });

  testWidgets('bấm → onChanged(!value)', (tester) async {
    bool? got;
    await pump(tester, value: false, onChanged: (v) => got = v);
    await tester.tap(find.byType(AppSwitch));
    expect(got, isTrue);
  });

  testWidgets('onChanged null → mờ 40%, bấm không làm gì', (tester) async {
    await pump(tester, value: true);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.4);
    await tester.tap(find.byType(AppSwitch));
  });
}
