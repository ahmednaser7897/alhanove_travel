import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/models/name_model.dart';

part 'body_shape_model.g.dart';

@JsonSerializable()
class BodyShapeModel {
  int? id;
  int? companyId;
  String? code;
  Name? name;
  String? slug;
  int? status;
  int? createdBy;
  int? updatedBy;
  int? deletedBy;
  int? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? image;

  BodyShapeModel({
    this.id,
    this.companyId,
    this.code,
    this.name,
    this.slug,
    this.status,
    this.createdBy,
    this.updatedBy,
    this.deletedBy,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.image,
  });

  String get localName =>
      getIt<AppPreferences>().lang == "en" ? name?.en ?? "" : name?.ar ?? "";

  factory BodyShapeModel.fromJson(Map<String, dynamic> json) =>
      _$BodyShapeModelFromJson(json);
  Map<String, dynamic> toJson() => _$BodyShapeModelToJson(this);
}
