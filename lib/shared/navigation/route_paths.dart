abstract class RoutePaths {
  /// Route đầu tiên: đọc phiên đã lưu, xong tự đi tiếp.
  static const splash = '/splash';

  /// Ngoài khung tab; router tự chuyển tới khi chưa đăng nhập.
  static const login = '/login';

  static const dashboard = '/dashboard';
  static const trip = '/trip';
  static const alerts = '/alerts';
  static const history = '/history';
  static const settings = '/settings';

  /// Kết nối xe – ngoài khung tab (push đè lên thanh điều hướng).
  static const connection = '/connection';
}
