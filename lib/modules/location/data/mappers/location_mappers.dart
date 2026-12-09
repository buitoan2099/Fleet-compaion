import 'package:fleet_companion/modules/location/domain/entities/location_permission.dart';
import 'package:fleet_companion/modules/location/domain/entities/notification_access.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

/// Kiểu của plugin (Pigeon) → entity domain. Chỉ lớp data dùng.
extension LocationPermissionMapper on link.LocationPermissionStatus {
  LocationPermission toEntity() => LocationPermission(
    access: switch (access) {
      link.LocationAccess.denied => LocationAccess.denied,
      link.LocationAccess.deniedForever => LocationAccess.deniedForever,
      link.LocationAccess.whenInUse => LocationAccess.whenInUse,
      link.LocationAccess.always => LocationAccess.always,
    },
    precise: precise,
    serviceEnabled: serviceEnable,
  );
}

extension NotificationAccessMapper on link.NotificationAccess {
  NotificationAccess toEntity() => switch (this) {
    link.NotificationAccess.granted => NotificationAccess.granted,
    link.NotificationAccess.denied => NotificationAccess.denied,
    link.NotificationAccess.deniedForever => NotificationAccess.deniedForever,
  };
}
