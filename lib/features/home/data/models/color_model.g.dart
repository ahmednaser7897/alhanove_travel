// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'color_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ColorModel _$ColorModelFromJson(Map<String, dynamic> json) => ColorModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] == null
      ? null
      : Name.fromJson(json['name'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ColorModelToJson(ColorModel instance) =>
    <String, dynamic>{'id': ?instance.id, 'name': ?instance.name?.toJson()};

PaginatedColorsModel _$PaginatedColorsModelFromJson(
  Map<String, dynamic> json,
) => PaginatedColorsModel(
  pagination: json['pagination'] == null
      ? null
      : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
  colors: (json['colors'] as List<dynamic>?)
      ?.map((e) => ColorModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PaginatedColorsModelToJson(
  PaginatedColorsModel instance,
) => <String, dynamic>{
  'pagination': ?instance.pagination?.toJson(),
  'colors': ?instance.colors?.map((e) => e.toJson()).toList(),
};
