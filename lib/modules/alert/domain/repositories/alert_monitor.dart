import 'package:fleet_companion/modules/alert/domain/entities/alert.dart';

/// Nghe xe (telemetry) suốt lúc app sống, phát hiện và lưu cảnh báo.
///
/// Chỉ chạy khi process Dart còn sống: app nền lâu bị hệ điều hành tắt thì
/// không phát hiện (khác ghi chuyến – chạy ở service native).
abstract interface class AlertMonitor {
  /// Bắt đầu nghe (gọi một lần lúc mở app; gọi lại không làm gì).
  void start();

  /// Cảnh báo vừa tạo (đã lưu) – để hiện toast trong app.
  Stream<Alert> watchRaised();
}
