import 'package:fleet_companion/shared/preferences/bloc/app_state.dart';
import 'package:fleet_companion/shared/storage/app_prefs_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AppCubit extends Cubit<AppState> {
  AppCubit(this._prefs) : super(_load(_prefs));

  final AppPrefsStore _prefs;

  static AppState _load(AppPrefsStore prefs) {
    return AppState(themeMode: prefs.themeMode, locale: prefs.locale);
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
