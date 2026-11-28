import 'package:alhanove_travel/data/models/name_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';

part 'contact_us_model.g.dart';

@JsonSerializable()
class ContactUsModel {
  @JsonKey(name: 'contact_info')
  ContactInfoModel? contactInfo;
  List<ContactButtonModel>? buttons;
  @JsonKey(name: 'social_media')
  List<SocialMediaModel>? socialMedia;

  ContactUsModel({this.contactInfo, this.buttons, this.socialMedia});

  factory ContactUsModel.fromJson(Map<String, dynamic> json) => _$ContactUsModelFromJson(json);
  Map<String, dynamic> toJson() => _$ContactUsModelToJson(this);
}

@JsonSerializable()
class ContactInfoModel {
  Name? title;
  String? phone;
  String? email;
  Name? address;

  ContactInfoModel({this.title, this.phone, this.email, this.address});

  String get localTitle => getIt<AppPreferences>().lang == "en" ? title?.en ?? "" : title?.ar ?? "";
  String get localAddress => getIt<AppPreferences>().lang == "en" ? address?.en ?? "" : address?.ar ?? "";

  factory ContactInfoModel.fromJson(Map<String, dynamic> json) => _$ContactInfoModelFromJson(json);
  Map<String, dynamic> toJson() => _$ContactInfoModelToJson(this);
}

@JsonSerializable()
class ContactButtonModel {
  String? type;
  Name? title;
  String? link;

  ContactButtonModel({this.type, this.title, this.link});

  String get localTitle => getIt<AppPreferences>().lang == "en" ? title?.en ?? "" : title?.ar ?? "";

  factory ContactButtonModel.fromJson(Map<String, dynamic> json) => _$ContactButtonModelFromJson(json);
  Map<String, dynamic> toJson() => _$ContactButtonModelToJson(this);
}

@JsonSerializable()
class SocialMediaModel {
  String? name;
  String? link;
  String? icon;

  SocialMediaModel({this.name, this.link, this.icon});

  factory SocialMediaModel.fromJson(Map<String, dynamic> json) => _$SocialMediaModelFromJson(json);
  Map<String, dynamic> toJson() => _$SocialMediaModelToJson(this);
}
