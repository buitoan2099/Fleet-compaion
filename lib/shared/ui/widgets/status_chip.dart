import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';

/// Chip trạng thái: [chấm 8 | icon 14]? + 6 + nhãn, màu theo [tone].
/// Chưa làm `pulse` (vòng sáng nhấp nháy) – thêm khi chỉnh Bảng ĐK theo design.
class StatusChip extends StatelessWidget {
  const StatusChip({
    required this.label,
    this.tone = Tone.neutral,
    this.icon,
    this.showDot = false,
    super.key,
  });

  final String label;
  final Tone tone;

  /// Đường dẫn trong `AppIcons`.
  final String? icon;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final fg = tone.foreground(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceHigh,
        border: Border.all(color: colors.outline),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            if (showDot)
              SizedBox.square(
                dimension: 8,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
                ),
              ),
            if (icon case final icon?) AppIcon(icon, size: 14, color: fg),
            Text(
              label,
              style: context.textTheme.labelSmall?.copyWith(color: fg),
            ),
          ],
        ),
      ),
    );
  }
}
