import 'package:fleet_companion/modules/alert/alert.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final t0 = DateTime.utc(2026, 12, 11, 9);

  Telemetry reading({
    List<String> codes = const [],
    double fuel = 50,
    int second = 0,
  }) => Telemetry(
    speedKmh: 42,
    rpm: 1800,
    fuelPercent: fuel,
    coolantC: 88,
    dtcCodes: codes,
    readAt: t0.add(Duration(seconds: second)),
  );

  test('mã lỗi mới → một cảnh báo; còn nguyên ở lần đọc sau → không báo', () {
    final d = AlertDetector();

    final first = d.check(reading(codes: ['P0301']), tripId: 't1');
    expect(first, [
      AlertDraft(
        type: AlertType.dtc,
        key: 'dtc:P0301',
        occurredAt: t0,
        tripId: 't1',
        code: 'P0301',
        speedKmh: 42,
      ),
    ]);
    expect(d.check(reading(codes: ['P0301'], second: 1)), isEmpty);
  });

  test(
    'mã biến mất rồi xuất hiện lại → báo lại; thêm mã thứ hai → chỉ báo mã mới',
    () {
      final d = AlertDetector()..check(reading(codes: ['P0301']));

      expect(d.check(reading(second: 1)), isEmpty);
      expect(d.check(reading(codes: ['P0301'], second: 2)).map((a) => a.code), [
        'P0301',
      ]);
      expect(
        d
            .check(reading(codes: ['P0301', 'P0171'], second: 3))
            .map((a) => a.code),
        ['P0171'],
      );
    },
  );

  test(
    'nhiên liệu: báo khi xuống dưới 15 %, chỉ báo lại sau khi lên ≥ 20 %',
    () {
      final d = AlertDetector();

      expect(d.check(reading(fuel: 16)), isEmpty);
      final low = d.check(reading(fuel: 14.6, second: 1));
      expect(low.single.type, AlertType.lowFuel);
      expect(low.single.key, 'lowFuel');
      expect(low.single.fuelPercent, 14.6);

      // Dao động quanh ngưỡng không báo thêm.
      expect(d.check(reading(fuel: 15.5, second: 2)), isEmpty);
      expect(d.check(reading(fuel: 14, second: 3)), isEmpty);

      // Đổ xăng rồi lại cạn → báo lần nữa.
      expect(d.check(reading(fuel: 60, second: 4)), isEmpty);
      expect(d.check(reading(fuel: 12, second: 5)), hasLength(1));
    },
  );

  test('vừa kết nối mà nhiên liệu đã thấp → báo ngay', () {
    expect(AlertDetector().check(reading(fuel: 9)), hasLength(1));
  });

  test('xe không báo nhiên liệu → không cảnh báo, mã lỗi vẫn được xét', () {
    final d = AlertDetector();
    final t = Telemetry(
      speedKmh: null,
      rpm: null,
      fuelPercent: null,
      coolantC: null,
      dtcCodes: const ['P0301'],
      readAt: t0,
    );
    expect(d.check(t).map((a) => a.type), [AlertType.dtc]);
    // Sau đó có số mà đã thấp → vẫn báo (trạng thái không bị đổi bởi null).
    expect(d.check(reading(fuel: 9, codes: ['P0301'])), hasLength(1));
  });

  test('quãng đường ước tính: bình 50 L, 8 L/100 km', () {
    expect(AlertDetector.rangeKm(16), 100);
    expect(AlertDetector.rangeKm(0), 0);
  });
}
