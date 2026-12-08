import 'package:fleet_companion/shared/theme/app_colors.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:flutter/material.dart';

extension ThemeX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  AppColors get appColors => AppColors.of(this);
}

abstract final class AppTheme {
  static ThemeData light() => _build(AppColors.light, Brightness.light);
  static ThemeData dark() => _build(AppColors.dark, Brightness.dark);

  ///Trong Material, mỗi màu nền đi kèm một màu "on":
  ///màu của chữ và icon nằm trên nền đó.
  ///Hiểu đơn giản, onX là "màu dùng để viết lên X".
  static ThemeData _build(AppColors c, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.onPrimary,
      secondary: c.primary,
      onSecondary: c.onPrimary,
      error: c.error,
      onError: Colors.white,
      surface: c.surface,
      onSurface: c.text,
      onSurfaceVariant: c.textMuted,
      outline: c.outline,
      outlineVariant: c.outline,
      surfaceContainerHighest: c.surfaceHigh,
    );

    final radius16 = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: c.background,
      fontFamily: AppFonts.family,
      // Bảng chữ của app – đủ 11 kiểu (thiếu kiểu nào → rơi về mặc
      // định Material 3, lệch cỡ / độ đậm).
      textTheme: TextTheme(
        displayLarge: const TextStyle(
          fontSize: 64,
          fontWeight: FontWeight.w800,
          fontFeatures: [FontFeature.tabularFigures()],
        ), // số tốc độ
        headlineMedium: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.9,
        ), // tên app ở màn đăng nhập
        headlineSmall: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ), // tiêu đề màn
        titleLarge: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          fontFeatures: [FontFeature.tabularFigures()],
        ), // giá trị thẻ chỉ số
        titleMedium: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ), // tiêu đề dòng trong danh sách
        bodyLarge: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w400,
        ), // chữ trong ô nhập
        bodyMedium: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.5,
        ), // đoạn mô tả
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: c.textMuted,
        ), // dòng phụ (meta), giờ
        labelLarge: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ), // chữ trên nút
        labelMedium: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ), // tiêu đề nhóm (VIẾT HOA), segment
        labelSmall: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
        ), // chip
      ),
      extensions: [c],
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: AppFonts.family,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: c.text,
        ),
      ),
      cardTheme: CardThemeData(
        color: c.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: c.outline),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          shape: radius16,
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          shape: radius16,
          side: BorderSide(color: c.outline),
        ),
      ),
      // Thanh điều hướng dưới: tab chọn -> icon + chữ màu primary, chưa chọn -> textMuted
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 20,
            color: states.contains(WidgetState.selected)
                ? c.primary
                : c.textMuted,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: AppFonts.family,
            fontSize: 11,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? c.primary
                : c.textMuted,
          ),
        ),
      ),
      // NavigationRail (tablet / xoay ngang): cùng quy tắc màu
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: c.surface,
        useIndicator: true, // rail (medium/expanded): có nền ô chỉ báo
        indicatorColor: c.primary.withValues(alpha: 0.16),
        selectedIconTheme: IconThemeData(size: 20, color: c.primary),
        unselectedIconTheme: IconThemeData(size: 20, color: c.textMuted),
        selectedLabelTextStyle: TextStyle(
          fontFamily: AppFonts.family,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: c.primary,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontFamily: AppFonts.family,
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: c.textMuted,
        ),
      ),
      dividerTheme: DividerThemeData(color: c.outline, thickness: 1),
    );
  }
}
