// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'year_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

YearModel _$YearModelFromJson(Map<String, dynamic> json) =>
    YearModel(id: (json['id'] as num?)?.toInt(), year: json['year'] as String?);

Map<String, dynamic> _$YearModelToJson(YearModel instance) => <String, dynamic>{
  'id': ?instance.id,
  'year': ?instance.year,
};

PaginatedYearsModel _$PaginatedYearsModelFromJson(Map<String, dynamic> json) =>
    PaginatedYearsModel(
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
      years: (json['years'] as List<dynamic>?)
          ?.map((e) => YearModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PaginatedYearsModelToJson(
  PaginatedYearsModel instance,
) => <String, dynamic>{
  'pagination': ?instance.pagination?.toJson(),
  'years': ?instance.years?.map((e) => e.toJson()).toList(),
};
