// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slider_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SliderModel _$SliderModelFromJson(Map<String, dynamic> json) => SliderModel(
  id: (json['id'] as num?)?.toInt(),
  pageId: json['page_id'] as String?,
  companyId: (json['company_id'] as num?)?.toInt(),
  name: json['name'] == null
      ? null
      : Name.fromJson(json['name'] as Map<String, dynamic>),
  subContent: json['sub_content'] == null
      ? null
      : Name.fromJson(json['sub_content'] as Map<String, dynamic>),
  cover: json['cover'] as String?,
  page: json['page'] as String?,
  dateFrom: json['date_from'] as String?,
  dateTo: json['date_to'] as String?,
);

Map<String, dynamic> _$SliderModelToJson(SliderModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'page_id': ?instance.pageId,
      'company_id': ?instance.companyId,
      'name': ?instance.name?.toJson(),
      'sub_content': ?instance.subContent?.toJson(),
      'cover': ?instance.cover,
      'page': ?instance.page,
      'date_from': ?instance.dateFrom,
      'date_to': ?instance.dateTo,
    };
