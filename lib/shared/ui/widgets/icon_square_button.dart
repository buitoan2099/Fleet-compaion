import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';

/// Nút icon 40 × 40 bo 12. [tooltip] bắt buộc: là nhãn cho trình đọc màn hình.
class IconSquareButton extends StatelessWidget {
  const IconSquareButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.loading = false,
    super.key,
  });

  /// Cạnh nút – để chỗ khác chừa đúng khoảng (vd tiêu đề giữa `AppTopBar`).
  static const size = 40.0;

  /// Đường dẫn trong `AppIcons`.
  final String icon;
  final String tooltip;
  final VoidCallback? onPressed;

  /// Đang chạy việc của nút → vòng quay thay icon, không bấm được.
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.sm)),
          side: BorderSide(color: colors.outline),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: loading ? null : onPressed,
          child: SizedBox.square(
            dimension: size,
            child: Center(
              child: loading
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : AppIcon(icon, size: 20, color: colors.text),
            ),
          ),
        ),
      ),
    );
  }
}
