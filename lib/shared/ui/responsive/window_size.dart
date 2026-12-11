import 'package:flutter/material.dart';

enum WindowSize { compact, medium, expanded }

/// **Nơi duy nhất** khai báo mốc / độ rộng bố cục. Muốn chỉnh responsive →
/// sửa ở đây; màn hình không tự đặt số.
///
/// Hai loại mốc:
/// - Theo **cửa sổ** ([medium], [expanded] – window size class của Material):
///   chọn khung điều hướng (thanh dưới / rail), `ResponsiveBuilder`.
/// - Theo **vùng thật của widget** (`LayoutBuilder`): chia pane, số cột, xoay
///   ngang – vì rail đã ăn bớt chiều rộng, cửa sổ 840 có thể chỉ còn ~760.
abstract final class Breakpoints {
  // --- Cửa sổ ---------------------------------------------------------------

  static const medium = 600.0;
  static const expanded = 840.0;

  static WindowSize of(double width) => width >= expanded
      ? WindowSize.expanded
      : width >= medium
      ? WindowSize.medium
      : WindowSize.compact;

  // --- Vùng nội dung --------------------------------------------------------

  /// Pane trái của `TwoPane` (Lịch sử, Ghi nhận sự cố, Bảng ĐK + chuyến).
  static const paneWidth = 400.0;

  /// Vùng nội dung từ chừng này → chia 2 pane (pane phải cũng cần ~400).
  static const double twoPane = paneWidth * 2;

  /// Khối chỉ số Bảng ĐK từ chừng này → lưới 4 cột (StatTile cần ~170).
  static const statGridFourColumns = 720.0;

  /// Màn ghi chuyến: thấp hơn chừng này và ngang hơn dọc (điện thoại nằm
  /// ngang) → bản đồ trái + cột [sidePanelWidth] phải.
  static const sidePanelMaxHeight = 500.0;
  static const sidePanelWidth = 320.0;
}

/// Độ rộng tối đa của nội dung trên màn rộng (căn giữa, phần thừa thành lề).
abstract final class ContentWidth {
  /// Thông báo ngắn, trạng thái trống, splash.
  static const message = 280.0;

  /// Form, cài đặt, màn một cột ít chữ (đăng nhập, xin quyền, chuyến đang ghi).
  static const form = 480.0;

  /// Danh sách (Lịch sử một cột).
  static const list = 640.0;
}

extension WindowSizeX on BuildContext {
  // sizeOf: chỉ rebuild khi kích thước đổi (không theo bàn phím, cỡ chữ, padding…).
  WindowSize get windowSize => Breakpoints.of(MediaQuery.sizeOf(this).width);

  bool get isCompact => windowSize == WindowSize.compact;
}
