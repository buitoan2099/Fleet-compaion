import 'package:fleet_companion/shared/theme/app_colors.dart';
import 'package:flutter/widgets.dart';

/// Tông màu cho chip, avatar, thanh tiến độ (design spec A1).
/// Enum có phương thức → không cần extension riêng.
enum Tone {
  neutral,
  primary,
  success,
  warning,
  error;

  /// Màu chữ / icon.
  Color foreground(BuildContext context) {
    final c = AppColors.of(context);
    return switch (this) {
      Tone.neutral => c.textMuted,
      Tone.primary => c.primary,
      Tone.success => c.success,
      Tone.warning => c.warning,
      Tone.error => c.error,
    };
  }

  /// Nền nhạt (ô icon): màu tone 18%, riêng neutral dùng `surfaceHigh`.
  Color background(BuildContext context) => this == Tone.neutral
      ? AppColors.of(context).surfaceHigh
      : foreground(context).withValues(alpha: 0.18);
}
