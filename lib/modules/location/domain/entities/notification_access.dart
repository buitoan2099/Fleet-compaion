/// Quyền hiện thông báo.
enum NotificationAccess {
  granted,

  /// Chưa cấp, còn hỏi được (Android 13+, iOS chưa hỏi lần nào).
  denied,

  /// Chỉ còn mở Cài đặt (đã bị chặn; Android < 13 tắt thông báo của app).
  deniedForever,
}
