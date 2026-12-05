import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth/local_auth.dart';

void main() {
  group('failureFromLocalAuth', () {
    test('huỷ / hết giờ / đang quét / chọn dùng mật khẩu → CancelledFailure (UI không báo lỗi)', () {
      for (final code in [
        LocalAuthExceptionCode.userCanceled,
        LocalAuthExceptionCode.systemCanceled,
        LocalAuthExceptionCode.timeout,
        LocalAuthExceptionCode.authInProgress,
        LocalAuthExceptionCode.userRequestedFallback,
      ]) {
        expect(
          failureFromLocalAuth(code),
          isA<CancelledFailure>(),
          reason: '$code',
        );
      }
    });

    final cases = {
      LocalAuthExceptionCode.noBiometricsEnrolled:
          BiometricFailureReason.notEnrolled,
      LocalAuthExceptionCode.noCredentialsSet:
          BiometricFailureReason.notEnrolled,
      LocalAuthExceptionCode.temporaryLockout: BiometricFailureReason.lockedOut,
      LocalAuthExceptionCode.biometricLockout: BiometricFailureReason.lockedOut,
      LocalAuthExceptionCode.noBiometricHardware:
          BiometricFailureReason.unavailable,
      LocalAuthExceptionCode.biometricHardwareTemporarilyUnavailable:
          BiometricFailureReason.unavailable,
      LocalAuthExceptionCode.uiUnavailable: BiometricFailureReason.unavailable,
      LocalAuthExceptionCode.deviceError: BiometricFailureReason.unavailable,
      LocalAuthExceptionCode.unknownError: BiometricFailureReason.unavailable,
    };
    for (final MapEntry(key: code, value: reason) in cases.entries) {
      test('$code → BiometricFailure($reason)', () {
        expect(
          failureFromLocalAuth(code),
          isA<BiometricFailure>().having((f) => f.reason, 'reason', reason),
        );
      });
    }
  });

  group('guardBiometric', () {
    test('thành công → Ok', () async {
      expect(await guardBiometric(() async => true), const Ok(true));
    });

    test('LocalAuthException → Failure theo mã', () async {
      final r = await guardBiometric<bool>(
        () async => throw const LocalAuthException(
          code: LocalAuthExceptionCode.biometricLockout,
        ),
      );
      expect(r.failureOrNull, isA<BiometricFailure>());
    });

    test('PlatformException lọt ra từ plugin → NativeFailure', () async {
      final r = await guardBiometric<bool>(
        () async => throw PlatformException(code: 'boom'),
      );
      expect(r.failureOrNull, isA<NativeFailure>());
    });
  });
}
