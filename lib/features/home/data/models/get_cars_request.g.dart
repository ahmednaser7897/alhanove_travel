// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_cars_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetCarsRequest _$GetCarsRequestFromJson(Map<String, dynamic> json) =>
    GetCarsRequest(
      search: json['search'] as String?,
      priceFrom: json['price_from'] as String?,
      priceTo: json['price_to'] as String?,
      year: (json['year'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      brandId: (json['brand_id'] as num?)?.toInt(),
      bodyId: (json['body_id'] as num?)?.toInt(),
      colorId: (json['color_id'] as num?)?.toInt(),
      modelId: (json['model_id'] as num?)?.toInt(),
      categoryId: (json['category_id'] as num?)?.toInt(),
      type: json['type'] as String?,
    );

Map<String, dynamic> _$GetCarsRequestToJson(GetCarsRequest instance) =>
    <String, dynamic>{
      'page': ?instance.page,
      'search': ?instance.search,
      'price_from': ?instance.priceFrom,
      'price_to': ?instance.priceTo,
      'brand_id': ?instance.brandId,
      'body_id': ?instance.bodyId,
      'color_id': ?instance.colorId,
      'model_id': ?instance.modelId,
      'category_id': ?instance.categoryId,
      'year': ?instance.year,
      'type': ?instance.type,
    };
