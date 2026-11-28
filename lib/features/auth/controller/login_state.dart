part of 'login_cubit.dart';

@immutable
abstract class LoginState {}

class LoginInitial extends LoginState {}

// ── Login ──────────────────────────────────────────────────────────────────
class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final LoginModel data;
  LoginSuccess({required this.data});
}

class LoginError extends LoginState {
  final String error;
  LoginError({required this.error});
}

// ── Register ───────────────────────────────────────────────────────────────
class RegisterLoading extends LoginState {}

class RegisterSuccess extends LoginState {
  final LoginModel data;
  RegisterSuccess({required this.data});
}

class RegisterError extends LoginState {
  final String error;
  RegisterError({required this.error});
}

// ── Logout ─────────────────────────────────────────────────────────────────
class LogoutLoading extends LoginState {}

class LogoutSuccess extends LoginState {
  LogoutSuccess();
}

class LogoutError extends LoginState {
  final String error;
  LogoutError({required this.error});
}

// ── Forgot Password (send OTP) ─────────────────────────────────────────────
class ForgotPasswordLoading extends LoginState {}

class ForgotPasswordSuccess extends LoginState {
  final ForgotPasswordResult result;
  ForgotPasswordSuccess({required this.result});
}

class ForgotPasswordError extends LoginState {
  final String error;
  ForgotPasswordError({required this.error});
}

// ── Verify OTP ─────────────────────────────────────────────────────────────
class VerifyOtpLoading extends LoginState {}

class VerifyOtpSuccess extends LoginState {
  final VerifyOtpResult result;
  VerifyOtpSuccess({required this.result});
}

class VerifyOtpError extends LoginState {
  final String error;
  VerifyOtpError({required this.error});
}

// ── Reset Password ─────────────────────────────────────────────────────────
class ResetPasswordLoading extends LoginState {}

class ResetPasswordSuccess extends LoginState {
  final String message;
  ResetPasswordSuccess({required this.message});
}

class ResetPasswordError extends LoginState {
  final String error;
  ResetPasswordError({required this.error});
}
