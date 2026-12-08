import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:fleet_companion/shared/ui/widgets/app_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: const Scaffold(
        body: Column(
          children: [
            AppTextField(label: 'Phone number', hint: 'e.g. 0901234567'),
            SizedBox(height: 300, child: Center(child: Text('outside'))),
          ],
        ),
      ),
    ),
  );

  testWidgets('có tiêu đề phía trên ô', (tester) async {
    await pump(tester);
    expect(find.text('Phone number'), findsOneWidget);
    expect(find.text('e.g. 0901234567'), findsOneWidget);
  });

  testWidgets('chạm ra ngoài ô → bỏ focus (tắt bàn phím)', (tester) async {
    await pump(tester);
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.tap(find.text('outside'));
    await tester.pump();
    expect(
      FocusManager.instance.primaryFocus?.context?.widget,
      isNot(isA<EditableText>()),
    );
    expect(tester.testTextInput.isVisible, isFalse);
  });
}
