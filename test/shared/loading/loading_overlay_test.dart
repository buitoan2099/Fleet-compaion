import 'dart:async';

import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/shared/loading/bloc/loading_cubit.dart';
import 'package:fleet_companion/shared/loading/loading_overlay.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  var taps = 0;
  late LoadingCubit cubit;

  setUp(() {
    taps = 0;
    cubit = LoadingCubit();
  });

  tearDown(() => cubit.close());

  /// Lắp như app thật: cubit trên MaterialApp, overlay ở `builder`.
  Future<void> pump(WidgetTester tester, {Duration? delay}) =>
      tester.pumpWidget(
        BlocProvider.value(
          value: cubit,
          child: MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            builder: (context, child) => delay == null
                ? LoadingOverlay(child: child!)
                : LoadingOverlay(delay: delay, child: child!),
            home: Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => taps++,
                  child: const Text('tap'),
                ),
              ),
            ),
          ),
        ),
      );

  Finder spinner() => find.byType(CupertinoActivityIndicator);

  testWidgets('không tải → không có lớp phủ, bấm được', (tester) async {
    await pump(tester);
    expect(spinner(), findsNothing);
    await tester.tap(find.text('tap'));
    expect(taps, 1);
  });

  testWidgets('có delay: trước delay chưa hiện nhưng đã chặn chạm; quá delay '
      'hiện; tắt → ẩn, bấm lại được', (tester) async {
    await pump(tester, delay: const Duration(milliseconds: 300));
    final ticket = cubit.show();
    await tester.pump(const Duration(milliseconds: 100));
    expect(spinner(), findsNothing);
    await tester.tap(find.text('tap'), warnIfMissed: false);
    expect(taps, 0);

    await tester.pump(const Duration(milliseconds: 400));
    expect(spinner(), findsOneWidget);

    cubit.hide(ticket);
    await tester.pump(const Duration(milliseconds: 250));
    expect(spinner(), findsNothing);
    await tester.tap(find.text('tap'));
    expect(taps, 1);
  });

  testWidgets('có delay, tắt trước delay → không bao giờ hiện', (tester) async {
    await pump(tester, delay: const Duration(milliseconds: 300));
    final ticket = cubit.show();
    await tester.pump(const Duration(milliseconds: 100));
    cubit.hide(ticket);
    await tester.pump(const Duration(milliseconds: 500));
    expect(spinner(), findsNothing);
  });

  testWidgets('phủ cả dialog: dialog không bấm được khi đang tải', (
    tester,
  ) async {
    var dialogTaps = 0;
    await pump(tester);
    final context = tester.element(find.text('tap'));
    unawaited(
      showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          content: TextButton(
            onPressed: () => dialogTaps++,
            child: const Text('dialog'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final ticket = cubit.show();
    await tester.pump(const Duration(milliseconds: 500));
    expect(spinner(), findsOneWidget);
    // Lớp phủ vẽ trên dialog (nằm sau trong Stack của overlay toàn app).
    final barrier = tester.getRect(find.byType(ColoredBox).last);
    expect(barrier, tester.getRect(find.byType(MaterialApp)));
    await tester.tap(find.text('dialog'), warnIfMissed: false);
    expect(dialogTaps, 0);

    cubit.hide(ticket);
    await tester.pumpAndSettle();
    await tester.tap(find.text('dialog'));
    expect(dialogTaps, 1);
  });

  testWidgets('mặc định (không delay) → bấm là hiện ngay', (tester) async {
    await pump(tester);
    cubit.show();
    await tester.pump();
    expect(spinner(), findsOneWidget);
  });

  testWidgets('cubit đã bật trước khi overlay gắn vào cây → vẫn hiện', (
    tester,
  ) async {
    cubit.show();
    await pump(tester);
    await tester.pump(const Duration(milliseconds: 400));
    expect(spinner(), findsOneWidget);
  });
}
