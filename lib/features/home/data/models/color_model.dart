import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../../data/models/name_model.dart';
import '../../../../data/models/pagination_model.dart';

part 'color_model.g.dart';

@JsonSerializable()
class ColorModel {
  int? id;
  Name? name;

  ColorModel({this.id, this.name});

  String get localName =>
      getIt<AppPreferences>().lang == 'en' ? name?.en ?? '' : name?.ar ?? '';

  factory ColorModel.fromJson(Map<String, dynamic> json) =>
      _$ColorModelFromJson(json);
  Map<String, dynamic> toJson() => _$ColorModelToJson(this);
}

@JsonSerializable()
class PaginatedColorsModel {
  Pagination? pagination;
  @JsonKey(name: 'colors')
  List<ColorModel>? colors;

  PaginatedColorsModel({this.pagination, this.colors});

  factory PaginatedColorsModel.fromJson(Map<String, dynamic> json) =>
      _$PaginatedColorsModelFromJson(json);
  Map<String, dynamic> toJson() => _$PaginatedColorsModelToJson(this);
}
