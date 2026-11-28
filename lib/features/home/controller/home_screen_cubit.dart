import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/features/home/data/models/slider_model.dart';
import 'package:injectable/injectable.dart';
import 'package:alhanove_travel/core/extensions.dart';

import '../../../core/di/di.dart';
import '../../../data/storage/local/app_prefs.dart';
import '../data/models/all_cars_model.dart';
import '../data/models/body_shape_model.dart';
import '../data/models/brand_model.dart';
import '../data/models/year_model.dart';
import '../data/models/category_model.dart';
import '../data/models/car_model_model.dart';
import '../data/models/color_model.dart';
import '../data/repository/home_repository.dart';
import 'home_screen_state.dart';
import '../data/models/get_cars_request.dart';

@injectable
class HomeScreenCubit extends Cubit<HomeScreenState> {
  final HomeRepository _homeRepository;
  HomeScreenCubit(this._homeRepository) : super(HomeScreenStateInitState());
  static HomeScreenCubit get(BuildContext context) =>
      context.read<HomeScreenCubit>();

  List<BrandModel> brands = [];
  List<SliderModel> sliders = [];
  List<BodyShapeModel> bodyShapes = [];
  List<CarModel> searchedCars = [];
  List<YearModel> years = [];
  List<CategoryModel> categories = [];
  List<CarModelModel> carModelsList = [];
  List<ColorModel> colors = [];
  CarModel? carDetails;

  int _currentPage = 1;
  bool _hasNext = true;

  Future<void> searchCars({
    bool loadMore = false,
    required GetCarsRequest request,
  }) async {
    if (state is SearchCarsLoading ||
        state is PaginationLoading ||
        (loadMore && !_hasNext)) {
      return;
    }
    if (loadMore) {
      emit(PaginationLoading());
    } else {
      searchedCars.clear();
      _currentPage = 1;
      _hasNext = true;
      emit(SearchCarsLoading());
    }
    request.page = _currentPage;
    final result = await _homeRepository.searchCars(request: request);
    result.fold(
      (l) {
        emit(SearchCarsError(error: l.message));
      },
      (r) {
        searchedCars.addAll(r.result?.cars ?? []);
        _hasNext = r.result?.pagination?.hasNext ?? false;
        if (_hasNext) {
          _currentPage++;
        }
        emit(SearchCarsLoaded());
        print("searchedCars.length ${searchedCars.length}");
      },
    );
  }

  Future<void> getAllBrands({bool loadMore = false, String search = ''}) async {
    if (state is GetAllBrandsLoading ||
        state is PaginationLoading ||
        (loadMore && !_hasNext)) {
      return;
    }
    if (loadMore) {
      emit(PaginationLoading());
    } else {
      brands.clear();
      _currentPage = 1;
      _hasNext = true;
      emit(GetAllBrandsLoading());
    }
    final result = await _homeRepository.getAllBrands(
      page: _currentPage,
      search: search,
    );
    result.fold(
      (l) {
        emit(GetAllBrandsError(error: l.message));
      },
      (r) {
        brands.addAll(r.result?.brands ?? []);
        _hasNext = r.result?.pagination?.hasNext ?? false;
        if (_hasNext) {
          _currentPage++;
        }
        emit(GetAllBrandsLoaded());
        print("brands.length ${brands.length}");
      },
    );
  }

  Future<void> getAllSliders() async {
    sliders = [];
    emit(GetAllSlidersLoading());
    _homeRepository.getAllSliders().then((value) {
      value.fold(
        (l) {
          emit(GetAllSlidersError(error: l.message));
        },
        (r) {
          sliders = r.result ?? [];
          emit(GetAllSlidersLoaded());
        },
      );
    });
  }

  Future<void> getAllBodyShapes({String search = ''}) async {
    bodyShapes = [];
    emit(GetBodyShapesLoading());
    final result = await _homeRepository.getAllBodyShapes(search: search);
    result.fold(
      (l) {
        emit(GetBodyShapesError(error: l.message));
      },
      (r) {
        bodyShapes = r.result ?? [];
        emit(GetBodyShapesLoaded());
      },
    );
  }

  Future<void> getAllYears({bool loadMore = false, String search = ''}) async {
    if (state is GetAllYearsLoading ||
        state is PaginationLoading ||
        (loadMore && !_hasNext)) {
      return;
    }
    if (loadMore) {
      emit(PaginationLoading());
    } else {
      years.clear();
      _currentPage = 1;
      _hasNext = true;
      emit(GetAllYearsLoading());
    }
    final result = await _homeRepository.getAllYears(
      page: _currentPage,
      search: search,
    );
    result.fold(
      (l) {
        emit(GetAllYearsError(error: l.message));
      },
      (r) {
        years.addAll(r.result?.years ?? []);
        _hasNext = r.result?.pagination?.hasNext ?? false;
        if (_hasNext) {
          _currentPage++;
        }
        emit(GetAllYearsLoaded());
      },
    );
  }

