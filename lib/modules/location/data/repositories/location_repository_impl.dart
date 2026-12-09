import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/location/data/mappers/location_mappers.dart';
import 'package:fleet_companion/modules/location/domain/entities/location_permission.dart';
import 'package:fleet_companion/modules/location/domain/repositories/location_repository.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

/// Quyền vị trí qua plugin `vehicle_link` (tự viết native, không dùng
/// permission_handler – cần phân biệt "từ chối hẳn", Precise, GPS tắt).
@LazySingleton(as: LocationRepository)
class LocationRepositoryImpl implements LocationRepository {
  LocationRepositoryImpl(this._client);

  final link.VehicleLinkClient _client;

  @override
  Future<Result<LocationPermission>> check() => guardNative(
    () async => (await _client.checkLocationPermission()).toEntity(),
  );

  @override
  Future<Result<LocationPermission>> request({required bool background}) =>
      guardNative(
        () async =>
            (await _client.requestLocationPermission(background: background))
                .toEntity(),
      );

  @override
  Future<Result<Unit>> openAppSettings() => guardNative(() async {
    await _client.openAppSettings();
    return unit;
  });
}
