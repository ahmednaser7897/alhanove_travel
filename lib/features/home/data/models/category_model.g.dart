// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryModel _$CategoryModelFromJson(Map<String, dynamic> json) =>
    CategoryModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] == null
          ? null
          : Name.fromJson(json['name'] as Map<String, dynamic>),
      image: json['image'] as String?,
    );

Map<String, dynamic> _$CategoryModelToJson(CategoryModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name?.toJson(),
      'image': ?instance.image,
    };

PaginatedCategoriesModel _$PaginatedCategoriesModelFromJson(
  Map<String, dynamic> json,
) => PaginatedCategoriesModel(
  pagination: json['pagination'] == null
      ? null
      : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
  categories: (json['models'] as List<dynamic>?)
      ?.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PaginatedCategoriesModelToJson(
  PaginatedCategoriesModel instance,
) => <String, dynamic>{
  'pagination': ?instance.pagination?.toJson(),
  'models': ?instance.categories?.map((e) => e.toJson()).toList(),
};
