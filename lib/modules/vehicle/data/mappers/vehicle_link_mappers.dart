import 'package:fleet_companion/modules/vehicle/domain/entities/connection_status.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/telemetry.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_enums.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_info.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

/// Đổi kiểu của plugin (sinh bởi Pigeon) ↔ entity domain.
/// Chỉ lớp data dùng; domain và UI không biết kiểu của plugin.

extension VehicleInfoMapper on link.VehicleInfo {
  VehicleInfo toEntity() => VehicleInfo(
    vin: vin,
    model: model,
    plate: plate,
    fuelCapacityL: fuelCapacityL,
  );
}

extension TelemetryMapper on link.TelemetrySnapshot {
  Telemetry toEntity() => Telemetry(
    speedKmh: speedKmh,
    rpm: rpm,
    fuelPercent: fuelPercent,
    coolantC: coolantC,
    dtcCodes: List.unmodifiable(dtcCodes),
    readAt: DateTime.fromMillisecondsSinceEpoch(timestampMs),
  );
}

extension ConnectionEventMapper on link.ConnectionEvent {
  ConnectionStatus toEntity() =>
      ConnectionStatus(connected: connected, reason: reason);
}

extension VehicleSourceTypeMapper on VehicleSourceType {
  link.SourceType toLink() => switch (this) {
    VehicleSourceType.simulator => link.SourceType.simulator,
    VehicleSourceType.ble => link.SourceType.ble,
  };
}

extension DrivingScenarioMapper on DrivingScenario {
  link.DrivingScenario toLink() => switch (this) {
    DrivingScenario.city => link.DrivingScenario.city,
    DrivingScenario.highway => link.DrivingScenario.highway,
    DrivingScenario.incident => link.DrivingScenario.incident,
  };
}
