// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_cars_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllCarsModel _$AllCarsModelFromJson(Map<String, dynamic> json) => AllCarsModel(
  pagination: json['pagination'] == null
      ? null
      : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
  cars: (json['cars'] as List<dynamic>?)
      ?.map((e) => CarModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AllCarsModelToJson(AllCarsModel instance) =>
    <String, dynamic>{
      'pagination': ?instance.pagination?.toJson(),
      'cars': ?instance.cars?.map((e) => e.toJson()).toList(),
    };

CarModel _$CarModelFromJson(Map<String, dynamic> json) => CarModel(
  id: (json['id'] as num?)?.toInt(),
  code: (json['code'] as num?)?.toInt(),
  name: json['name'] == null
      ? null
      : Name.fromJson(json['name'] as Map<String, dynamic>),
  carColors: (json['car_colors'] as List<dynamic>?)
      ?.map((e) => CarColor.fromJson(e as Map<String, dynamic>))
      .toList(),
  year: json['year'] as String?,
  cylinder: json['cylinder'] as String?,
  regulerPrice: (json['reguler_price'] as num?)?.toInt(),
  salePrice: (json['sale_price'] as num?)?.toInt(),
  requestPriceLabel: (json['request_price_label'] as num?)?.toInt(),
  mile: json['mile'] as String?,
  description: json['description'] as String?,
  status: (json['status'] as num?)?.toInt(),
  cover: json['cover'] as String?,
  video: json['video'] as String?,
  file: json['file'] as String?,
  slug: json['slug'] as String?,
  horsePower: json['horse_power'] as String?,
  gasolineConsumption: json['gasoline_consumption'] as String?,
  tractionType: json['traction_type'] as String?,
  terpo: json['terpo'] as String?,
  valves: json['valves'] as String?,
  determination: json['determination'] as String?,
  drivingType: json['driving_type'] as String?,
  maximumSpeed: json['maximum_speed'] as String?,
  recommendedFuelType: json['recommended_fuel_type'] as String?,
  numberOfMoves: json['number_of_moves'] as String?,
  accelerationFrom: json['acceleration_from'] as String?,
  fuelTankCapacity: json['fuel_tank_capacity'] as String?,
  engineLocation: json['engine_location'] as String?,
  heightE: json['height_e'] as String?,
  heightT: json['height_t'] as String?,
  luggageSpace: json['luggage_space'] as String?,
  weight: json['weight'] as String?,
  width: json['width'] as String?,
  wheelbase: json['wheelbase'] as String?,
  warrenty: json['warrenty'] as String?,
  carNewType: (json['car_new_type'] as num?)?.toInt(),
  displayHome: (json['display_home'] as num?)?.toInt(),
  displayPrice: (json['display_price'] as num?)?.toInt(),
  displayBrand: (json['display_brand'] as num?)?.toInt(),
  displayBestSeller: (json['display_best_seller'] as num?)?.toInt(),
  buyDate: (json['buy_date'] as num?)?.toInt(),
  addNo: (json['add_no'] as num?)?.toInt(),
  purchaseNo: (json['purchase_no'] as num?)?.toInt(),
  buyPrice: json['buy_price'] as String?,
  saleOrderNo: (json['sale_order_no'] as num?)?.toInt(),
  otherCost: json['other_cost'] as String?,
  otherExpenses: json['other_expenses'] as String?,
  saleDate: (json['sale_date'] as num?)?.toInt(),
  earnedDiscount: json['earned_discount'] as String?,
  invoiceNo: (json['invoice_no'] as num?)?.toInt(),
  cost: json['cost'] as String?,
  addDate: (json['add_date'] as num?)?.toInt(),
  spentDate: (json['spent_date'] as num?)?.toInt(),
  spentNo: (json['spent_no'] as num?)?.toInt(),
  hanging: (json['hanging'] as num?)?.toInt(),
  femalesCars: (json['females_cars'] as num?)?.toInt(),
  youthCars: (json['youth_cars'] as num?)?.toInt(),
  newCars: (json['new_cars'] as num?)?.toInt(),
  carType: json['car_type'] == null
      ? null
      : CarListData.fromJson(json['car_type'] as Map<String, dynamic>),
  gear: json['gear'] == null
      ? null
      : CarListData.fromJson(json['gear'] as Map<String, dynamic>),
  engine: json['engine'] == null
      ? null
      : Engine.fromJson(json['engine'] as Map<String, dynamic>),
  gas: json['gas'] == null
      ? null
      : CarListData.fromJson(json['gas'] as Map<String, dynamic>),
  tyer: json['tyer'] == null
      ? null
      : CarListData.fromJson(json['tyer'] as Map<String, dynamic>),
  interiorImages: (json['interior_images'] as List<dynamic>?)
      ?.map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  entertainments: (json['entertainments'] as List<dynamic>?)
      ?.map((e) => CarListData.fromJson(e as Map<String, dynamic>))
      .toList(),
  breaks: (json['breaks'] as List<dynamic>?)
      ?.map((e) => CarListData.fromJson(e as Map<String, dynamic>))
      .toList(),
  safeties: (json['safeties'] as List<dynamic>?)
      ?.map((e) => CarListData.fromJson(e as Map<String, dynamic>))
      .toList(),
  brand: json['brand'] == null
      ? null
      : BrandModel.fromJson(json['brand'] as Map<String, dynamic>),
  category: json['category'] == null
      ? null
      : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
  model: json['model'] == null
      ? null
      : CarModelModel.fromJson(json['model'] as Map<String, dynamic>),
  body: json['body'] == null
      ? null
      : BodyShapeModel.fromJson(json['body'] as Map<String, dynamic>),
  accessibility: json['accessibility'] == null
      ? null
      : Accessibility.fromJson(json['accessibility'] as Map<String, dynamic>),
  carSeats: (json['car_seats'] as List<dynamic>?)
      ?.map((e) => CarListData.fromJson(e as Map<String, dynamic>))
      .toList(),
  images: (json['images'] as List<dynamic>?)
      ?.map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  transmission: json['transmission'] == null
      ? null
      : CarListData.fromJson(json['transmission'] as Map<String, dynamic>),
  facilities: (json['facilities'] as List<dynamic>?)
      ?.map((e) => CarListData.fromJson(e as Map<String, dynamic>))
      .toList(),
  isFavorite: json['is_favorite'] as bool?,
);

Map<String, dynamic> _$CarModelToJson(CarModel instance) => <String, dynamic>{
  'id': ?instance.id,
  'code': ?instance.code,
  'name': ?instance.name?.toJson(),
  'year': ?instance.year,
  'cylinder': ?instance.cylinder,
  'reguler_price': ?instance.regulerPrice,
  'sale_price': ?instance.salePrice,
  'request_price_label': ?instance.requestPriceLabel,
  'mile': ?instance.mile,
  'description': ?instance.description,
  'status': ?instance.status,
  'cover': ?instance.cover,
  'video': ?instance.video,
  'file': ?instance.file,
  'slug': ?instance.slug,
  'horse_power': ?instance.horsePower,
  'gasoline_consumption': ?instance.gasolineConsumption,
  'traction_type': ?instance.tractionType,
  'terpo': ?instance.terpo,
  'valves': ?instance.valves,
  'determination': ?instance.determination,
  'driving_type': ?instance.drivingType,
  'maximum_speed': ?instance.maximumSpeed,
  'recommended_fuel_type': ?instance.recommendedFuelType,
  'number_of_moves': ?instance.numberOfMoves,
  'acceleration_from': ?instance.accelerationFrom,
  'fuel_tank_capacity': ?instance.fuelTankCapacity,
  'engine_location': ?instance.engineLocation,
  'height_e': ?instance.heightE,
  'height_t': ?instance.heightT,
  'luggage_space': ?instance.luggageSpace,
  'weight': ?instance.weight,
  'width': ?instance.width,
  'wheelbase': ?instance.wheelbase,
  'warrenty': ?instance.warrenty,
  'car_new_type': ?instance.carNewType,
  'display_home': ?instance.displayHome,
  'display_price': ?instance.displayPrice,
  'display_brand': ?instance.displayBrand,
  'display_best_seller': ?instance.displayBestSeller,
  'buy_date': ?instance.buyDate,
  'add_no': ?instance.addNo,
  'purchase_no': ?instance.purchaseNo,
  'buy_price': ?instance.buyPrice,
  'sale_order_no': ?instance.saleOrderNo,
  'other_cost': ?instance.otherCost,
  'other_expenses': ?instance.otherExpenses,
  'sale_date': ?instance.saleDate,
  'earned_discount': ?instance.earnedDiscount,
  'invoice_no': ?instance.invoiceNo,
  'cost': ?instance.cost,
  'add_date': ?instance.addDate,
  'spent_date': ?instance.spentDate,
  'spent_no': ?instance.spentNo,
  'hanging': ?instance.hanging,
  'females_cars': ?instance.femalesCars,
  'youth_cars': ?instance.youthCars,
  'new_cars': ?instance.newCars,
  'brand': ?instance.brand?.toJson(),
  'category': ?instance.category?.toJson(),
  'model': ?instance.model?.toJson(),
  'body': ?instance.body?.toJson(),
  'car_type': ?instance.carType?.toJson(),
  'gear': ?instance.gear?.toJson(),
  'engine': ?instance.engine?.toJson(),
  'gas': ?instance.gas?.toJson(),
  'tyer': ?instance.tyer?.toJson(),
  'transmission': ?instance.transmission?.toJson(),
  'accessibility': ?instance.accessibility?.toJson(),
  'images': ?instance.images?.map((e) => e.toJson()).toList(),
  'interior_images': ?instance.interiorImages?.map((e) => e.toJson()).toList(),
  'entertainments': ?instance.entertainments?.map((e) => e.toJson()).toList(),
  'breaks': ?instance.breaks?.map((e) => e.toJson()).toList(),
  'safeties': ?instance.safeties?.map((e) => e.toJson()).toList(),
  'car_seats': ?instance.carSeats?.map((e) => e.toJson()).toList(),
  'car_colors': ?instance.carColors?.map((e) => e.toJson()).toList(),
  'facilities': ?instance.facilities?.map((e) => e.toJson()).toList(),
  'is_favorite': ?instance.isFavorite,
};

Engine _$EngineFromJson(Map<String, dynamic> json) =>
    Engine(id: (json['id'] as num?)?.toInt(), name: json['name'] as String?);

Map<String, dynamic> _$EngineToJson(Engine instance) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
};

