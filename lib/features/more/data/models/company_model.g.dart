// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllCompaniesModel _$AllCompaniesModelFromJson(Map<String, dynamic> json) =>
    AllCompaniesModel(
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
      companies: (json['companies'] as List<dynamic>?)
          ?.map((e) => CompanyModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllCompaniesModelToJson(AllCompaniesModel instance) =>
    <String, dynamic>{
      'pagination': ?instance.pagination?.toJson(),
      'companies': ?instance.companies?.map((e) => e.toJson()).toList(),
    };

CompanyModel _$CompanyModelFromJson(Map<String, dynamic> json) => CompanyModel(
  id: (json['id'] as num?)?.toInt(),
  companyName: json['company_name'] as String?,
  image: json['image'] as String?,
);

Map<String, dynamic> _$CompanyModelToJson(CompanyModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'company_name': ?instance.companyName,
      'image': ?instance.image,
    };
