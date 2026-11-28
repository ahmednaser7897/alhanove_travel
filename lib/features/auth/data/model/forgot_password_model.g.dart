// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgotPasswordResult _$ForgotPasswordResultFromJson(
  Map<String, dynamic> json,
) => ForgotPasswordResult(
  challengeId: json['challenge_id'] as String?,
  expiresIn: (json['expires_in'] as num?)?.toInt(),
  testMode: json['test_mode'] as bool?,
);

Map<String, dynamic> _$ForgotPasswordResultToJson(
  ForgotPasswordResult instance,
) => <String, dynamic>{
  'challenge_id': ?instance.challengeId,
  'expires_in': ?instance.expiresIn,
  'test_mode': ?instance.testMode,
};

VerifyOtpResult _$VerifyOtpResultFromJson(Map<String, dynamic> json) =>
    VerifyOtpResult(resetToken: json['reset_token'] as String?);

Map<String, dynamic> _$VerifyOtpResultToJson(VerifyOtpResult instance) =>
    <String, dynamic>{'reset_token': ?instance.resetToken};
