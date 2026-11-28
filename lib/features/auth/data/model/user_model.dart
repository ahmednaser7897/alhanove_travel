import 'package:json_annotation/json_annotation.dart';
part 'user_model.g.dart';

@JsonSerializable()
class LoginModel {
  String? token;
  UserModel? user;

  LoginModel({this.token, this.user});
  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}

@JsonSerializable()
class UserModel {
  int? id;
  String? name;
  String? phone;
  String? email;
  String? city;
  String? password;
  UserModel({
    this.id,
    this.name,
    this.email,
    this.password,
    this.city,
    this.phone,
  });
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
