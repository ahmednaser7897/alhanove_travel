// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter/material.dart' as _i409;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i973;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../data/storage/local/app_prefs.dart' as _i74;
import '../../data/storage/remote/dio_helper/dio_helper.dart' as _i832;
import '../../features/auth/controller/login_cubit.dart' as _i925;
import '../../features/auth/data/repository/auth_repository.dart' as _i104;
import '../../features/home/controller/home_screen_cubit.dart' as _i298;
import '../../features/home/controller/prayer_times_cubit.dart' as _i564;
import '../../features/home/data/repository/home_repository.dart' as _i1047;
import '../../features/main_screen/controller/main_screen_cubit.dart' as _i97;
import '../../features/more/controller/more_cubit.dart' as _i767;
import '../../features/more/data/repository/more_repository.dart' as _i713;
import '../app_cubit/app_cubit.dart' as _i962;
import '../network/network_info.dart' as _i932;
import '../network/save_api.dart' as _i871;
import 'module/di_module.dart' as _i495;
import 'module/dio_module.dart' as _i556;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final dIModule = _$DIModule();
  final dioModule = _$DioModule();
  await gh.factoryAsync<_i460.SharedPreferences>(
    () => dIModule.prefs,
    preResolve: true,
  );
  gh.factory<_i973.InternetConnectionChecker>(() => dIModule.connectionChecker);
  gh.factory<_i409.Key>(() => dIModule.getKey());
  gh.factory<_i564.PrayerTimesCubit>(() => _i564.PrayerTimesCubit());
  gh.factory<_i97.MainScreenCubit>(() => _i97.MainScreenCubit());
  gh.factory<_i932.NetworkInfo>(
    () => _i932.NetworkInfoImpl(gh<_i973.InternetConnectionChecker>()),
  );
  gh.factory<_i871.SafeApi>(() => _i871.SafeApi(gh<_i932.NetworkInfo>()));
  gh.singleton<_i74.AppPreferences>(
    () => _i74.AppPreferences(gh<_i460.SharedPreferences>()),
  );
  await gh.factoryAsync<_i361.Dio>(
    () => dioModule.getDio(gh<_i74.AppPreferences>()),
    preResolve: true,
  );
  gh.factory<_i104.AuthServiceClient>(
    () => dIModule.getAuthServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i1047.HomeServiceClient>(
    () => dIModule.getHomeServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i713.MoreServiceClient>(
    () => dIModule.getMoreServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i1047.HomeRepository>(
    () => _i1047.HomeRepository(
      gh<_i1047.HomeServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.singleton<_i962.AppCubit>(() => _i962.AppCubit(gh<_i74.AppPreferences>()));
  gh.singleton<_i832.DioHelper>(
    () => _i832.DioHelper(gh<_i74.AppPreferences>()),
  );
  gh.factory<_i104.AuthRepository>(
    () => _i104.AuthRepository(
      gh<_i104.AuthServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i298.HomeScreenCubit>(
    () => _i298.HomeScreenCubit(gh<_i1047.HomeRepository>()),
  );
  gh.factory<_i925.LoginCubit>(
    () => _i925.LoginCubit(gh<_i104.AuthRepository>()),
  );
  gh.factory<_i713.MoreRepository>(
    () => _i713.MoreRepository(
      gh<_i713.MoreServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i767.MoreScreenCubit>(
    () => _i767.MoreScreenCubit(gh<_i713.MoreRepository>()),
  );
  return getIt;
}

class _$DIModule extends _i495.DIModule {}

class _$DioModule extends _i556.DioModule {}
