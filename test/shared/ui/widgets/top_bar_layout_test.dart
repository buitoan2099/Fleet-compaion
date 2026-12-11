import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:fleet_companion/shared/ui/widgets/top_bar_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('cuộn body, topBar đứng yên', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: TopBarLayout(
            topBar: const Text('title'),
            body: ListView(
              children: [
                for (var i = 0; i < 50; i++)
                  SizedBox(height: 60, child: Text('row $i')),
              ],
            ),
          ),
        ),
      ),
    );
    final before = tester.getTopLeft(find.text('title'));
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('row 0'), findsNothing);
    expect(tester.getTopLeft(find.text('title')), before);
  });
}
