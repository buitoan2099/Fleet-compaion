import 'package:fleet_companion/core/validation/phone_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('đúng: 10 số, bắt đầu bằng 0', () {
    expect(PhoneValidator.isValid('0901234567'), isTrue);
  });

  test('sai: thiếu số, thừa số, không bắt đầu bằng 0, có ký tự lạ', () {
    for (final v in [
      '',
      '090123456',
      '09012345678',
      '9901234567',
      '090 123 4567',
      '+84901234567',
    ]) {
      expect(PhoneValidator.isValid(v), isFalse, reason: v);
    }
  });
}
