import 'package:fleet_companion/features/dashboard/widgets/telemetry_tones.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('fuelTone – mốc 10 / 30 / 60 (tính cả mốc vào mức thấp hơn)', () {
    final cases = {
      0.0: Tone.error,
      10.0: Tone.error,
      10.1: Tone.warning,
      30.0: Tone.warning,
      30.1: Tone.primary,
      60.0: Tone.primary,
      60.1: Tone.success,
      100.0: Tone.success,
    };
    for (final MapEntry(key: percent, value: tone) in cases.entries) {
      test('$percent % → ${tone.name}', () {
        expect(fuelTone(percent), tone);
      });
    }
  });

  group('coolantTone – mốc 70 / 100 / 105', () {
    final cases = {
      20.0: Tone.primary,
      69.9: Tone.primary,
      70.0: Tone.success,
      92.0: Tone.success, // simulator dừng ở 92 → bình thường
      99.9: Tone.success,
      100.0: Tone.warning,
      104.9: Tone.warning,
      105.0: Tone.error,
    };
    for (final MapEntry(key: celsius, value: tone) in cases.entries) {
      test('$celsius °C → ${tone.name}', () {
        expect(coolantTone(celsius), tone);
      });
    }
  });
}
