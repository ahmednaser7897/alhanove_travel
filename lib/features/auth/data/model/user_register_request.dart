import 'package:json_annotation/json_annotation.dart';

part 'user_register_request.g.dart';

@JsonSerializable(includeIfNull: false)
class UserRegisterRequestModel {
  String? name;
  String? phone;
  String? city;
  String? password;
  String? passwordConfirmation;
  String? deviceName;

  UserRegisterRequestModel({
    this.name,
    this.city,
    this.phone,
    this.password,
    this.deviceName,
    this.passwordConfirmation,
  });
  factory UserRegisterRequestModel.fromJson(Map<String, dynamic> json) =>
      _$UserRegisterRequestModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserRegisterRequestModelToJson(this);
}
