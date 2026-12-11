import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:fleet_companion/shared/ui/widgets/app_top_bar.dart';
import 'package:fleet_companion/shared/ui/widgets/icon_square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pump(WidgetTester tester, AppTopBar bar) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: SizedBox(width: 400, child: bar)),
    ),
  );

  testWidgets('nút quay lại + tiêu đề nằm đúng giữa', (tester) async {
    await pump(tester, const AppTopBar(title: 'Title'));

    expect(find.byTooltip('Back'), findsOneWidget);
    final bar = tester.getRect(find.byType(AppTopBar));
    expect(tester.getCenter(find.text('Title')).dx, closeTo(bar.center.dx, 1));
  });

  testWidgets('dòng phụ; không nút quay lại vẫn chừa chỗ', (tester) async {
    await pump(
      tester,
      const AppTopBar(title: 'Title', subtitle: 'Sub', showBack: false),
    );

    expect(find.byType(IconSquareButton), findsNothing);
    expect(find.text('Sub'), findsOneWidget);
    final bar = tester.getRect(find.byType(AppTopBar));
    expect(tester.getCenter(find.text('Title')).dx, closeTo(bar.center.dx, 1));
  });

  testWidgets('large → tiêu đề 18, mặc định 15', (tester) async {
    double sizeOf(String t) =>
        tester.widget<Text>(find.text(t)).style!.fontSize!;
    await pump(tester, const AppTopBar(title: 'Big', large: true));
    expect(sizeOf('Big'), 18);
    await pump(tester, const AppTopBar(title: 'Small'));
    expect(sizeOf('Small'), 15);
  });
}
