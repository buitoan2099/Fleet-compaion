import 'dart:math' as math;

import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

/// Toast trong app: phía trên, dưới status bar,
/// trượt xuống 250 ms `easeOutCubic`, tự ẩn sau 4 s, vuốt lên để tắt.
///
/// Mọi toast trong app đi qua đây. Chỉ file này biết `flutter_styled_toast`
/// → đổi thư viện chỉ sửa ở đây.
abstract final class AppToast {
  static const _duration = Duration(seconds: 4);
  static const _animDuration = Duration(milliseconds: 250);

  /// [context] phải nằm dưới `MaterialApp` (toast vào Overlay của Navigator,
  /// dùng được Theme). Toast mới thay toast đang hiện.
  ///
  /// [icon] mặc định theo [tone] (lỗi `alertCircle`, cảnh báo `alertTriangle`,
  /// thành công `check`, còn lại `bell`) – màu không là kênh thông tin duy nhất.
  /// [onTap] có → bấm toast gọi nó rồi đóng toast.
  static void show(
    BuildContext context, {
    required String title,
    String? message,
    Tone tone = Tone.primary,
    String? icon,
    VoidCallback? onTap,
  }) {
    showToastWidget(
      _ToastCard(
        title: title,
        message: message,
        tone: tone,
        icon: icon ?? _iconFor(tone),
        onTap: onTap,
      ),
      context: context,
      position: StyledToastPosition(
        align: Alignment.topCenter,
        offset: MediaQuery.paddingOf(context).top + AppSpacing.sm,
      ),
      animation: StyledToastAnimation.slideFromTopFade,
      reverseAnimation: StyledToastAnimation.slideToTopFade,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
      duration: _duration,
      animDuration: _animDuration,
      // Mặc định thư viện bỏ qua chạm → không vuốt / bấm được. Chỉ thẻ toast
      // nhận chạm; phần màn hình xung quanh vẫn bấm bình thường.
      isIgnoring: false,
    );
  }

  /// Đóng toast đang hiện (có animation).
  static void dismiss() => dismissAllToast(showAnim: true);

  static String _iconFor(Tone tone) => switch (tone) {
    Tone.error => AppIcons.alertCircle,
    Tone.warning => AppIcons.alertTriangle,
    Tone.success => AppIcons.check,
    Tone.primary || Tone.neutral => AppIcons.bell,
  };
}

class _ToastCard extends StatelessWidget {
  const _ToastCard({
    required this.title,
    required this.message,
    required this.tone,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String? message;
  final Tone tone;
  final String icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textTheme;
    // Lề ngang 16 mỗi bên; tablet không kéo dài quá 480.
    final width = math.min<double>(
      MediaQuery.sizeOf(context).width - AppSpacing.lg * 2,
      480,
    );
    // Thư viện đã bọc Material trong suốt → chữ có DefaultTextStyle đúng.
    return Semantics(
      // Trình đọc màn hình đọc ngay khi toast hiện.
      liveRegion: true,
      child: GestureDetector(
        onTap: onTap == null
            ? null
            : () {
                AppToast.dismiss();
                onTap!();
              },
        onVerticalDragEnd: (details) {
          if ((details.primaryVelocity ?? 0) < 0) AppToast.dismiss();
        },
        child: Container(
          width: width,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: colors.surfaceHigh,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: colors.outline),
            boxShadow: [
              BoxShadow(
                color: colors.text.withValues(alpha: 0.12),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            spacing: 10,
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.foreground(context),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: AppIcon(icon, size: 18, color: colors.onPrimary),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 2,
                  children: [
                    Text(
                      title,
                      style: text.bodySmall?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: colors.text,
                      ),
                    ),
                    if (message case final message?)
                      Text(
                        message,
                        style: text.bodySmall?.copyWith(
                          fontSize: 13,
                          color: colors.textMuted,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
