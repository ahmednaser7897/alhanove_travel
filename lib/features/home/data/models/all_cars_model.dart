import 'package:alhanove_travel/features/home/data/models/body_shape_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/di/di.dart';
import '../../../../data/models/name_model.dart';
import '../../../../data/models/pagination_model.dart';
import '../../../../data/storage/local/app_prefs.dart';
import 'brand_model.dart';
import 'car_model_model.dart';
import 'category_model.dart';

part 'all_cars_model.g.dart';

@JsonSerializable()
class AllCarsModel {
  Pagination? pagination;
  List<CarModel>? cars;

  AllCarsModel({this.pagination, this.cars});

  factory AllCarsModel.fromJson(Map<String, dynamic> json) =>
      _$AllCarsModelFromJson(json);
  Map<String, dynamic> toJson() => _$AllCarsModelToJson(this);
}

@JsonSerializable()
class CarModel {
  int? id;
  int? code;
  Name? name;
  String? year;
  String? cylinder;
  int? regulerPrice;
  int? salePrice;
  int? requestPriceLabel;
  String? mile;
  String? description;
  int? status;
  String? cover;
  String? video;
  String? file;
  String? slug;
  String? horsePower;
  String? gasolineConsumption;
  String? tractionType;
  String? terpo;
  String? valves;
  String? determination;
  String? drivingType;
  String? maximumSpeed;
  String? recommendedFuelType;
  String? numberOfMoves;
  String? accelerationFrom;
  String? fuelTankCapacity;
  String? engineLocation;
  String? heightE;
  String? heightT;
  String? luggageSpace;
  String? weight;
  String? width;
  String? wheelbase;
  String? warrenty;
  int? carNewType;
  int? displayHome;
  int? displayPrice;
  int? displayBrand;
  int? displayBestSeller;
  int? buyDate;
  int? addNo;
  int? purchaseNo;
  String? buyPrice;
  int? saleOrderNo;
  String? otherCost;
  String? otherExpenses;
  int? saleDate;
  String? earnedDiscount;
  int? invoiceNo;
  String? cost;
  int? addDate;
  int? spentDate;
  int? spentNo;
  int? hanging;
  int? femalesCars;
  int? youthCars;
  int? newCars;
  BrandModel? brand;
  CategoryModel? category;
  CarModelModel? model;
  BodyShapeModel? body;
  CarListData? carType;
  CarListData? gear;
  Engine? engine;
  CarListData? gas;
  CarListData? tyer;
  CarListData? transmission;
  Accessibility? accessibility;
  List<ImageModel>? images;
  List<ImageModel>? interiorImages;
  List<CarListData>? entertainments;
  List<CarListData>? breaks;
  List<CarListData>? safeties;
  List<CarListData>? carSeats;
  List<CarColor>? carColors;
  List<CarListData>? facilities;
  bool? isFavorite;
  CarModel({
    this.id,
    this.code,
    this.name,
    this.carColors,
    this.year,
    this.cylinder,
    this.regulerPrice,
    this.salePrice,
    this.requestPriceLabel,
    this.mile,
    this.description,
    this.status,
    this.cover,
    this.video,
    this.file,
    this.slug,
    this.horsePower,
    this.gasolineConsumption,
    this.tractionType,
    this.terpo,
    this.valves,
    this.determination,
    this.drivingType,
    this.maximumSpeed,
    this.recommendedFuelType,
    this.numberOfMoves,
    this.accelerationFrom,
    this.fuelTankCapacity,
    this.engineLocation,
    this.heightE,
    this.heightT,
    this.luggageSpace,
    this.weight,
    this.width,
    this.wheelbase,
    this.warrenty,
    this.carNewType,
    this.displayHome,
    this.displayPrice,
    this.displayBrand,
    this.displayBestSeller,
    this.buyDate,
    this.addNo,
    this.purchaseNo,
    this.buyPrice,
    this.saleOrderNo,
    this.otherCost,
    this.otherExpenses,
    this.saleDate,
    this.earnedDiscount,
    this.invoiceNo,
    this.cost,
    this.addDate,
    this.spentDate,
    this.spentNo,
    this.hanging,
    this.femalesCars,
    this.youthCars,
    this.newCars,
    this.carType,
    this.gear,
    this.engine,
    this.gas,
    this.tyer,
    this.interiorImages,
    this.entertainments,
    this.breaks,
    this.safeties,
    this.brand,
    this.category,
    this.model,
    this.body,
    this.accessibility,
    this.carSeats,
    this.images,
    this.transmission,
    this.facilities,
    this.isFavorite,
  });
  String get localName =>
      getIt<AppPreferences>().lang == 'en' ? name?.en ?? '' : name?.ar ?? '';
  factory CarModel.fromJson(Map<String, dynamic> json) =>
      _$CarModelFromJson(json);
  Map<String, dynamic> toJson() => _$CarModelToJson(this);
}

@JsonSerializable()
class Engine {
  int? id;
  String? name;

  Engine({this.id, this.name});

  factory Engine.fromJson(Map<String, dynamic> json) => _$EngineFromJson(json);
  Map<String, dynamic> toJson() => _$EngineToJson(this);
}

@JsonSerializable()
class ImageModel {
  int? id;
  String? image;

  ImageModel({this.id, this.image});

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);
  Map<String, dynamic> toJson() => _$ImageModelToJson(this);
}

@JsonSerializable()
class CarListData {
  int? id;
  Name? name;
  int? status;

  CarListData({this.id, this.name, this.status});
  String get localName =>
      getIt<AppPreferences>().lang == 'en' ? name?.en ?? '' : name?.ar ?? '';
  factory CarListData.fromJson(Map<String, dynamic> json) =>
      _$CarListDataFromJson(json);
  Map<String, dynamic> toJson() => _$CarListDataToJson(this);
}

@JsonSerializable()
class Accessibility {
  String? personCount;
  String? doors;

  Accessibility({this.personCount, this.doors});

  factory Accessibility.fromJson(Map<String, dynamic> json) =>
      _$AccessibilityFromJson(json);
  Map<String, dynamic> toJson() => _$AccessibilityToJson(this);
}

@JsonSerializable()
class CarColor {
  int? id;
  Name? colorName;
  String? image;
  int? status;
  String? hexCode;

  CarColor({this.id, this.colorName, this.image, this.status});
  String get localName => getIt<AppPreferences>().lang == 'en'
      ? colorName?.en ?? ''
      : colorName?.ar ?? '';

  factory CarColor.fromJson(Map<String, dynamic> json) =>
      _$CarColorFromJson(json);
  Map<String, dynamic> toJson() => _$CarColorToJson(this);
}
