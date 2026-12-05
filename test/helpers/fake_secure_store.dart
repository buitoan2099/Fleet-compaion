import 'package:fleet_companion/shared/storage/secure_storage.dart';
import 'package:flutter/services.dart';

/// [SecureStore] trong bộ nhớ – test đọc lại [data] để kiểm tra.
class FakeSecureStore implements SecureStore {
  FakeSecureStore([Map<String, String>? data]) : data = data ?? {};

  final Map<String, String> data;

  /// Bật để giả Keychain / Keystore ghi lỗi.
  bool failWrites = false;

  @override
  Future<String?> read(String key) async => data[key];

  @override
  Future<void> write(String key, String value) async {
    if (failWrites) throw PlatformException(code: 'write_failed');
    data[key] = value;
  }

  @override
  Future<void> delete(String key) async => data.remove(key);
}
