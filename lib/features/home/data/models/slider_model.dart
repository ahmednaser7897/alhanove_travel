import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/models/name_model.dart';

part 'slider_model.g.dart';

@JsonSerializable()
class SliderModel {
  int? id;
  String? pageId;
  int? companyId;
  Name? name;
  Name? subContent;
  String? cover;
  String? page;
  String? dateFrom;
  String? dateTo;

  SliderModel({
    this.id,
    this.pageId,
    this.companyId,
    this.name,
    this.subContent,
    this.cover,
    this.page,
    this.dateFrom,
    this.dateTo,
  });

  String get localName =>
      getIt<AppPreferences>().lang == "en" ? name?.en ?? "" : name?.ar ?? "";

  String get localSubContent => getIt<AppPreferences>().lang == "en"
      ? subContent?.en ?? ""
      : subContent?.ar ?? "";

  factory SliderModel.fromJson(Map<String, dynamic> json) =>
      _$SliderModelFromJson(json);

  Map<String, dynamic> toJson() => _$SliderModelToJson(this);
}
