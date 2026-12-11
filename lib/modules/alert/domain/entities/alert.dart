import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert.freezed.dart';

/// Loại cảnh báo – tên enum là giá trị lưu DB (dòng có tên lạ bị bỏ qua khi
/// đọc).
enum AlertType { dtc, lowFuel }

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

    /// Sự cố đã ghi nhận từ cảnh báo này (màn Ghi nhận sự cố).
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
