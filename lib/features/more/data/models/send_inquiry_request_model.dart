import 'package:json_annotation/json_annotation.dart';

part 'send_inquiry_request_model.g.dart';

@JsonSerializable()
class SendInquiryRequestModel {
  String? name;
  String? phone;
  String? email;
  String? company;
  String? message;

  SendInquiryRequestModel({
    this.name,
    this.phone,
    this.email,
    this.company,
    this.message,
  });

  factory SendInquiryRequestModel.fromJson(Map<String, dynamic> json) => _$SendInquiryRequestModelFromJson(json);
  Map<String, dynamic> toJson() => _$SendInquiryRequestModelToJson(this);
}
