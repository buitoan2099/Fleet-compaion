import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/location/domain/entities/location_permission.dart';

/// Quyền vị trí. Mọi lỗi trả về [Err], không ném exception.
abstract interface class LocationRepository {
  Future<Result<LocationPermission>> check();

  /// [background] = false: xin "khi dùng app". true: xin "luôn cho phép" – phải
  /// đã có whenInUse; Android 11+ mở trang Cài đặt, iOS có thể không hiện hộp thoại.
  Future<Result<LocationPermission>> request({required bool background});

  Future<Result<Unit>> openAppSettings();
}
