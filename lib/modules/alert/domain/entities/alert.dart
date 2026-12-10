import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert.freezed.dart';

/// Nhóm lọc ở màn Cảnh báo (Lái xe / Vùng / Xe).
enum AlertCategory { driving, zone, vehicle }

/// Loại cảnh báo – tên enum là giá trị lưu DB. Hiện app chỉ tự sinh [dtc] và
/// [lowFuel]; [harshBraking], [geofence] để sẵn cho nguồn sau (FCM, vùng).
enum AlertType {
  harshBraking(AlertCategory.driving),
  geofence(AlertCategory.zone),
  dtc(AlertCategory.vehicle),
  lowFuel(AlertCategory.vehicle);

  AlertType(this.category);

  final AlertCategory category;
}

/// Một cảnh báo đã lưu trên máy.
@freezed
abstract class Alert with _$Alert {
  const factory Alert({
    required String id,
    required AlertType type,
    required DateTime occurredAt,
    @Default(false) bool read,

    /// Người dùng bấm "Đã xử lý" lúc nào; `null` = chưa.
    DateTime? handledAt,

    /// Chuyến đang ghi lúc phát hiện (để vẽ đoạn lộ trình quanh thời điểm).
    String? tripId,

    /// Sự cố đã ghi nhận từ cảnh báo này (màn 12).
    String? incidentId,

    /// Mã lỗi (SAE J2012) với [AlertType.dtc].
    String? code,
    double? fuelPercent,
    double? speedKmh,
  }) = _Alert;
}

/// Cảnh báo bộ phát hiện muốn tạo – repository gán id, bỏ nếu trùng [key]
/// trong khoảng thời gian chống lặp.
@freezed
abstract class AlertDraft with _$AlertDraft {
  const factory AlertDraft({
    required AlertType type,

    /// Khoá chống lặp: cùng khoá trong cửa sổ chống lặp → không tạo thêm
    /// (vd `dtc:P0301`, `lowFuel`).
    required String key,
    required DateTime occurredAt,
    String? tripId,
    String? code,
    double? fuelPercent,
    double? speedKmh,
  }) = _AlertDraft;
}
