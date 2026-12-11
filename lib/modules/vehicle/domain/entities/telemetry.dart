import 'package:freezed_annotation/freezed_annotation.dart';

part 'telemetry.freezed.dart';

/// Một lần đọc số liệu xe. Các trường tương ứng PID OBD-II (SAE J1979):
/// 0x0D tốc độ, 0x0C vòng tua, 0x2F mức nhiên liệu, 0x05 nhiệt độ nước làm mát.
///
/// freezed: có field `List` cần so sánh theo nội dung; freezed còn bọc
/// [dtcCodes] thành list không sửa được.
@freezed
abstract class Telemetry with _$Telemetry {
  const factory Telemetry({
    // Số đo `null` = xe không hỗ trợ PID đó / chưa đọc được (BLE). UI hiện "–".
    required double? speedKmh,
    required int? rpm,

    /// 0–100.
    required double? fuelPercent,
    required double? coolantC,

    /// Mã lỗi động cơ (SAE J2012), vd `P0301`. Rỗng = không có lỗi.
    required List<String> dtcCodes,
    required DateTime readAt,
  }) = _Telemetry;

  const Telemetry._();

  bool get hasFaults => dtcCodes.isNotEmpty;
}
