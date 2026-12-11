import 'package:flutter/material.dart';

/// Hai pane cạnh nhau: trái rộng cố định [primaryWidth], phải lấp phần còn
/// lại, kẻ dọc ở giữa. Vùng có sẵn hẹp hơn [minWidth] → chỉ [primary].
///
/// Quyết định theo độ rộng **vùng nội dung** (đã trừ rail), không theo cửa sổ:
/// cửa sổ 840 trừ rail mở rộng chỉ còn ~580, chia 400 + 180 thì pane phải
/// không đọc được.
class TwoPane extends StatelessWidget {
  const TwoPane({required this.primary, required this.secondary, super.key});

  static const primaryWidth = 400.0;

  /// Pane phải cũng cần chừng [primaryWidth] mới đọc được.
  static const double minWidth = primaryWidth * 2;

  static bool fits(double width) => width >= minWidth;

  final Widget primary;
  final Widget secondary;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) => !fits(box.maxWidth)
          ? primary
          : Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(width: primaryWidth, child: primary),
                const VerticalDivider(width: 1),
                Expanded(child: secondary),
              ],
            ),
    );
  }
}
