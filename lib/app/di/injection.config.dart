// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:fleet_companion/app/bloc/app_cubit.dart' as _i471;
import 'package:fleet_companion/app/config/app_config.dart' as _i333;
import 'package:fleet_companion/app/di/register_module.dart' as _i223;
import 'package:fleet_companion/core/storage/app_prefs_store.dart' as _i878;
import 'package:fleet_companion/core/storage/shared_prefs_store.dart' as _i371;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(gh<_i333.AppConfig>()),
    );
    gh.lazySingleton<_i371.KeyValueStore>(
      () => _i371.SharedPrefsStore(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i878.AppPrefsStore>(
      () => _i878.AppPrefsStore(gh<_i371.KeyValueStore>()),
    );
    gh.lazySingleton<_i471.AppCubit>(
      () => _i471.AppCubit(gh<_i878.AppPrefsStore>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i223.RegisterModule {}
