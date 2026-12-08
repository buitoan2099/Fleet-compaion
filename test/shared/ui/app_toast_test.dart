import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// Màn có nút "show" gọi [show]; bấm rồi chờ animation vào xong.
  Future<void> pumpAndShow(
    WidgetTester tester,
    void Function(BuildContext) show,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => show(context),
                child: const Text('show'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('show'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('hiện tiêu đề + dòng phụ ở phía trên, tự ẩn sau 4 s', (
    tester,
  ) async {
    await pumpAndShow(
      tester,
      (c) => AppToast.show(
        c,
        title: 'Lỗi đọc dữ liệu',
        message: 'Đang thử lại…',
        tone: Tone.error,
      ),
    );

    expect(find.text('Lỗi đọc dữ liệu'), findsOneWidget);
    expect(find.text('Đang thử lại…'), findsOneWidget);
    // Nằm nửa trên màn hình.
    expect(tester.getCenter(find.text('Lỗi đọc dữ liệu')).dy, lessThan(300));

    await tester.pump(const Duration(seconds: 5));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Lỗi đọc dữ liệu'), findsNothing);
  });

  testWidgets('icon mặc định theo tone', (tester) async {
    await pumpAndShow(
      tester,
      (c) => AppToast.show(c, title: 'Chậm', tone: Tone.warning),
    );
    final icon = tester.widget<AppIcon>(find.byType(AppIcon));
    expect(icon.asset, AppIcons.alertTriangle);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('vuốt lên → đóng ngay', (tester) async {
    await pumpAndShow(tester, (c) => AppToast.show(c, title: 'Vuốt'));

    await tester.fling(find.text('Vuốt'), const Offset(0, -80), 1000);
    // Chờ animation ra xong rồi entry mới bị gỡ khỏi Overlay.
    await tester.pumpAndSettle();
    expect(find.text('Vuốt'), findsNothing);
  });

  testWidgets('bấm → gọi onTap và đóng', (tester) async {
    var tapped = 0;
    await pumpAndShow(
      tester,
      (c) => AppToast.show(c, title: 'Bấm', onTap: () => tapped++),
    );

    await tester.tap(find.text('Bấm'));
    await tester.pumpAndSettle();
    expect(tapped, 1);
    expect(find.text('Bấm'), findsNothing);
  });
}