ImageModel _$ImageModelFromJson(Map<String, dynamic> json) => ImageModel(
  id: (json['id'] as num?)?.toInt(),
  image: json['image'] as String?,
);

Map<String, dynamic> _$ImageModelToJson(ImageModel instance) =>
    <String, dynamic>{'id': ?instance.id, 'image': ?instance.image};

CarListData _$CarListDataFromJson(Map<String, dynamic> json) => CarListData(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] == null
      ? null
      : Name.fromJson(json['name'] as Map<String, dynamic>),
  status: (json['status'] as num?)?.toInt(),
);

Map<String, dynamic> _$CarListDataToJson(CarListData instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name?.toJson(),
      'status': ?instance.status,
    };

Accessibility _$AccessibilityFromJson(Map<String, dynamic> json) =>
    Accessibility(
      personCount: json['person_count'] as String?,
      doors: json['doors'] as String?,
    );

Map<String, dynamic> _$AccessibilityToJson(Accessibility instance) =>
    <String, dynamic>{
      'person_count': ?instance.personCount,
      'doors': ?instance.doors,
    };

CarColor _$CarColorFromJson(Map<String, dynamic> json) => CarColor(
  id: (json['id'] as num?)?.toInt(),
  colorName: json['color_name'] == null
      ? null
      : Name.fromJson(json['color_name'] as Map<String, dynamic>),
  image: json['image'] as String?,
  status: (json['status'] as num?)?.toInt(),
)..hexCode = json['hex_code'] as String?;

Map<String, dynamic> _$CarColorToJson(CarColor instance) => <String, dynamic>{
  'id': ?instance.id,
  'color_name': ?instance.colorName?.toJson(),
  'image': ?instance.image,
  'status': ?instance.status,
  'hex_code': ?instance.hexCode,
};
