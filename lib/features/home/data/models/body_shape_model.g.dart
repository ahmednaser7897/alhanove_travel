// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_shape_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BodyShapeModel _$BodyShapeModelFromJson(Map<String, dynamic> json) =>
    BodyShapeModel(
      id: (json['id'] as num?)?.toInt(),
      companyId: (json['company_id'] as num?)?.toInt(),
      code: json['code'] as String?,
      name: json['name'] == null
          ? null
          : Name.fromJson(json['name'] as Map<String, dynamic>),
      slug: json['slug'] as String?,
      status: (json['status'] as num?)?.toInt(),
      createdBy: (json['created_by'] as num?)?.toInt(),
      updatedBy: (json['updated_by'] as num?)?.toInt(),
      deletedBy: (json['deleted_by'] as num?)?.toInt(),
      deletedAt: (json['deleted_at'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$BodyShapeModelToJson(BodyShapeModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'company_id': ?instance.companyId,
      'code': ?instance.code,
      'name': ?instance.name?.toJson(),
      'slug': ?instance.slug,
      'status': ?instance.status,
      'created_by': ?instance.createdBy,
      'updated_by': ?instance.updatedBy,
      'deleted_by': ?instance.deletedBy,
      'deleted_at': ?instance.deletedAt,
      'created_at': ?instance.createdAt,
      'updated_at': ?instance.updatedAt,
      'image': ?instance.image,
    };
