import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';

/// Thẻ một chỉ số: nhãn + icon, giá trị + đơn vị, thanh tiến độ hoặc dòng phụ.
/// Thẻ số liệu, bản tạm của `StatCard`.
class StatTile extends StatelessWidget {
  const StatTile({
    required this.label,
    required this.value,
    required this.icon,
    this.unit,
    this.progress,
    this.progressColor,
    this.valueColor,
    this.caption,
    super.key,
  });

  final String label;
  final String value;
  final String icon;
  final String? unit;

  /// 0–1. Có thì hiện thanh tiến độ.
  final double? progress;
  final Color? progressColor;
  final Color? valueColor;

  /// Dòng phụ thay cho thanh tiến độ (vd "Không phát hiện lỗi").
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: text.bodySmall?.copyWith(color: colors.textMuted),
                ),
              ),
              AppIcon(icon, size: 16, color: colors.textMuted),
            ],
          ),
          const SizedBox(height: 4),
          Text.rich(
            TextSpan(
              text: value,
              style: text.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: valueColor ?? colors.text,
              ),
              children: [
                if (unit != null)
                  TextSpan(
                    text: ' $unit',
                    style: text.bodySmall?.copyWith(
                      color: colors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
          if (progress != null) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              // Đổi giá trị trượt 300 ms thay vì nhảy (tắt khi giảm chuyển động).
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: progress!.clamp(0, 1).toDouble()),
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                builder: (context, value, _) => LinearProgressIndicator(
                  value: value,
                  minHeight: 6,
                  backgroundColor: colors.surfaceHigh,
                  color: progressColor ?? colors.primary,
                ),
              ),
            ),
          ] else if (caption != null) ...[
            const SizedBox(height: 6),
            Text(
              caption!,
              style: text.bodySmall?.copyWith(color: colors.textMuted),
            ),
          ],
        ],
      ),
    );
  }
}
