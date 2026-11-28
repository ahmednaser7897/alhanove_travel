import 'package:json_annotation/json_annotation.dart';

part 'get_cars_request.g.dart';

@JsonSerializable()
class GetCarsRequest {
  int? page;
  String? search;
  String? priceFrom;
  String? priceTo;
  int? brandId;
  int? bodyId;
  int? colorId;
  int? modelId;
  int? categoryId;
  int? year;
  String? type;

  GetCarsRequest({
    this.search,
    this.priceFrom,
    this.priceTo,
    this.year,
    this.page,
    this.brandId,
    this.bodyId,
    this.colorId,
    this.modelId,
    this.categoryId,
    this.type,
  });

  factory GetCarsRequest.fromJson(Map<String, dynamic> json) =>
      _$GetCarsRequestFromJson(json);
  Map<String, dynamic> toJson() => _$GetCarsRequestToJson(this);
}
