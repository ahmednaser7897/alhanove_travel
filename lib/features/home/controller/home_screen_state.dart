abstract class HomeScreenState {}

class HomeScreenStateInitState extends HomeScreenState {}

class ChangeScreenLoading extends HomeScreenState {}

class ChangeScreenLoaded extends HomeScreenState {}

class GetAllBrandsLoading extends HomeScreenState {}

class GetAllBrandsLoaded extends HomeScreenState {}

class GetAllBrandsError extends HomeScreenState {
  final String error;
  GetAllBrandsError({required this.error});
}

class GetAllSlidersLoading extends HomeScreenState {}

class GetAllSlidersLoaded extends HomeScreenState {}

class GetAllSlidersError extends HomeScreenState {
  final String error;
  GetAllSlidersError({required this.error});
}

class GetBodyShapesLoading extends HomeScreenState {}

class GetBodyShapesLoaded extends HomeScreenState {}

class GetBodyShapesError extends HomeScreenState {
  final String error;
  GetBodyShapesError({required this.error});
}

class PaginationLoading extends HomeScreenState {}

class GetAllYearsLoading extends HomeScreenState {}

class GetAllYearsLoaded extends HomeScreenState {}

class GetAllYearsError extends HomeScreenState {
  final String error;
  GetAllYearsError({required this.error});
}

class GetAllCategoriesLoading extends HomeScreenState {}

class GetAllCategoriesLoaded extends HomeScreenState {}

class GetAllCategoriesError extends HomeScreenState {
  final String error;
  GetAllCategoriesError({required this.error});
}

class GetAllModelsLoading extends HomeScreenState {}

class GetAllModelsLoaded extends HomeScreenState {}

class GetAllModelsError extends HomeScreenState {
  final String error;
  GetAllModelsError({required this.error});
}

class GetAllColorsLoading extends HomeScreenState {}

class GetAllColorsLoaded extends HomeScreenState {}

class GetAllColorsError extends HomeScreenState {
  final String error;
  GetAllColorsError({required this.error});
}

class SearchCarsLoading extends HomeScreenState {}

class SearchCarsLoaded extends HomeScreenState {}

class SearchCarsError extends HomeScreenState {
  final String error;
  SearchCarsError({required this.error});
}

class GetCarByIdLoading extends HomeScreenState {}

class GetCarByIdLoaded extends HomeScreenState {}

class GetCarByIdError extends HomeScreenState {
  final String error;
  GetCarByIdError({required this.error});
}

class ChangeCarsFavoriteStateLoading extends HomeScreenState {}

class ChangeCarsFavoriteStateLoaded extends HomeScreenState {}

class ChangeCarsFavoriteStateError extends HomeScreenState {
  final String error;
  ChangeCarsFavoriteStateError({required this.error});
}
