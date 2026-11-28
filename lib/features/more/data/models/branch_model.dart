import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/models/name_model.dart';
import 'package:alhanove_travel/data/models/pagination_model.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:json_annotation/json_annotation.dart';

part 'branch_model.g.dart';

@JsonSerializable()
class AllBranchesModel {
  Pagination? pagination;
  List<BranchModel>? branches;

  AllBranchesModel({this.pagination, this.branches});

  factory AllBranchesModel.fromJson(Map<String, dynamic> json) =>
      _$AllBranchesModelFromJson(json);
  Map<String, dynamic> toJson() => _$AllBranchesModelToJson(this);
}

@JsonSerializable()
class BranchModel {
  int? id;
  Name? name;
  String? phone;
  String? locationLong;
  String? locationAlltitute;

  BranchModel({
    this.id,
    this.name,
    this.phone,
    this.locationLong,
    this.locationAlltitute,
  });

  String get localName =>
      getIt<AppPreferences>().lang == "en" ? name?.en ?? "" : name?.ar ?? "";

  factory BranchModel.fromJson(Map<String, dynamic> json) =>
      _$BranchModelFromJson(json);
  Map<String, dynamic> toJson() => _$BranchModelToJson(this);
}
