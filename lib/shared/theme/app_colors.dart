import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.onPrimary,
    required this.text,
    required this.textMuted,
    required this.background,
    required this.surface,
    required this.surfaceHigh,
    required this.outline,
    required this.primary,
    required this.warning,
    required this.error,
    required this.success,
  });

  final Color background;
  final Color surface;
  final Color surfaceHigh;
  final Color outline;
  final Color primary;
  final Color warning;
  final Color error;
  final Color success;
  final Color onPrimary;
  final Color text;
  final Color textMuted;

  static const light = AppColors(
    background: Color(0xFFF4F6F9),
    surface: Color(0xFFFFFFFF),
    surfaceHigh: Color(0xFFEEF2F7),
    outline: Color(0xFFD9E0EA),
    primary: Color(0xFF0891B2),
    warning: Color(0xFFD97706),
    error: Color(0xFFDC2626),
    success: Color(0xFF16A34A),
    onPrimary: Color(0xFFFFFFFF),
    text: Color(0xFF0F172A),
    textMuted: Color(0xFF5B6B80),
  );

  static const dark = AppColors(
    background: Color(0xFF0B0F14),
    surface: Color(0xFF121821),
    surfaceHigh: Color(0xFF1A2230),
    outline: Color(0xFF243042),
    primary: Color(0xFF22D3EE),
    warning: Color(0xFFF59E0B),
    error: Color(0xFFEF4444),
    success: Color(0xFF22C55E),
    onPrimary: Color(0xFF04222A),
    text: Color(0xFFE6EDF5),
    textMuted: Color(0xFF8A97A8),
  );

  /// Lấy AppColors từ theme hiện tại.
  static AppColors of(BuildContext context) =>
      Theme.of(context).extension<AppColors>() ??
      (Theme.of(context).brightness == Brightness.dark ? dark : light);

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceHigh,
    Color? outline,
    Color? primary,
    Color? warning,
    Color? error,
    Color? success,
    Color? onPrimary,
    Color? text,
    Color? textMuted,
  }) {
    return AppColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceHigh: surfaceHigh ?? this.surfaceHigh,
      outline: outline ?? this.outline,
      primary: primary ?? this.primary,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      success: success ?? this.success,
      onPrimary: onPrimary ?? this.onPrimary,
      text: text ?? this.text,
      textMuted: textMuted ?? this.textMuted,
    );
  }

  @override
  AppColors lerp(covariant ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceHigh: Color.lerp(surfaceHigh, other.surfaceHigh, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      success: Color.lerp(success, other.success, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      text: Color.lerp(text, other.text, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
    );
  }
}
