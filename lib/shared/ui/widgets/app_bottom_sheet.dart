import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:flutter/material.dart';

/// Bottom sheet dùng chung: nền `surface`, bo trên 24, tay kéo
/// 40 × 4, padding 20 (đáy 36 + safe area), nền mờ phía sau 35%.
///
/// ```dart
/// final picked = await AppBottomSheet.show<Locale?>(
///   context,
///   builder: (_) => const LanguageSheet(),
/// );
/// ```
///
/// Nội dung tự đặt tiêu đề / nút – widget này chỉ lo khung.
class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({required this.child, super.key});

  final Widget child;

  /// Mở sheet; trả giá trị truyền vào `Navigator.pop`, `null` nếu kéo xuống /
  /// chạm nền mờ để đóng.
  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true, // cao theo nội dung, không bị cắt ở 9/16
      useSafeArea: true,
      // Màn trong tab nằm ở navigator riêng của nhánh (StatefulShellRoute) →
      // mở ở navigator gốc để sheet phủ cả thanh điều hướng dưới.
      useRootNavigator: true,
      // Đen 35% – lấy `scrim` của theme thay vì mã màu cứng.
      barrierColor: Theme.of(context).colorScheme.scrim.withValues(alpha: 0.35),
      backgroundColor: Colors.transparent,
      builder: (context) => AppBottomSheet(child: builder(context)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          36 + bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Tay kéo: chỉ là gợi ý thị giác, kéo được cả sheet.
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            child,
          ],
        ),
      ),
    );
  }
}
