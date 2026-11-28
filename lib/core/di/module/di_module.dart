import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/auth/data/repository/auth_repository.dart';
import '../../../features/home/data/repository/home_repository.dart';
import '../../../features/more/data/repository/more_repository.dart';

@module
abstract class DIModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  InternetConnectionChecker get connectionChecker =>
      InternetConnectionChecker.instance;

  HomeServiceClient getHomeServiceClient(Dio client) =>
      HomeServiceClient(client);

 
  MoreServiceClient getMoreServiceClient(Dio client) =>
      MoreServiceClient(client);

  AuthServiceClient getAuthServiceClient(Dio dio) => AuthServiceClient(dio);

  Key getKey() => UniqueKey();
}
