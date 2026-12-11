import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:fleet_companion/shared/ui/widgets/skeleton_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pump(WidgetTester tester, {bool reduceMotion = false}) =>
      tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: reduceMotion),
            child: const Scaffold(
              body: CustomScrollView(slivers: [SkeletonList(count: 4)]),
            ),
          ),
        ),
      );

  double opacity(WidgetTester tester) => tester
      .widget<SliverFadeTransition>(find.byType(SliverFadeTransition))
      .opacity
      .value;

  testWidgets('vẽ đủ số khối, nhấp nháy opacity', (tester) async {
    await pump(tester);
    expect(find.byType(DecoratedBox), findsNWidgets(4));
    final first = opacity(tester);
    await tester.pump(const Duration(milliseconds: 450));
    expect(opacity(tester), isNot(first));
  });

  testWidgets('giảm chuyển động → đứng yên, rõ hẳn', (tester) async {
    await pump(tester, reduceMotion: true);
    await tester.pump(const Duration(milliseconds: 450));
    expect(opacity(tester), 1);
    expect(tester.hasRunningAnimations, isFalse);
  });
}
