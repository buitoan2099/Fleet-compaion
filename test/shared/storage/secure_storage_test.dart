import 'package:fleet_companion/shared/storage/secure_storage.dart';
import 'package:fleet_companion/shared/storage/shared_prefs_store.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockStorage extends Mock implements FlutterSecureStorage;

class _MockPrefs extends Mock implements KeyValueStore;

void main() {
  late _MockStorage storage;
  late _MockPrefs prefs;
  late FlutterSecureStore store;

  setUp(() {
    storage = _MockStorage();
    prefs = _MockPrefs();
    when(storage.deleteAll).thenAnswer((_) async {});
    when(() => storage.delete(key: any(named: 'key'))).thenAnswer((_) async {});
    when(() => prefs.setBool(any(), value: any(named: 'value')))
        .thenAnswer((_) async {});
    store = FlutterSecureStore(storage, prefs);
  });

  test('lần chạy đầu sau khi cài → xoá bí mật còn sót, đặt cờ', () async {
    when(() => prefs.getBool('secure.installed')).thenReturn(null);
    when(() => storage.read(key: 'auth.refresh_token'))
        .thenAnswer((_) async => null);

    await store.read('auth.refresh_token');
    await store.read('auth.refresh_token');

    verify(storage.deleteAll).called(1);
    verify(() => prefs.setBool('secure.installed', value: true)).called(1);
  });

  test('đã có cờ → không xoá', () async {
    when(() => prefs.getBool('secure.installed')).thenReturn(true);
    when(() => storage.read(key: 'k')).thenAnswer((_) async => 'v');

    expect(await store.read('k'), 'v');
    verifyNever(storage.deleteAll);
  });

  test('đọc lỗi (không giải mã được) → trả null và xoá key hỏng', () async {
    when(() => prefs.getBool('secure.installed')).thenReturn(true);
    when(() => storage.read(key: 'k')).thenAnswer(
      (_) async => throw PlatformException(code: 'BadPaddingException'),
    );

    expect(await store.read('k'), isNull);
    verify(() => storage.delete(key: 'k')).called(1);
  });

  test('ghi lỗi → ném ra cho nơi gọi tự bọc guardStorage', () async {
    when(() => prefs.getBool('secure.installed')).thenReturn(true);
    when(() => storage.write(key: 'k', value: 'v'))
        .thenAnswer((_) async => throw PlatformException(code: 'Keystore'));

    await expectLater(store.write('k', 'v'), throwsA(isA<PlatformException>()));
  });
}
