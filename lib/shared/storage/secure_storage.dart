import 'dart:async';
import 'dart:developer' as developer;

import 'package:fleet_companion/shared/storage/shared_prefs_store.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

/// Kho bí mật (Keychain iOS / Keystore Android) dùng chung cho mọi module.
///
/// Mỗi module đặt key theo tiền tố riêng (`auth.`, `sync.`…) và tự xoá nhóm
/// key của mình – không có `deleteAll` để module này không xoá nhầm của
/// module khác.
abstract interface class SecureStore {
  /// `null` khi chưa có, hoặc dữ liệu không giải mã được (đã tự xoá).
  Future<String?> read(String key);

  /// Ném [PlatformException] khi Keychain / Keystore lỗi – bọc bằng
  /// `guardStorage` ở nơi cần báo lỗi cho người dùng.
  Future<void> write(String key, String value);

  Future<void> delete(String key);
}

@LazySingleton(as: SecureStore)
class FlutterSecureStore implements SecureStore {
  FlutterSecureStore(this._storage, this._prefs);

  final FlutterSecureStorage _storage;
  final KeyValueStore _prefs;

  /// Cờ nằm trong SharedPreferences: gỡ app là mất, còn Keychain iOS thì giữ.
  static const _installedKey = 'secure.installed';

  /// Mọi thao tác chờ bước dọn này xong trước (chỉ chạy một lần).
  late final Future<void> _ready = _wipeIfReinstalled();

  /// iOS giữ Keychain sau khi gỡ app → cài lại sẽ tự đăng nhập bằng token cũ.
  /// Lần chạy đầu sau khi cài (chưa có cờ) → xoá sạch bí mật còn sót.
  Future<void> _wipeIfReinstalled() async {
    if (_prefs.getBool(_installedKey) ?? false) return;
    try {
      await _storage.deleteAll();
    } on PlatformException catch (e) {
      developer.log('wipe failed: ${e.code}', name: 'SecureStore');
    }
    await _prefs.setBool(_installedKey, value: true);
  }

  @override
  Future<String?> read(String key) async {
    await _ready;
    try {
      return await _storage.read(key: key);
    } on PlatformException catch (e) {
      // Android: khoá Keystore bị đổi / dữ liệu khôi phục từ backup sang máy
      // khác → không giải mã được. Xoá key hỏng, coi như chưa có, để app vẫn
      // mở được (thay vì kẹt lỗi mỗi lần khởi động).
      developer.log('read "$key" failed: ${e.code}', name: 'SecureStore');
      await _deleteQuietly(key);
      return null;
    }
  }

  @override
  Future<void> write(String key, String value) async {
    await _ready;
    await _storage.write(key: key, value: value);
  }

  @override
  Future<void> delete(String key) async {
    await _ready;
    await _storage.delete(key: key);
  }

  Future<void> _deleteQuietly(String key) async {
    try {
      await _storage.delete(key: key);
    } on PlatformException catch (_) {
      // Không xoá được thì lần đọc sau lại trả null – không có gì để làm thêm.
    }
  }
}
