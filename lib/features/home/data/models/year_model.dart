import 'package:json_annotation/json_annotation.dart';
import '../../../../data/models/pagination_model.dart';

part 'year_model.g.dart';

@JsonSerializable()
class YearModel {
  int? id;
  String? year;

  YearModel({this.id, this.year});

  factory YearModel.fromJson(Map<String, dynamic> json) =>
      _$YearModelFromJson(json);
  Map<String, dynamic> toJson() => _$YearModelToJson(this);
}

@JsonSerializable()
class PaginatedYearsModel {
  Pagination? pagination;
  List<YearModel>? years;

  PaginatedYearsModel({this.pagination, this.years});

  factory PaginatedYearsModel.fromJson(Map<String, dynamic> json) =>
      _$PaginatedYearsModelFromJson(json);
  Map<String, dynamic> toJson() => _$PaginatedYearsModelToJson(this);
}
