/// Thang khoảng cách (design spec A2). Dùng thay số rời trong widget.
abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
  static const xxxl = 40.0;

  /// Lề trái/phải mọi màn điện thoại.
  static const screenH = 20.0;
}

/// Bo góc (design spec A2).
abstract final class AppRadius {
  static const sm = 12.0; // ô icon, nút icon
  static const md = 16.0; // nút, ô nhập, list item
  static const lg = 20.0; // card
  static const xl = 24.0; // bottom sheet
  static const pill = 999.0; // chip, badge
}
