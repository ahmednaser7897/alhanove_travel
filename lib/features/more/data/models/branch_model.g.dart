// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllBranchesModel _$AllBranchesModelFromJson(Map<String, dynamic> json) =>
    AllBranchesModel(
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
      branches: (json['branches'] as List<dynamic>?)
          ?.map((e) => BranchModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllBranchesModelToJson(AllBranchesModel instance) =>
    <String, dynamic>{
      'pagination': ?instance.pagination?.toJson(),
      'branches': ?instance.branches?.map((e) => e.toJson()).toList(),
    };

BranchModel _$BranchModelFromJson(Map<String, dynamic> json) => BranchModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] == null
      ? null
      : Name.fromJson(json['name'] as Map<String, dynamic>),
  phone: json['phone'] as String?,
  locationLong: json['location_long'] as String?,
  locationAlltitute: json['location_alltitute'] as String?,
);

Map<String, dynamic> _$BranchModelToJson(BranchModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name?.toJson(),
      'phone': ?instance.phone,
      'location_long': ?instance.locationLong,
      'location_alltitute': ?instance.locationAlltitute,
    };
