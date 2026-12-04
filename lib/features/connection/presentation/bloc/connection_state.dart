import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'connection_state.freezed.dart';

/// Tên `ConnectionScreenState` (không phải `ConnectionState`): Flutter đã có
/// enum `ConnectionState` (FutureBuilder) – trùng tên → lỗi "ambiguous import".
@freezed
abstract class ConnectionScreenState with _$ConnectionScreenState {
  const factory ConnectionScreenState({
    /// Lựa chọn trên màn (chỉ đổi được khi chưa kết nối).
    @Default(VehicleSourceType.simulator) VehicleSourceType source,
    @Default(DrivingScenario.city) DrivingScenario scenario,

    /// Trạng thái thật – lấy từ repository, không tự đặt.
    @Default(VehicleConnection.disconnected()) VehicleConnection connection,
  }) = _ConnectionScreenState;
}
