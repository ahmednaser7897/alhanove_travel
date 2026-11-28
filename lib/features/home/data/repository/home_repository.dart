import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/core/extensions.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';

import 'package:retrofit/http.dart';

import '../../../../core/api_urls.dart';
import '../../../../core/network/error_handler.dart';
import '../../../../core/network/save_api.dart';
import '../../../../data/models/base_response.dart';
import '../models/all_cars_model.dart';
import '../models/body_shape_model.dart';
import '../models/brand_model.dart';
import '../models/year_model.dart';
import '../models/category_model.dart';
import '../models/car_model_model.dart';
import '../models/color_model.dart';
import '../models/slider_model.dart';
import '../models/get_cars_request.dart';

part 'home_repository.g.dart';

@RestApi(baseUrl: ApiUrls.baseApiUrl)
abstract class HomeServiceClient {
  factory HomeServiceClient(Dio dio, {String baseUrl}) = _HomeServiceClient;

  @GET(ApiUrls.allBrands)
  Future<BaseResponse<PaginatedBrandsModel>> getAllBrands(
    @Query('page') int page,
    @Query('search') String search,
  );

  @GET(ApiUrls.allSliders)
  Future<BaseResponse<List<SliderModel>>> getAllSliders();

  @GET(ApiUrls.allBodyShapes)
  Future<BaseResponse<List<BodyShapeModel>>> getAllBodyShapes(
    @Query('search') String search,
  );

  @GET(ApiUrls.allCars)
  Future<BaseResponse<AllCarsModel>> searchCars(
    @Queries() Map<String, dynamic> queries,
  );

  @GET(ApiUrls.allYears)
  Future<BaseResponse<PaginatedYearsModel>> getAllYears(
    @Query('page') int page,
    @Query('search') String search,
  );

  @GET(ApiUrls.allCategories)
  Future<BaseResponse<PaginatedCategoriesModel>> getAllCategories(
    @Query('page') int page,
    @Query('search') String search,
    @Query('category_id') int? modelId,
  );

  @GET(ApiUrls.allModels)
  Future<BaseResponse<PaginatedModelsModel>> getAllModels(
    @Query('page') int page,
    @Query('search') String search,
    @Query('brand_id') int? brandId,
  );

  @GET(ApiUrls.allColors)
  Future<BaseResponse<PaginatedColorsModel>> getAllColors(
    @Query('page') int page,
    @Query('search') String search,
  );

  @GET('${ApiUrls.cars}/{id}')
  Future<BaseResponse<CarModel>> getCarById(
    @Path('id') int id,
    @Query('site_user_id') int? siteUserId,
  );

  @GET('${ApiUrls.favoriteCars}/{id}')
  Future<BaseResponse<AllCarsModel>> getFavoriteCars(
    @Query('page') int page,
    @Query('search') String search,
    @Path('id') int id,
  );

  @POST(ApiUrls.changeCarsFavoriteState)
  Future<BaseResponse<bool>> changeCarsFavoriteState(
    @Body() Map<String, dynamic> body,
  );
}

@injectable
class HomeRepository {
  final HomeServiceClient _homeServiceClient;
  final SafeApi _safeApi;

  HomeRepository(this._homeServiceClient, this._safeApi);

  Future<Either<Failure, BaseResponse<PaginatedBrandsModel>>> getAllBrands({
    int page = 1,
    String search = '',
  }) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.getAllBrands(page, search),
    );
  }

  Future<Either<Failure, BaseResponse<List<SliderModel>>>>
  getAllSliders() async {
    return await _safeApi.call(apiCall: _homeServiceClient.getAllSliders());
  }

  Future<Either<Failure, BaseResponse<List<BodyShapeModel>>>> getAllBodyShapes({
    String search = '',
  }) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.getAllBodyShapes(search),
    );
  }

  Future<Either<Failure, BaseResponse<AllCarsModel>>> searchCars({
    required GetCarsRequest request,
  }) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.searchCars(request.toJson()),
    );
  }

  Future<Either<Failure, BaseResponse<PaginatedYearsModel>>> getAllYears({
    int page = 1,
    String search = '',
  }) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.getAllYears(page, search),
    );
  }

  Future<Either<Failure, BaseResponse<PaginatedCategoriesModel>>>
  getAllCategories({
    int page = 1,
    String search = '',
    required int? modelId,
  }) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.getAllCategories(page, search, modelId),
    );
  }

  Future<Either<Failure, BaseResponse<PaginatedModelsModel>>> getAllModels({
    int page = 1,
    String search = '',
    required int? brandId,
  }) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.getAllModels(page, search, brandId),
    );
  }

  Future<Either<Failure, BaseResponse<PaginatedColorsModel>>> getAllColors({
    int page = 1,
    String search = '',
  }) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.getAllColors(page, search),
    );
  }

  Future<Either<Failure, BaseResponse<CarModel>>> getCarById({
    required int id,
  }) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.getCarById(
        id,
        (getIt<AppPreferences>().loadUserData?.id),
      ),
    );
  }

  Future<Either<Failure, BaseResponse<AllCarsModel>>> getFavoriteCars(
    int page,
    String search,
  ) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.getFavoriteCars(
        page,
        search,
        (getIt<AppPreferences>().loadUserData?.id).orZero(),
      ),
    );
  }

  Future<Either<Failure, BaseResponse<bool>>> changeCarsFavoriteState({
    required int carId,
    required int siteUserId,
  }) async {
    return await _safeApi.call(
      apiCall: _homeServiceClient.changeCarsFavoriteState({
        "car_id": carId,
        "site_user_id": siteUserId,
      }),
    );
  }
}
