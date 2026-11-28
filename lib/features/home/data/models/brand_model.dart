import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/models/name_model.dart';
import '../../../../data/models/pagination_model.dart';

part 'brand_model.g.dart';

@JsonSerializable()
class BrandModel {
  int? id;
  Name? name;
  String? image;
  BrandModel({this.id, this.name, this.image});
  String get localName =>
      getIt<AppPreferences>().lang == "en" ? name?.en ?? "" : name?.ar ?? "";
  factory BrandModel.fromJson(Map<String, dynamic> json) =>
      _$BrandModelFromJson(json);
  Map<String, dynamic> toJson() => _$BrandModelToJson(this);
}

@JsonSerializable()
class PaginatedBrandsModel {
  Pagination? pagination;
  @JsonKey(name: 'brands')
  List<BrandModel>? brands;

  PaginatedBrandsModel({this.pagination, this.brands});

  factory PaginatedBrandsModel.fromJson(Map<String, dynamic> json) =>
      _$PaginatedBrandsModelFromJson(json);
  Map<String, dynamic> toJson() => _$PaginatedBrandsModelToJson(this);
}
