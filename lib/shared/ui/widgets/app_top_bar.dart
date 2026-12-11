import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/widgets/icon_square_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Thanh trên của màn toàn màn (ngoài khung tab): nút quay lại · tiêu đề giữa
/// (+ dòng phụ) · khoảng trống bằng nút để tiêu đề nằm đúng giữa.
///
/// Không dùng `AppBar`: spec vẽ nút vuông có viền ([IconSquareButton]) và
/// thanh nằm trong vùng cuộn cùng nội dung.
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    required this.title,
    this.subtitle,
    this.showBack = true,
    this.large = false,
    super.key,
  });

  final String title;

  /// Dòng phụ `bodySmall` màu `textMuted` dưới tiêu đề.
  final String? subtitle;

  /// `false`: pane phải trên màn rộng (không có màn để quay lại) – vẫn chừa
  /// chỗ để tiêu đề không lệch.
  final bool showBack;

  /// Tiêu đề 18 (màn đứng đầu một luồng, vd Kết nối xe); mặc định 15.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    final subtitle = this.subtitle;
    return Row(
      children: [
        if (showBack)
          IconSquareButton(
            icon: AppIcons.chevronLeft,
            tooltip: context.lang.commonBack,
            onPressed: () => context.pop(),
          )
        else
          const SizedBox(width: IconSquareButton.size),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.titleMedium?.copyWith(
                  fontSize: large ? 18 : 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(
                    color: context.appColors.textMuted,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: IconSquareButton.size),
      ],
    );
  }
}
