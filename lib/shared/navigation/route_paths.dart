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

  /// Xin quyền vị trí – ngoài khung tab; trả `true` khi đủ quyền ghi chuyến.
  static const locationPermission = '/location-permission';

  /// Chuyến đang ghi – toàn màn, ẩn thanh điều hướng (tránh chạm nhầm khi lái).
  static const tripRecording = '/trip/recording';

  /// Màn 12 · Ghi nhận sự cố – ngoài khung tab.
  static const incidentPattern = '/incident/:id';
  static String incident(String id) => '/incident/$id';

  /// Tạo sự cố mới rồi mở màn 12. Query tuỳ chọn: `tripId`, `lat`, `lng`.
  static const incidentNew = '/incident/new';

  /// Màn 15 · Chi tiết cảnh báo – ngoài khung tab (push từ Cảnh báo / toast).
  static const alertPattern = '/alerts/:id';
  static String alert(String id) => '/alerts/$id';

  /// Màn 08 · Chi tiết chuyến – ngoài khung tab (push từ Lịch sử).
  static const historyTripPattern = '/history/trip/:id';
  static String historyTrip(String id) => '/history/trip/$id';
}
