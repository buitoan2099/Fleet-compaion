import 'package:fleet_companion/shared/ui/responsive/window_size.dart';
import 'package:flutter/material.dart';

/// Pane trái dựng theo [split] (vd danh sách có viền mục đang chọn khi chia).
typedef PaneBuilder = Widget Function(
  BuildContext context, {
  required bool split,
});

/// Hai pane cạnh nhau: trái rộng cố định [primaryWidth], phải lấp phần còn
/// lại, kẻ dọc ở giữa. Vùng có sẵn hẹp hơn [minWidth] (hoặc không có pane
/// phải) → chỉ pane trái.
///
/// Quyết định theo độ rộng **vùng nội dung** (đã trừ rail), không theo cửa sổ:
/// cửa sổ 840 trừ rail mở rộng chỉ còn ~580, chia 400 + 180 thì pane phải
/// không đọc được.
class TwoPane extends StatelessWidget {
  /// Hai pane cố định – pane trái giống nhau khi chia hay không.
  const TwoPane({
    required Widget this._primary,
    required Widget this._secondary,
    super.key,
  }) : _primaryBuilder = null,
       _secondaryBuilder = null;

  /// Pane trái khác nhau khi chia / không chia; [secondary] `null` (vd chưa có
  /// gì để chọn) → không chia dù đủ rộng. Màn không cần tự `LayoutBuilder`.
  const TwoPane.builder({
    required PaneBuilder primary,
    required WidgetBuilder? secondary,
    super.key,
  }) : _primaryBuilder = primary,
       _secondaryBuilder = secondary,
       _primary = null,
       _secondary = null;

  /// Mốc ở [Breakpoints] (nơi duy nhất chỉnh responsive).
  static const double primaryWidth = Breakpoints.paneWidth;
  static const double minWidth = Breakpoints.twoPane;

  static bool fits(double width) => width >= minWidth;

  final Widget? _primary;
  final Widget? _secondary;
  final PaneBuilder? _primaryBuilder;
  final WidgetBuilder? _secondaryBuilder;

  Widget _primaryOf(BuildContext context, {required bool split}) =>
      _primary ?? _primaryBuilder!(context, split: split);

  Widget? _secondaryOf(BuildContext context) =>
      _secondary ?? _secondaryBuilder?.call(context);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final hasSecondary = _secondary != null || _secondaryBuilder != null;
        if (!hasSecondary || !fits(box.maxWidth)) {
          return _primaryOf(context, split: false);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: primaryWidth,
              child: _primaryOf(context, split: true),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: _secondaryOf(context)!),
          ],
        );
      },
    );
  }
}
