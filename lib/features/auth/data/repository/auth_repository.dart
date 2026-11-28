import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:alhanove_travel/features/auth/data/model/forgot_password_model.dart';
import 'package:alhanove_travel/features/auth/data/model/forgot_password_request.dart';
import 'package:alhanove_travel/features/auth/data/model/user_register_request.dart';

import 'package:injectable/injectable.dart';
import 'package:retrofit/http.dart';
import '../../../../core/api_urls.dart';
import '../../../../core/network/error_handler.dart';
import '../../../../core/network/save_api.dart';
import '../../../../data/models/base_response.dart';

import 'package:retrofit/error_logger.dart';

import '../model/user_model.dart';

part 'auth_repository.g.dart';

@RestApi(baseUrl: ApiUrls.baseApiUrl)
abstract class AuthServiceClient {
  factory AuthServiceClient(Dio dio, {String baseUrl}) = _AuthServiceClient;

  @POST(ApiUrls.login)
  Future<BaseResponse<LoginModel>> login(@Body() Map<String, dynamic> body);

  @POST(ApiUrls.register)
  Future<BaseResponse<LoginModel>> register(
    @Body() UserRegisterRequestModel body,
  );

  @POST(ApiUrls.logout)
  Future<BaseResponse<Object>> logout();

  @POST(ApiUrls.forgotPassword)
  Future<BaseResponse<ForgotPasswordResult>> forgotPassword(
    @Body() ForgotPasswordRequest body,
  );

  @POST(ApiUrls.verifyResetOtp)
  Future<BaseResponse<VerifyOtpResult>> verifyResetOtp(
    @Body() VerifyOtpRequest body,
  );

  @POST(ApiUrls.resetPassword)
  Future<BaseResponse<Object>> resetPassword(
    @Body() ResetPasswordRequest body,
  );
}

@injectable
class AuthRepository {
  final AuthServiceClient _authServiceClient;
  final SafeApi _safeApi;

  AuthRepository(this._authServiceClient, this._safeApi);

  Future<Either<Failure, BaseResponse<LoginModel>>> login(
    String phone,
    String password,
  ) async {
    return await _safeApi.call(
      apiCall: _authServiceClient.login({
        "phone": phone,
        "password": password,
        "device_name": Platform.isAndroid ? "Android" : "iOS",
      }),
    );
  }

  Future<Either<Failure, BaseResponse<LoginModel>>> register(
    UserRegisterRequestModel body,
  ) async {
    return await _safeApi.call(apiCall: _authServiceClient.register(body));
  }

  Future<Either<Failure, BaseResponse<Object>>> logout() async {
    return await _safeApi.call(apiCall: _authServiceClient.logout());
  }

  Future<Either<Failure, BaseResponse<ForgotPasswordResult>>> forgotPassword(
    ForgotPasswordRequest body,
  ) async {
    return await _safeApi.call(
      apiCall: _authServiceClient.forgotPassword(body),
    );
  }

  Future<Either<Failure, BaseResponse<VerifyOtpResult>>> verifyResetOtp(
    VerifyOtpRequest body,
  ) async {
    return await _safeApi.call(
      apiCall: _authServiceClient.verifyResetOtp(body),
    );
  }

  Future<Either<Failure, BaseResponse<Object>>> resetPassword(
    ResetPasswordRequest body,
  ) async {
    return await _safeApi.call(
      apiCall: _authServiceClient.resetPassword(body),
    );
  }
}
