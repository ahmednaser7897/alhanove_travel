import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:alhanove_travel/features/auth/data/model/user_model.dart';
import 'package:alhanove_travel/features/auth/data/model/user_register_request.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';

import 'package:retrofit/http.dart';

import '../../../../core/api_urls.dart';
import '../../../../core/network/error_handler.dart';
import '../../../../core/network/save_api.dart';
import '../../../../data/models/base_response.dart';
import '../models/delete_account_request_model.dart';

part 'more_repository.g.dart';

@RestApi(baseUrl: ApiUrls.baseApiUrl)
abstract class MoreServiceClient {
  factory MoreServiceClient(Dio dio, {String baseUrl}) = _MoreServiceClient;

  

  @POST(ApiUrls.updateProfile)
  Future<BaseResponse<UserModel>> updateProfile(
    @Body() UserRegisterRequestModel user,
  );

  @DELETE(ApiUrls.deleteAccount)
  Future<BaseResponse<dynamic>> deleteAccount(
    @Body() DeleteAccountRequestModel body,
  );
 
}

@injectable
class MoreRepository {
  final MoreServiceClient _serviceClient;
  final SafeApi _safeApi;

  MoreRepository(this._serviceClient, this._safeApi);

  Future<Either<Failure, BaseResponse<UserModel>>> updateProfile(
    UserRegisterRequestModel user,
  ) async {
    return await _safeApi.call(apiCall: _serviceClient.updateProfile(user));
  }

  Future<Either<Failure, BaseResponse<dynamic>>> deleteAccount(
    DeleteAccountRequestModel body,
  ) async {
    return await _safeApi.call(apiCall: _serviceClient.deleteAccount(body));
  }
}
