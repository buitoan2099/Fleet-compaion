// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:fleet_companion/app/config/app_config.dart' as _i333;
import 'package:fleet_companion/app/di/register_module.dart' as _i223;
import 'package:fleet_companion/features/connection/presentation/bloc/connection_cubit.dart'
    as _i133;
import 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_cubit.dart'
    as _i1009;
import 'package:fleet_companion/modules/vehicle/data/repositories/vehicle_repository_impl.dart'
    as _i980;
import 'package:fleet_companion/modules/vehicle/domain/repositories/vehicle_repository.dart'
    as _i820;
import 'package:fleet_companion/modules/vehicle/vehicle.dart' as _i625;
import 'package:fleet_companion/shared/preferences/bloc/app_cubit.dart'
    as _i610;
import 'package:fleet_companion/shared/storage/app_prefs_store.dart' as _i301;
import 'package:fleet_companion/shared/storage/shared_prefs_store.dart'
    as _i239;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:vehicle_link/vehicle_link.dart' as _i682;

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
    gh.lazySingleton<_i682.VehicleLinkClient>(() => registerModule.vehicleLink);
    gh.lazySingleton<_i239.KeyValueStore>(
      () => _i239.SharedPrefsStore(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(gh<_i333.AppConfig>()),
    );
    gh.lazySingleton<_i820.VehicleRepository>(
      () => _i980.VehicleRepositoryImpl(gh<_i682.VehicleLinkClient>()),
    );
    gh.lazySingleton<_i301.AppPrefsStore>(
      () => _i301.AppPrefsStore(gh<_i239.KeyValueStore>()),
    );
    gh.lazySingleton<_i610.AppCubit>(
      () => _i610.AppCubit(gh<_i301.AppPrefsStore>()),
    );
    gh.factory<_i133.ConnectionCubit>(
      () => _i133.ConnectionCubit(gh<_i625.VehicleRepository>()),
    );
    gh.factory<_i1009.DashboardCubit>(
      () => _i1009.DashboardCubit(gh<_i625.VehicleRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i223.RegisterModule {}
