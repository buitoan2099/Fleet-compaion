import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:flutter/material.dart';

/// [topBar] **ghim** ở trên, [body] (vùng cuộn) chiếm phần còn lại – cuộn
/// nội dung không đẩy mất tiêu đề / nút. Dùng cho màn toàn màn (`AppTopBar`)
/// và đầu màn tab (Bảng ĐK, Cảnh báo, Lịch sử).
///
/// [body] tự đặt lề trên (vd `AppSpacing.lg`) để khoảng cách dưới thanh trên
/// giống nhau giữa các màn.
class TopBarLayout extends StatelessWidget {
  const TopBarLayout({
    required this.topBar,
    required this.body,
    this.horizontalPadding = AppSpacing.screenH,
    this.topPadding = AppSpacing.md,
    super.key,
  });

  final Widget topBar;
  final Widget body;

  /// `0` khi màn đã có lề ngang bao ngoài.
  final double horizontalPadding;

  /// Màn toàn màn `md`, đầu màn tab `lg`.
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            topPadding,
            horizontalPadding,
            0,
          ),
          child: topBar,
        ),
        Expanded(child: body),
      ],
    );
  }
}
