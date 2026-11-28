// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'site_content_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SiteContentModel _$SiteContentModelFromJson(Map<String, dynamic> json) =>
    SiteContentModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] == null
          ? null
          : Name.fromJson(json['name'] as Map<String, dynamic>),
      subContent: json['sub_content'] == null
          ? null
          : Name.fromJson(json['sub_content'] as Map<String, dynamic>),
      cover: json['cover'] as String?,
      image: json['image'] as String?,
      page: json['page'] as String?,
      section: json['section'] as String?,
      sectionType: json['section_type'] as String?,
      direction: json['direction'] as String?,
      displayInHome: (json['display_in_home'] as num?)?.toInt(),
      sortOrder: (json['sort_order'] as num?)?.toInt(),
      slug: json['slug'] as String?,
      dateFrom: json['date_from'] as String?,
      dateTo: json['date_to'] as String?,
    );

Map<String, dynamic> _$SiteContentModelToJson(SiteContentModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name?.toJson(),
      'sub_content': ?instance.subContent?.toJson(),
      'cover': ?instance.cover,
      'image': ?instance.image,
      'page': ?instance.page,
      'section': ?instance.section,
      'section_type': ?instance.sectionType,
      'direction': ?instance.direction,
      'display_in_home': ?instance.displayInHome,
      'sort_order': ?instance.sortOrder,
      'slug': ?instance.slug,
      'date_from': ?instance.dateFrom,
      'date_to': ?instance.dateTo,
    };
