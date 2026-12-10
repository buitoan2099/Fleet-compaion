import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';

/// Chip trạng thái: [chấm 8 | icon 14]? + 6 + nhãn, màu theo [tone].
/// [pulse] (cần [showDot]): vòng sáng 4 px quanh chấm nhấp nháy – báo "đang
/// sống" (đã kết nối, đang ghi).
class StatusChip extends StatelessWidget {
  const StatusChip({
    required this.label,
    this.tone = Tone.neutral,
    this.icon,
    this.showDot = false,
    this.pulse = false,
    this.dense = false,
    super.key,
  });

  final String label;
  final Tone tone;

  /// Đường dẫn trong `AppIcons`.
  final String? icon;
  final bool showDot;
  final bool pulse;

  /// Bản nhỏ (padding 4 × 8) – trong hàng của tile (`UploadStateChip`).
  final bool dense;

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
        padding: dense
            ? const EdgeInsets.symmetric(vertical: 4, horizontal: 8)
            : const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            if (showDot) _Dot(color: fg, pulse: pulse),
            if (icon case final icon?) AppIcon(icon, size: 14, color: fg),
            // Flexible: chỗ hẹp / chữ to thì xuống dòng thay vì tràn.
            Flexible(
              child: Text(
                label,
                style: context.textTheme.labelSmall?.copyWith(color: fg),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Chấm 8. [pulse]: vòng ngoài 4 px cùng màu 25% alpha, opacity 1 → 0.3 → 1
/// mỗi 1.2 s. Vòng vẽ bằng `BoxShadow` → không đổi kích thước chip.
class _Dot extends StatefulWidget {
  const _Dot({required this.color, required this.pulse});

  final Color color;
  final bool pulse;

  @override
  State<_Dot> createState() => _DotState();
}

class _DotState extends State<_Dot> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600), // nửa chu kỳ (đi + về = 1.2 s)
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(_Dot oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  /// Chạy khi bật pulse và máy không tắt hiệu ứng (giảm chuyển động).
  void _sync() {
    final animate = widget.pulse && !MediaQuery.disableAnimationsOf(context);
    if (animate && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!animate && _controller.isAnimating) {
      _controller
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dot = SizedBox.square(
      dimension: 8,
      child: DecoratedBox(
        decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
      ),
    );
    if (!widget.pulse) return dot;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final opacity = 1 - 0.7 * _controller.value; // 1 → 0.3
        return DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: widget.color.withValues(alpha: 0.25 * opacity),
                spreadRadius: 4,
              ),
            ],
          ),
          child: child,
        );
      },
      child: dot,
    );
  }
}
