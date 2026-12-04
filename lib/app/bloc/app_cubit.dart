import 'package:fleet_companion/app/bloc/app_state.dart';
import 'package:fleet_companion/core/storage/app_prefs_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AppCubit extends Cubit<AppState> {
  AppCubit(this._prefs) : super(_load(_prefs));

  final AppPrefsStore _prefs;

  static AppState _load(AppPrefsStore prefs) {
    final themeMode = prefs.getThemeMode;
    final locale = prefs.getLocale;
    return AppState(themeMode: themeMode, locale: locale);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));
    await _prefs.saveThemeMode(mode);
  }

  Future<void> setLocale(Locale? locale) async {
    emit(state.copyWith(locale: locale));
    await _prefs.saveLocale(locale);
  }
}
