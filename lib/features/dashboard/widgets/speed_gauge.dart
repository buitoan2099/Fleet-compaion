import 'dart:math' as math;

import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Đồng hồ tốc độ: cung 270° mở phía dưới, số ở giữa, "km/h" bên dưới,
/// hàng nhãn `0 · Giới hạn [limit] · [max]` dưới cung.
///
/// Cung + số nội suy tới giá trị mới 250 ms `easeOut` (tắt khi máy giảm
/// chuyển động). Nơi dùng nên bọc `RepaintBoundary` – widget đổi ~5 lần/giây.
class SpeedGauge extends StatelessWidget {
  const SpeedGauge({
    required this.speed,
    this.max = 160,
    this.limit = 120,
    this.size = const Size(260, 170),
    super.key,
  });

  /// km/h. `null` = xe không báo tốc độ → cung trống, số "–".
  final double? speed;
  final double max;

  /// Vượt giới hạn → cung màu `error`.
  final double limit;

  /// 260 × 170 điện thoại, 230 × 150 màn rộng.
  final Size size;

  static const _duration = Duration(milliseconds: 250);

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final text = context.textTheme;
    final integer = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final speed = this.speed;
    final target = (speed ?? 0).clamp(0, max).toDouble();
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : _duration;

    return Semantics(
      label: lang.speed,
      value: speed == null ? '–' : '${speed.round()} ${lang.unitKmh}',
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.fromSize(
            size: size,
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: target),
              duration: duration,
              curve: Curves.easeOut,
              builder: (context, value, _) => CustomPaint(
                painter: _GaugePainter(
                  fraction: value / max,
                  track: colors.surfaceHigh,
                  fill: value > limit ? colors.error : colors.primary,
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        speed == null ? '–' : integer.format(value.round()),
                        style: text.displayLarge?.copyWith(color: colors.text),
                      ),
                      Text(
                        lang.unitKmh,
                        style: text.bodyMedium?.copyWith(
                          fontSize: 14,
                          color: colors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: size.width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final label in [
                  integer.format(0),
                  lang.dashboardSpeedLimit(limit.round()),
                  integer.format(max.round()),
                ])
                  Text(
                    label,
                    style: text.bodySmall?.copyWith(color: colors.textMuted),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  _GaugePainter({
    required this.fraction,
    required this.track,
    required this.fill,
  });

  /// 0–1: phần cung đã chạy.
  final double fraction;
  final Color track;
  final Color fill;

  static const _stroke = 14.0;

  /// Bắt đầu ở góc dưới-trái (135°), quét 270° theo chiều kim đồng hồ.
  static const double _start = 3 * math.pi / 4;
  static const double _sweep = 3 * math.pi / 2;

  @override
  void paint(Canvas canvas, Size size) {
    // Bán kính ~0.41 × rộng, nhưng không vượt chiều cao: cung cao
    // r (trên tâm) + r·sin45° (hai đầu dưới tâm) + nét.
    final radius = math.min(
      size.width * 0.41,
      (size.height - _stroke) / (1 + math.sqrt1_2),
    );
    final center = Offset(size.width / 2, _stroke / 2 + radius);
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, _start, _sweep, false, paint..color = track);
    final f = fraction.clamp(0.0, 1.0);
    if (f > 0) {
      canvas.drawArc(rect, _start, _sweep * f, false, paint..color = fill);
    }
  }

  @override
  bool shouldRepaint(_GaugePainter old) =>
      old.fraction != fraction || old.track != track || old.fill != fill;
}
