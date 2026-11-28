import 'package:json_annotation/json_annotation.dart';

part 'delete_account_request_model.g.dart';

@JsonSerializable()
class DeleteAccountRequestModel {
  @JsonKey(name: 'current_password')
  final String currentPassword;

  DeleteAccountRequestModel({required this.currentPassword});

  factory DeleteAccountRequestModel.fromJson(Map<String, dynamic> json) =>
      _$DeleteAccountRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteAccountRequestModelToJson(this);
}
