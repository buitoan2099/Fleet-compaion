/// Cấu hình ghi một chuyến.
///
/// Chữ trên thông báo nền (Android) do feature truyền vào theo ngôn ngữ app –
/// domain không biết l10n, native không dùng `strings.xml` (theo ngôn ngữ máy).
class TripSettings {
  const TripSettings({
    required this.notificationTitle,
    required this.notificationText,
    required this.stopLabel,
    this.interval = const Duration(seconds: 1),
    this.distanceFilterM = 10,
  });

  final String notificationTitle;
  final String notificationText;
  final String stopLabel;

  /// Chu kỳ mong muốn (iOS không có chu kỳ – native lọc theo thời gian).
  final Duration interval;

  /// Bỏ điểm cách điểm trước ít hơn chừng này mét.
  final double distanceFilterM;
}