  Future<void> getAllCategories({
    bool loadMore = false,
    String search = '',
    required int? modelId,
  }) async {
    if (state is GetAllCategoriesLoading ||
        state is PaginationLoading ||
        (loadMore && !_hasNext)) {
      return;
    }
    if (loadMore) {
      emit(PaginationLoading());
    } else {
      categories.clear();
      _currentPage = 1;
      _hasNext = true;
      emit(GetAllCategoriesLoading());
    }
    final result = await _homeRepository.getAllCategories(
      page: _currentPage,
      search: search,
      modelId: modelId,
    );
    result.fold(
      (l) {
        emit(GetAllCategoriesError(error: l.message));
      },
      (r) {
        categories.addAll(r.result?.categories ?? []);
        _hasNext = r.result?.pagination?.hasNext ?? false;
        if (_hasNext) {
          _currentPage++;
        }
        emit(GetAllCategoriesLoaded());
      },
    );
  }

  Future<void> getAllModels({
    required int? brandId,
    bool loadMore = false,
    String search = '',
  }) async {
    if (state is GetAllModelsLoading ||
        state is PaginationLoading ||
        (loadMore && !_hasNext)) {
      return;
    }
    if (loadMore) {
      emit(PaginationLoading());
    } else {
      carModelsList.clear();
      _currentPage = 1;
      _hasNext = true;
      emit(GetAllModelsLoading());
    }
    final result = await _homeRepository.getAllModels(
      page: _currentPage,
      search: search,
      brandId: brandId,
    );
    result.fold(
      (l) {
        emit(GetAllModelsError(error: l.message));
      },
      (r) {
        carModelsList.addAll(r.result?.models ?? []);
        _hasNext = r.result?.pagination?.hasNext ?? false;
        if (_hasNext) {
          _currentPage++;
        }
        emit(GetAllModelsLoaded());
      },
    );
  }

  Future<void> getAllColors({bool loadMore = false, String search = ''}) async {
    if (state is GetAllColorsLoading ||
        state is PaginationLoading ||
        (loadMore && !_hasNext)) {
      return;
    }
    if (loadMore) {
      emit(PaginationLoading());
    } else {
      colors.clear();
      _currentPage = 1;
      _hasNext = true;
      emit(GetAllColorsLoading());
    }
    final result = await _homeRepository.getAllColors(
      page: _currentPage,
      search: search,
    );
    result.fold(
      (l) {
        emit(GetAllColorsError(error: l.message));
      },
      (r) {
        colors.addAll(r.result?.colors ?? []);
        _hasNext = r.result?.pagination?.hasNext ?? false;
        if (_hasNext) {
          _currentPage++;
        }
        emit(GetAllColorsLoaded());
      },
    );
  }

  Future<void> getCarById({required int id}) async {
    carDetails = null;
    emit(GetCarByIdLoading());
    final result = await _homeRepository.getCarById(id: id);
    result.fold(
      (l) {
        emit(GetCarByIdError(error: l.message));
      },
      (r) {
        carDetails = r.result;
        emit(GetCarByIdLoaded());
      },
    );
  }

  Future<void> getFavoriteCars({
    bool loadMore = false,
    required String search,
  }) async {
    if (state is SearchCarsLoading ||
        state is PaginationLoading ||
        (loadMore && !_hasNext)) {
      return;
    }
    if (loadMore) {
      emit(PaginationLoading());
    } else {
      searchedCars.clear();
      _currentPage = 1;
      _hasNext = true;
      emit(SearchCarsLoading());
    }
    final result = await _homeRepository.getFavoriteCars(_currentPage, search);
    result.fold(
      (l) {
        emit(SearchCarsError(error: l.message));
      },
      (r) {
        searchedCars.addAll(r.result?.cars ?? []);
        _hasNext = r.result?.pagination?.hasNext ?? false;
        if (_hasNext) {
          _currentPage++;
        }
        emit(SearchCarsLoaded());
        print("searchedCars.length ${searchedCars.length}");
      },
    );
  }

  Future<void> changeCarsFavoriteState({required CarModel model}) async {
    emit(ChangeCarsFavoriteStateLoading());
    final result = await _homeRepository.changeCarsFavoriteState(
      carId: model.id.orZero(),
      siteUserId: (getIt<AppPreferences>().loadUserData?.id).orZero(),
    );
    result.fold((l) => emit(ChangeCarsFavoriteStateError(error: l.message)), (
      r,
    ) {
      print("before favorite ${model.isFavorite}");
      model.isFavorite = r.result.orFalse();
      print("after favorite ${model.isFavorite}");
      emit(ChangeCarsFavoriteStateLoaded());
    });
  }
}
