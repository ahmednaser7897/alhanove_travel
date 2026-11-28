// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_model_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarModelModel _$CarModelModelFromJson(Map<String, dynamic> json) =>
    CarModelModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] == null
          ? null
          : Name.fromJson(json['name'] as Map<String, dynamic>),
      image: json['image'] as String?,
    );

Map<String, dynamic> _$CarModelModelToJson(CarModelModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name?.toJson(),
      'image': ?instance.image,
    };

PaginatedModelsModel _$PaginatedModelsModelFromJson(
  Map<String, dynamic> json,
) => PaginatedModelsModel(
  pagination: json['pagination'] == null
      ? null
      : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
  models: (json['categories'] as List<dynamic>?)
      ?.map((e) => CarModelModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PaginatedModelsModelToJson(
  PaginatedModelsModel instance,
) => <String, dynamic>{
  'pagination': ?instance.pagination?.toJson(),
  'categories': ?instance.models?.map((e) => e.toJson()).toList(),
};
