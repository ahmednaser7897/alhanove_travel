import 'package:json_annotation/json_annotation.dart';

import '../../../../data/models/pagination_model.dart';

part 'company_model.g.dart';

@JsonSerializable()
class AllCompaniesModel {
  Pagination? pagination;
  List<CompanyModel>? companies;

  AllCompaniesModel({this.pagination, this.companies});

  factory AllCompaniesModel.fromJson(Map<String, dynamic> json) =>
      _$AllCompaniesModelFromJson(json);
  Map<String, dynamic> toJson() => _$AllCompaniesModelToJson(this);
}

@JsonSerializable()
class CompanyModel {
  int? id;
  String? companyName;
  String? image;

  CompanyModel({this.id, this.companyName, this.image});

  factory CompanyModel.fromJson(Map<String, dynamic> json) =>
      _$CompanyModelFromJson(json);
  Map<String, dynamic> toJson() => _$CompanyModelToJson(this);
}
