import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/location/data/repositories/location_repository_impl.dart';
import 'package:fleet_companion/modules/location/location.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

class _MockClient extends Mock implements link.VehicleLinkClient;

link.LocationPermissionStatus _status(
  link.LocationAccess access, {
  bool precise = true,
  bool service = true,
}) => link.LocationPermissionStatus(
  access: access,
  precise: precise,
  serviceEnable: service,
);

void main() {
  late _MockClient client;
  late LocationRepositoryImpl repo;

  setUp(() {
    client = _MockClient();
    repo = LocationRepositoryImpl(client);
  });

  group('check', () {
    for (final (native, expected) in [
      (link.LocationAccess.denied, LocationAccess.denied),
      (link.LocationAccess.deniedForever, LocationAccess.deniedForever),
      (link.LocationAccess.whenInUse, LocationAccess.whenInUse),
      (link.LocationAccess.always, LocationAccess.always),
    ]) {
      test('$native → $expected', () async {
        when(() => client.checkLocationPermission())
            .thenAnswer((_) async => _status(native));

        final result = await repo.check();

        expect(
          result,
          isA<Ok<LocationPermission>>().having(
            (r) => r.value.access,
            'access',
            expected,
          ),
        );
      });
    }

    test('giữ precise và serviceEnabled', () async {
      when(() => client.checkLocationPermission()).thenAnswer(
        (_) async => _status(
          link.LocationAccess.whenInUse,
          precise: false,
          service: false,
        ),
      );

      final result = await repo.check() as Ok<LocationPermission>;

      expect(
        result.value,
        const LocationPermission(
          access: LocationAccess.whenInUse,
          precise: false,
          serviceEnabled: false,
        ),
      );
      expect(result.value.canRecord, isTrue);
      expect(result.value.canRecordInBackground, isFalse);
    });

    test('PlatformException → Err', () async {
      when(
        () => client.checkLocationPermission(),
      ).thenAnswer((_) async => throw PlatformException(code: 'channel-error'));

      expect(await repo.check(), isA<Err<LocationPermission>>());
    });
  });

  test('request chuyển cờ background xuống client', () async {
    when(
      () => client.requestLocationPermission(
        background: any(named: 'background'),
      ),
    ).thenAnswer((_) async => _status(link.LocationAccess.always));

    final result = await repo.request(background: true);

    expect(
      result,
      isA<Ok<LocationPermission>>().having(
        (r) => r.value.canRecordInBackground,
        'canRecordInBackground',
        isTrue,
      ),
    );
    verify(() => client.requestLocationPermission(background: true)).called(1);
  });

  test('openAppSettings → Ok(unit)', () async {
    when(() => client.openAppSettings()).thenAnswer((_) async {});

    expect(await repo.openAppSettings(), const Ok(unit));
  });
}
