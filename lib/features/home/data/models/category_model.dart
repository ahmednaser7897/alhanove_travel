import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../../data/models/name_model.dart';
import '../../../../data/models/pagination_model.dart';

part 'category_model.g.dart';

@JsonSerializable()
class CategoryModel {
  int? id;
  Name? name;
  String? image;

  CategoryModel({this.id, this.name, this.image});

  String get localName =>
      getIt<AppPreferences>().lang == 'en' ? name?.en ?? '' : name?.ar ?? '';

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

@JsonSerializable()
class PaginatedCategoriesModel {
  Pagination? pagination;
  @JsonKey(name: 'models')
  List<CategoryModel>? categories;

  PaginatedCategoriesModel({this.pagination, this.categories});

  factory PaginatedCategoriesModel.fromJson(Map<String, dynamic> json) =>
      _$PaginatedCategoriesModelFromJson(json);
  Map<String, dynamic> toJson() => _$PaginatedCategoriesModelToJson(this);
}
