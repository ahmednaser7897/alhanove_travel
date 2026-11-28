// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandModel _$BrandModelFromJson(Map<String, dynamic> json) => BrandModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] == null
      ? null
      : Name.fromJson(json['name'] as Map<String, dynamic>),
  image: json['image'] as String?,
);

Map<String, dynamic> _$BrandModelToJson(BrandModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name?.toJson(),
      'image': ?instance.image,
    };

PaginatedBrandsModel _$PaginatedBrandsModelFromJson(
  Map<String, dynamic> json,
) => PaginatedBrandsModel(
  pagination: json['pagination'] == null
      ? null
      : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
  brands: (json['brands'] as List<dynamic>?)
      ?.map((e) => BrandModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PaginatedBrandsModelToJson(
  PaginatedBrandsModel instance,
) => <String, dynamic>{
  'pagination': ?instance.pagination?.toJson(),
  'brands': ?instance.brands?.map((e) => e.toJson()).toList(),
};
