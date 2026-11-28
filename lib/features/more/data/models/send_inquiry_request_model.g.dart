// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_inquiry_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendInquiryRequestModel _$SendInquiryRequestModelFromJson(
  Map<String, dynamic> json,
) => SendInquiryRequestModel(
  name: json['name'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  company: json['company'] as String?,
  message: json['message'] as String?,
);

Map<String, dynamic> _$SendInquiryRequestModelToJson(
  SendInquiryRequestModel instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'phone': ?instance.phone,
  'email': ?instance.email,
  'company': ?instance.company,
  'message': ?instance.message,
};
