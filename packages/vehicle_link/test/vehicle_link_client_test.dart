import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vehicle_link/src/vehicle_link_api.g.dart';
import 'package:vehicle_link/src/vehicle_link_client.dart';

/// HostApi giả: thay cho native thật (Kotlin/Swift) khi chạy `flutter test`.
/// Đưa vào qua constructor `VehicleLinkClient(hostApi: ...)`.
class _MockHostApi extends Mock implements VehicleLinkHostApi {}

VehicleInfo _fakeInfo() => VehicleInfo(
      vin: 'MHFXW42G8M4000001',
      model: 'Toyota Vios',
      plate: '51H-123.45',
      fuelCapacityL: 42,
    );

TelemetrySnapshot _fakeTelemetry() => TelemetrySnapshot(
      speedKmh: 55.5,
      rpm: 2576,
      fuelPercent: 61,
      coolantC: 90,
      dtcCodes: ['P0301'],
      timestampMs: 1700000000000,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockHostApi host;
  late VehicleLinkClient client;

  setUpAll(() {
    // mocktail cần giá trị mặc định cho kiểu enum khi dùng any()
    registerFallbackValue(SourceType.simulator);
    registerFallbackValue(DrivingScenario.city);
  });

  setUp(() {
    host = _MockHostApi();
    client = VehicleLinkClient(hostApi: host);
  });

  tearDown(() => client.dispose());

  // ---------------------------------------------------------------------------
  group('Dart → native (HostApi)', () {
    test('connect() mặc định: simulator + city', () async {
      when(() => host.connect(any(), any())).thenAnswer((_) async {});

      await client.connect();

      verify(() => host.connect(SourceType.simulator, DrivingScenario.city)).called(1);
    });

    test('connect() chuyển đúng tham số xuống native', () async {
      when(() => host.connect(any(), any())).thenAnswer((_) async {});

      await client.connect(source: SourceType.ble, scenario: DrivingScenario.incident);

      verify(() => host.connect(SourceType.ble, DrivingScenario.incident)).called(1);
      verifyNoMoreInteractions(host);
    });

    test('disconnect() gọi xuống native', () async {
      when(() => host.disconnect()).thenAnswer((_) async {});

      await client.disconnect();

      verify(() => host.disconnect()).called(1);
    });

    test('isConnected() trả đúng giá trị native', () async {
      when(() => host.isConnected()).thenAnswer((_) async => true);

      expect(await client.isConnected(), isTrue);
    });

    test('getVehicleInfo() trả đúng dữ liệu native', () async {
      when(() => host.getVehicleInfo()).thenAnswer((_) async => _fakeInfo());

      final info = await client.getVehicleInfo();

      expect(info.vin, 'MHFXW42G8M4000001');
      expect(info.vin.length, 17);
      expect(info.fuelCapacityL, 42);
    });

    test('readTelemetry() trả đúng dữ liệu native', () async {
      when(() => host.readTelemetry()).thenAnswer((_) async => _fakeTelemetry());

      final t = await client.readTelemetry();

      expect(t.speedKmh, 55.5);
      expect(t.rpm, 2576);
      expect(t.dtcCodes, ['P0301']);
    });
  });

  // ---------------------------------------------------------------------------
  group('Lỗi từ native', () {
    test('NOT_CONNECTED được ném nguyên vẹn lên tầng trên', () async {
      // thenAnswer + async throw: lỗi nằm TRONG Future, giống hàm Pigeon thật.
      // thenThrow ném đồng bộ ngay khi gọi → test vỡ trước khi expectLater kịp bắt.
      when(() => host.readTelemetry()).thenAnswer(
        (_) async => throw PlatformException(code: 'NOT_CONNECTED', message: 'Chưa kết nối xe'),
      );

      await expectLater(
        client.readTelemetry(),
        throwsA(isA<PlatformException>().having((e) => e.code, 'code', 'NOT_CONNECTED')),
      );
    });

    test('NOT_SUPPORTED khi connect BLE', () async {
      when(() => host.connect(any(), any())).thenAnswer(
        (_) async => throw PlatformException(code: 'NOT_SUPPORTED', message: 'BLE chưa hỗ trợ'),
      );

      await expectLater(
        client.connect(source: SourceType.ble),
        throwsA(isA<PlatformException>().having((e) => e.code, 'code', 'NOT_SUPPORTED')),
      );
    });
  });

  // ---------------------------------------------------------------------------
  group('native → Dart (FlutterApi)', () {
    test('onConnectionChanged → stream phát sự kiện đúng thứ tự', () async {
      final events = <ConnectionEvent>[];
      final sub = client.connectionChanges.listen(events.add);

      client
        ..onConnectionChanged(true, null)
        ..onConnectionChanged(false, 'user');
      await pumpEventQueue();

      expect(events.map((e) => e.connected), [true, false]);
      expect(events.first.reason, isNull);
      expect(events.last.reason, 'user');
      await sub.cancel();
    });

    test('broadcast: nhiều nơi cùng nghe đều nhận được', () async {
      final a = <bool>[];
      final b = <bool>[];
      final subA = client.connectionChanges.listen((e) => a.add(e.connected));
      final subB = client.connectionChanges.listen((e) => b.add(e.connected));

      client.onConnectionChanged(true, null);
      await pumpEventQueue();

      expect(a, [true]);
      expect(b, [true]);
      await subA.cancel();
      await subB.cancel();
    });

    test('tin nhắn thật từ native (qua channel) đến được client', () async {
      // Constructor đã gọi VehicleLinkFlutterApi.setUp(this) → giả lập native gửi tin nhắn.
      final events = <ConnectionEvent>[];
      final sub = client.connectionChanges.listen(events.add);

      await _sendFromNative(true, null);
      await pumpEventQueue();

      expect(events, hasLength(1));
      expect(events.single.connected, isTrue);
      await sub.cancel();
    });

    test('sau dispose() không còn nhận tin nhắn từ native', () async {
      client.dispose(); // setUp(null) → gỡ handler
      // Không còn handler: tin nhắn bị engine giữ lại, native không nhận được reply.

      final reply = await _sendFromNative(true, null);

      expect(reply, isNull, reason: 'Không còn handler nào → native nhận reply null');
    });
  });
  // ---------------------------------------------------------------------------
  group('native -> Dart (EventChannel telemetry)', (){
    test('telemetry gọi openTelemetry đúng một lần dù đọc nhiều lần', (){
      var opened = 0;
      final client = VehicleLinkClient(
        hostApi: host,
        openTelemetry: (){
          opened++;
          return const Stream.empty();
        }
      );
      client.telemetry;
      client.telemetry;
      expect(opened, 1);
    });

    test('phát lại đúng snapshot từ nguồn', () async {
      final source = StreamController<TelemetrySnapshot>.broadcast();
      final client = VehicleLinkClient(hostApi: host, openTelemetry: () => source.stream);
      final snap = TelemetrySnapshot(speedKmh: 42, rpm: 2100, fuelPercent: 61,
          coolantC: 90, dtcCodes: const [], timestampMs: 1);
      final got = client.telemetry.first;
      source.add(snap);
      expect(await got, snap);
    });
  });
}

/// Giả lập Kotlin/Swift gọi `flutterApi.onConnectionChanged(...)`:
/// mã hoá tham số bằng codec của Pigeon rồi đẩy vào kênh như native thật.
Future<ByteData?> _sendFromNative(bool connected, String? reason) async {
  const channel = 'dev.flutter.pigeon.vehicle_link.VehicleLinkFlutterApi.onConnectionChanged';
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  ByteData? reply;
  await messenger.handlePlatformMessage(
    channel,
    VehicleLinkFlutterApi.pigeonChannelCodec.encodeMessage(<Object?>[connected, reason]),
    (data) => reply = data,
  );
  return reply;
}
