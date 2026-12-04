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
    super.key,
  });

  /// Đường dẫn trong `AppIcons`.
  final String icon;
  final String tooltip;
  final VoidCallback? onPressed;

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
          onTap: onPressed,
          child: SizedBox.square(
            dimension: 40,
            child: Center(child: AppIcon(icon, size: 20, color: colors.text)),
          ),
        ),
      ),
    );
  }
}
