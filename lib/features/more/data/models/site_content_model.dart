import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/models/name_model.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:json_annotation/json_annotation.dart';

part 'site_content_model.g.dart';

@JsonSerializable()
class SiteContentModel {
  int? id;
  Name? name;
  @JsonKey(name: 'sub_content')
  Name? subContent;
  String? cover;
  String? image;
  String? page;
  String? section;
  @JsonKey(name: 'section_type')
  String? sectionType;
  String? direction;
  @JsonKey(name: 'display_in_home')
  int? displayInHome;
  @JsonKey(name: 'sort_order')
  int? sortOrder;
  String? slug;
  @JsonKey(name: 'date_from')
  String? dateFrom;
  @JsonKey(name: 'date_to')
  String? dateTo;

  SiteContentModel({
    this.id,
    this.name,
    this.subContent,
    this.cover,
    this.image,
    this.page,
    this.section,
    this.sectionType,
    this.direction,
    this.displayInHome,
    this.sortOrder,
    this.slug,
    this.dateFrom,
    this.dateTo,
  });

  String get localName =>
      getIt<AppPreferences>().lang == "en" ? name?.en ?? "" : name?.ar ?? "";

  String get localSubContent => getIt<AppPreferences>().lang == "en"
      ? subContent?.en ?? ""
      : subContent?.ar ?? "";

  factory SiteContentModel.fromJson(Map<String, dynamic> json) =>
      _$SiteContentModelFromJson(json);
  Map<String, dynamic> toJson() => _$SiteContentModelToJson(this);
}
