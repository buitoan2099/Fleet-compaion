import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'vehicle_link',
    dartOut: 'lib/src/vehicle_link_api.g.dart',
    dartOptions: DartOptions(),
    kotlinOut:
        'android/src/main/kotlin/com/demo/vehicle_link/VehicleLinkApi.g.kt',
    kotlinOptions: KotlinOptions(package: 'com.demo.vehicle_link'),
    swiftOut: 'ios/vehicle_link/Sources/vehicle_link/VehicleLinkApi.g.swift',
    swiftOptions: SwiftOptions(),
  ),
)
// ---------- Kiểu dữ liệu ----------
/// Nguồn dữ liệu xe.
enum SourceType {
  /// Bộ giả lập viết bằng Kotlin/Swift – chạy được trên simulator, không cần phần cứng.
  simulator,

  /// Thiết bị OBD-II qua Bluetooth Low Energy.
  ble,
}

/// Kịch bản lái của simulator – quyết định dải tốc độ và sự cố sinh ra.
enum DrivingScenario {
  /// Nội thành: 0–60 km/h, tăng giảm liên tục như dừng đèn đỏ.
  city,

  /// Cao tốc: 80–110 km/h, khá đều.
  highway,

  /// Có sự cố: tốc độ dao động mạnh, sau ~20 giây phát sinh mã lỗi P0301.
  incident,
}

/// Thông tin cố định của xe, đọc một lần sau khi kết nối.
class VehicleInfo {
  VehicleInfo({
    required this.vin,
    required this.model,
    required this.plate,
    required this.fuelCapacityL,
  });

  /// Số khung (Vehicle Identification Number) – 17 ký tự, duy nhất cho mỗi xe.
  /// Ví dụ: `MHFXW42G8M4000001`.
  String vin;

  /// Hãng + dòng xe hiển thị cho người dùng. Ví dụ: `Toyota Vios`.
  String model;

  /// Biển số xe. Ví dụ: `51H-123.45`.
  String plate;

  /// Dung tích bình nhiên liệu, đơn vị **lít**.
  /// Dùng để đổi % nhiên liệu ra số lít / số km còn đi được.
  double fuelCapacityL;
}

/// Một lần đọc số liệu xe tại một thời điểm.
class TelemetrySnapshot {
  TelemetrySnapshot({
    required this.speedKmh,
    required this.rpm,
    required this.fuelPercent,
    required this.coolantC,
    required this.dtcCodes,
    required this.timestampMs,
  });

  /// Tốc độ hiện tại, đơn vị **km/h**. Luôn ≥ 0.
  double speedKmh;

  /// Vòng tua động cơ, đơn vị **vòng/phút (rpm)**. Xe đứng yên nổ máy ≈ 800.
  int rpm;

  /// Nhiên liệu còn lại, tính bằng **%** dung tích bình (0–100).
  double fuelPercent;

  /// Nhiệt độ nước làm mát động cơ, đơn vị **°C**.
  /// Bình thường 85–95; từ 105 trở lên là quá nóng.
  double coolantC;

  /// Mã lỗi động cơ (DTC – Diagnostic Trouble Code) theo chuẩn OBD-II,
  /// ví dụ `P0301` = bỏ máy xi-lanh 1. Danh sách rỗng = không có lỗi.
  List<String> dtcCodes;

  /// Thời điểm đọc
  int timestampMs;
}

// ---------- Dart gọi xuống native ----------

@HostApi()
abstract class VehicleLinkHostApi {
  @async
  void connect(SourceType source, DrivingScenario scenario);

  void disconnect();

  bool isConnected();

  ///lay thong tin phuong tien. Loi 'NOT_CONNECTED' neu chua ket noi
  @async
  VehicleInfo getVehicleInfo();

  ///doc so lieu
  @async
  TelemetrySnapshot readTelemetry();

  /// Chu kỳ telemetry (ms). Native kẹp vào [100, 2000]; đang tick thì đổi ngay.
  void setTelemetryPeriod(int periodMs);
}

@FlutterApi()
abstract class VehicleLinkFlutterApi {
  ///Bao trang thai ket noi thay doi
  void onConnectionChanged(bool connected, String? reason);
}

@EventChannelApi()
abstract class VehicleLinkEventApi {
  TelemetrySnapshot streamTelemetry();
}
