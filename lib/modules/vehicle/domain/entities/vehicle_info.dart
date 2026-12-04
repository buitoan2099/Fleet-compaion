import 'package:freezed_annotation/freezed_annotation.dart';

part 'vehicle_info.freezed.dart';

/// Thông tin cố định của xe đang kết nối.
///
/// freezed: thêm field không sợ quên cập nhật `==` / `hashCode`.
@freezed
abstract class VehicleInfo with _$VehicleInfo {
  const factory VehicleInfo({
    /// Số khung 17 ký tự (ISO 3779).
    required String vin,
    required String model,
    required String plate,

    /// Dung tích bình nhiên liệu (lít).
    required double fuelCapacityL,
  }) = _VehicleInfo;
}
