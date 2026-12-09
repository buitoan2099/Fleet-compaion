import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final (code, matcher) in [
    ('NOT_CONNECTED', isA<NotConnectedFailure>()),
    ('NOT_SUPPORTED', isA<NotSupportedFailure>()),
    ('PERMISSION_DENIED', isA<PermissionFailure>()),
    ('GPS_OFF', isA<LocationServiceOffFailure>()),
    ('TRIP_ACTIVE', isA<TripActiveFailure>()),
    ('START_FAILED', isA<NativeFailure>()),
    ('REQUEST_IN_PROGRESS', isA<NativeFailure>()),
  ]) {
    test('$code → ${matcher.runtimeType}', () {
      expect(failureFromPlatform(PlatformException(code: code)), matcher);
    });
  }
}
