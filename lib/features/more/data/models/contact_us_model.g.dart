// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_us_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactUsModel _$ContactUsModelFromJson(Map<String, dynamic> json) =>
    ContactUsModel(
      contactInfo: json['contact_info'] == null
          ? null
          : ContactInfoModel.fromJson(
              json['contact_info'] as Map<String, dynamic>,
            ),
      buttons: (json['buttons'] as List<dynamic>?)
          ?.map((e) => ContactButtonModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      socialMedia: (json['social_media'] as List<dynamic>?)
          ?.map((e) => SocialMediaModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ContactUsModelToJson(ContactUsModel instance) =>
    <String, dynamic>{
      'contact_info': ?instance.contactInfo?.toJson(),
      'buttons': ?instance.buttons?.map((e) => e.toJson()).toList(),
      'social_media': ?instance.socialMedia?.map((e) => e.toJson()).toList(),
    };

ContactInfoModel _$ContactInfoModelFromJson(Map<String, dynamic> json) =>
    ContactInfoModel(
      title: json['title'] == null
          ? null
          : Name.fromJson(json['title'] as Map<String, dynamic>),
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      address: json['address'] == null
          ? null
          : Name.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ContactInfoModelToJson(ContactInfoModel instance) =>
    <String, dynamic>{
      'title': ?instance.title?.toJson(),
      'phone': ?instance.phone,
      'email': ?instance.email,
      'address': ?instance.address?.toJson(),
    };

ContactButtonModel _$ContactButtonModelFromJson(Map<String, dynamic> json) =>
    ContactButtonModel(
      type: json['type'] as String?,
      title: json['title'] == null
          ? null
          : Name.fromJson(json['title'] as Map<String, dynamic>),
      link: json['link'] as String?,
    );

Map<String, dynamic> _$ContactButtonModelToJson(ContactButtonModel instance) =>
    <String, dynamic>{
      'type': ?instance.type,
      'title': ?instance.title?.toJson(),
      'link': ?instance.link,
    };

SocialMediaModel _$SocialMediaModelFromJson(Map<String, dynamic> json) =>
    SocialMediaModel(
      name: json['name'] as String?,
      link: json['link'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$SocialMediaModelToJson(SocialMediaModel instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'link': ?instance.link,
      'icon': ?instance.icon,
    };
