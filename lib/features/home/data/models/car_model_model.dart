import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../../data/models/name_model.dart';
import '../../../../data/models/pagination_model.dart';

part 'car_model_model.g.dart';

@JsonSerializable()
class CarModelModel {
  int? id;
  Name? name;
  String? image;

  CarModelModel({this.id, this.name, this.image});

  String get localName =>
      getIt<AppPreferences>().lang == 'en' ? name?.en ?? '' : name?.ar ?? '';

  factory CarModelModel.fromJson(Map<String, dynamic> json) =>
      _$CarModelModelFromJson(json);
  Map<String, dynamic> toJson() => _$CarModelModelToJson(this);
}

@JsonSerializable()
class PaginatedModelsModel {
  Pagination? pagination;
  @JsonKey(name: 'categories')
  List<CarModelModel>? models;

  PaginatedModelsModel({this.pagination, this.models});

  factory PaginatedModelsModel.fromJson(Map<String, dynamic> json) =>
      _$PaginatedModelsModelFromJson(json);
  Map<String, dynamic> toJson() => _$PaginatedModelsModelToJson(this);
}
