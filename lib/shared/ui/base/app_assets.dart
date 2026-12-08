/// Đường dẫn asset dùng chung. Không gõ chuỗi 'assets/...' rải rác trong code.
abstract final class AppFonts {
  /// Khai báo trong pubspec.yaml (400, 500, 600, 700, 800).
  static const family = 'BeVietnamPro';
}

abstract final class AppIcons {
  static const _p = 'assets/icons';

  static const alertCircle = '$_p/alert_circle.svg';
  static const alertTriangle = '$_p/alert_triangle.svg';
  static const bell = '$_p/bell.svg';
  static const bluetooth = '$_p/bluetooth.svg';
  static const camera = '$_p/camera.svg';
  static const car = '$_p/car.svg';
  static const check = '$_p/check.svg';
  static const chevronLeft = '$_p/chevron_left.svg';
  static const chevronRight = '$_p/chevron_right.svg';
  static const clock = '$_p/clock.svg';
  static const close = '$_p/close.svg';
  static const cloudOff = '$_p/cloud_off.svg';
  static const eye = '$_p/eye.svg';
  static const eyeOff = '$_p/eye_off.svg';
  static const faceId = '$_p/face_id.svg';
  static const fingerprint = '$_p/fingerprint.svg';
  static const fuel = '$_p/fuel.svg';
  static const gauge = '$_p/gauge.svg';
  static const geofence = '$_p/geofence.svg';
  static const harshBrake = '$_p/harsh_brake.svg';
  static const hash = '$_p/hash.svg';
  static const language = '$_p/language.svg';
  static const locationPin = '$_p/location_pin.svg';
  static const lock = '$_p/lock.svg';
  static const logout = '$_p/logout.svg';
  static const navigation = '$_p/navigation.svg';
  static const obdDevice = '$_p/obd_device.svg';
  static const pause = '$_p/pause.svg';
  static const phone = '$_p/phone.svg';
  static const play = '$_p/play.svg';
  static const route = '$_p/route.svg';
  static const settings = '$_p/settings.svg';
  static const shieldCheck = '$_p/shield_check.svg';
  static const stop = '$_p/stop.svg';
  static const sync = '$_p/sync.svg';
  static const theme = '$_p/theme.svg';
  static const thermometer = '$_p/thermometer.svg';
  static const trash = '$_p/trash.svg';
  static const upload = '$_p/upload.svg';
  static const video = '$_p/video.svg';
}

abstract final class AppImages {
  static const logo = 'assets/images/logo.svg';
  static const appIcon = 'assets/images/app_icon.png';

  /// Cùng ảnh với splash native (`flutter_native_splash` trong pubspec).
  static const splashLogo = 'assets/images/splash_logo.png';
}

abstract final class AppIllustrations {
  static const _p = 'assets/illustrations';

  static const emptyTrips = '$_p/empty_trips.svg';
  static const locationPermission = '$_p/location_permission.svg';
  static const noAlerts = '$_p/no_alerts.svg';
  static const vehicleConnect = '$_p/vehicle_connect.svg';
}
