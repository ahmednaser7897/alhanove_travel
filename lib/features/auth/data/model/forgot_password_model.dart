import 'package:json_annotation/json_annotation.dart';

part 'forgot_password_model.g.dart';

@JsonSerializable()
class ForgotPasswordResult {
  String? challengeId;
  int? expiresIn;
  bool? testMode;

  ForgotPasswordResult({this.challengeId, this.expiresIn, this.testMode});

  factory ForgotPasswordResult.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordResultFromJson(json);

  Map<String, dynamic> toJson() => _$ForgotPasswordResultToJson(this);
}

@JsonSerializable()
class VerifyOtpResult {
  String? resetToken;

  VerifyOtpResult({this.resetToken});

  factory VerifyOtpResult.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpResultFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyOtpResultToJson(this);
}
