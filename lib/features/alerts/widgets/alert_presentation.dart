import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/modules/alert/alert.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';

/// Icon, tone, chữ của một cảnh báo (design spec · AlertTile) – dùng chung
/// cho tile, toast, màn chi tiết.
extension AlertPresentation on Alert {
  String get icon => switch (type) {
    AlertType.harshBraking => AppIcons.harshBrake,
    AlertType.geofence => AppIcons.geofence,
    AlertType.dtc => AppIcons.obdDevice,
    AlertType.lowFuel => AppIcons.fuel,
  };

  Tone get tone => switch (type) {
    AlertType.harshBraking => Tone.error,
    AlertType.geofence => Tone.warning,
    AlertType.dtc => Tone.primary,
    AlertType.lowFuel => Tone.neutral,
  };

  String title(AppLocalizations lang) => switch (type) {
    AlertType.harshBraking => lang.harshBraking,
    AlertType.geofence => lang.alertLeftZone,
    AlertType.dtc => lang.alertFaultCode(code ?? ''),
    AlertType.lowFuel => lang.alertLowFuel,
  };

  /// Một dòng mô tả; `null` khi không có dữ liệu để nói thêm.
  String? description(AppLocalizations lang) {
    final fuel = fuelPercent;
    final speed = speedKmh;
    return switch (type) {
      AlertType.dtc => lang.alertDtcDescription(code ?? ''),
      AlertType.lowFuel when fuel != null => lang.alertLowFuelDetail(
        fuel.round(),
        AlertDetector.rangeKm(fuel),
      ),
      AlertType.harshBraking ||
      AlertType.geofence when speed != null => lang.speedKmh(speed.round()),
      _ => null,
    };
  }
}
