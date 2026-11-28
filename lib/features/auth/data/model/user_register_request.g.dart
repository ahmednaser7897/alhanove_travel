// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_register_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserRegisterRequestModel _$UserRegisterRequestModelFromJson(
  Map<String, dynamic> json,
) => UserRegisterRequestModel(
  name: json['name'] as String?,
  city: json['city'] as String?,
  phone: json['phone'] as String?,
  password: json['password'] as String?,
  deviceName: json['device_name'] as String?,
  passwordConfirmation: json['password_confirmation'] as String?,
);

Map<String, dynamic> _$UserRegisterRequestModelToJson(
  UserRegisterRequestModel instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'phone': ?instance.phone,
  'city': ?instance.city,
  'password': ?instance.password,
  'password_confirmation': ?instance.passwordConfirmation,
  'device_name': ?instance.deviceName,
};
