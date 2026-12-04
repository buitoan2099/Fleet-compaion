import 'package:fleet_companion/core/storage/shared_prefs_store.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AppPrefsStore {
  AppPrefsStore(this._store);

  final KeyValueStore _store;

  static const _kThemeMode = 'apps.themeMode';
  static const _kLocale = 'apps.locale';

  Future<void> saveThemeMode(ThemeMode mode) =>
      _store.setString(_kThemeMode, mode.name);

  ThemeMode get getThemeMode =>
      ThemeMode.values.asNameMap()[_store.getString(_kThemeMode)] ??
      ThemeMode.system;

  Future<void> saveLocale(Locale? locale) => locale == null
      ? _store.remove(_kLocale)
      : _store.setString(_kLocale, locale.languageCode);

  Locale? get getLocale {
    final locale = _store.getString(_kLocale);
    return locale == null ? null : Locale(locale);
  }
}
