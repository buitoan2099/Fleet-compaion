import 'package:fleet_companion/modules/alert/domain/entities/alert.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';

/// Phát hiện cảnh báo từ telemetry, Dart thuần (không I/O) → test bằng dữ
/// liệu giả. Giữ trạng thái giữa các lần đọc; tạo mới mỗi lần kết nối xe.
///
/// Chỉ phát hiện **cạnh lên** (lỗi mới xuất hiện, nhiên liệu vừa xuống dưới
/// ngưỡng) – telemetry 5 Hz mà cảnh báo theo mức thì mỗi giây 5 cảnh báo.
/// Lặp qua lần kết nối / mở app lại do repository chặn bằng [repeatAfter].
class AlertDetector {
  AlertDetector();

  /// Dưới mức này (%) → cảnh báo nhiên liệu thấp.
  static const lowFuelPercent = 15.0;

  /// Phải lên lại mức này (%) mới cảnh báo lần sau – trễ (hysteresis) để
  /// số đọc dao động quanh 15 % (xe nghiêng, sóng xăng) không báo liên tục.
  static const lowFuelRearmPercent = 20.0;

  /// Cùng khoá trong khoảng này → không tạo cảnh báo mới (bản prod).
  static const repeatAfter = Duration(minutes: 30);

  /// Bản dev: ngắn để thử lại cảnh báo (ngắt / kết nối lại simulator) mà
  /// không phải chờ nửa tiếng.
  static const repeatAfterDev = Duration(minutes: 1);

  /// Tên DI của khoảng chặn trùng đang dùng (app chọn theo flavor).
  static const repeatAfterName = 'alertRepeatAfter';

  var _activeCodes = <String>{};
  var _fuelArmed = true;

  List<AlertDraft> check(Telemetry t, {String? tripId}) {
    final drafts = <AlertDraft>[];

    // Mã mới so với lần đọc trước; mã biến mất rồi xuất hiện lại → báo lại.
    final codes = t.dtcCodes.toSet();
    for (final code in codes.difference(_activeCodes)) {
      drafts.add(
        AlertDraft(
          type: AlertType.dtc,
          key: 'dtc:$code',
          occurredAt: t.readAt,
          tripId: tripId,
          code: code,
          speedKmh: t.speedKmh,
        ),
      );
    }
    _activeCodes = codes;

    // Xe không báo nhiên liệu (BLE thiếu PID 2F) → bỏ qua, giữ trạng thái.
    final fuel = t.fuelPercent;
    if (fuel == null) return drafts;
    if (_fuelArmed && fuel < lowFuelPercent) {
      _fuelArmed = false;
      drafts.add(
        AlertDraft(
          type: AlertType.lowFuel,
          key: 'lowFuel',
          occurredAt: t.readAt,
          tripId: tripId,
          fuelPercent: fuel,
          speedKmh: t.speedKmh,
        ),
      );
    } else if (!_fuelArmed && fuel >= lowFuelRearmPercent) {
      _fuelArmed = true;
    }
    return drafts;
  }

  /// Quãng đường ước tính còn đi được (km) với [fuelPercent] – giả định bình
  /// 50 L, 8 L/100 km (simulator không có dữ liệu tiêu hao thật).
  static int rangeKm(double fuelPercent) =>
      (fuelPercent * 50 / 100 / 8 * 100).round();
}
