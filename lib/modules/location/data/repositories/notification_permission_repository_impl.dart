import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/location/data/mappers/location_mappers.dart';
import 'package:fleet_companion/modules/location/domain/entities/notification_access.dart';
import 'package:fleet_companion/modules/location/domain/repositories/notification_permission_repository.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

/// Quyền thông báo qua plugin `vehicle_link` (native, cùng cách quyền vị trí).
@LazySingleton(as: NotificationPermissionRepository)
class NotificationPermissionRepositoryImpl
    implements NotificationPermissionRepository {
  NotificationPermissionRepositoryImpl(this._client);

  final link.VehicleLinkClient _client;

  /// Cả hai nền tảng (từ 10/12): Android – thông báo foreground service; iOS –
  /// thông báo "bị gián đoạn" / "đang ghi" khi không có Live Activity.
  @override
  bool get neededForTripRecording => true;

  @override
  Future<Result<NotificationAccess>> check() => guardNative(
    () async => (await _client.checkNotificationPermission()).toEntity(),
  );

  @override
  Future<Result<NotificationAccess>> request() => guardNative(
    () async => (await _client.requestNotificationPermission()).toEntity(),
  );
}
