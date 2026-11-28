import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/features/auth/data/model/forgot_password_model.dart';
import 'package:alhanove_travel/features/auth/data/model/forgot_password_request.dart';
import 'package:alhanove_travel/features/auth/data/model/user_register_request.dart';
import 'package:injectable/injectable.dart';

import '../../../core/di/di.dart';
import '../../../data/storage/local/app_prefs.dart';
import '../data/repository/auth_repository.dart';
import '../data/model/user_model.dart';

part 'login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final AuthRepository _repository;

  LoginCubit(this._repository) : super(LoginInitial());

  static LoginCubit get(BuildContext context) => context.read<LoginCubit>();

  // ── Login ────────────────────────────────────────────────────────────────
  Future<void> login(String phone, String password) async {
    emit(LoginLoading());
    _repository.login(phone, password).then((value) {
      value.fold(
        (l) {
          emit(LoginError(error: l.message));
          debugPrint("Login error: ${l.message}");
        },
        (r) async {
          if (r.result != null) {
            var appPreferences = getIt<AppPreferences>();
            await appPreferences.login(r.result!);
            emit(LoginSuccess(data: r.result!));
          } else {
            emit(LoginError(error: r.message ?? "Login failed"));
          }
        },
      );
    });
  }

  // ── Register ─────────────────────────────────────────────────────────────
  Future<void> register(UserRegisterRequestModel body) async {
    emit(RegisterLoading());
    _repository.register(body).then((value) {
      value.fold(
        (l) {
          emit(RegisterError(error: l.message));
          debugPrint("Register error: ${l.message}");
        },
        (r) async {
          if (r.result != null) {
            var appPreferences = getIt<AppPreferences>();
            await appPreferences.login(r.result!);
            emit(RegisterSuccess(data: r.result!));
          } else {
            emit(RegisterError(error: r.message ?? "Register failed"));
          }
        },
      );
    });
  }

  // ── Logout ───────────────────────────────────────────────────────────────
  Future<void> logout() async {
    emit(LogoutLoading());
    _repository.logout().then((value) {
      value.fold(
        (l) {
          emit(LogoutError(error: l.message));
          debugPrint("Logout error: ${l.message}");
        },
        (r) async {
          await getIt<AppPreferences>().logOut();
          emit(LogoutSuccess());
        },
      );
    });
  }

  // ── Forgot Password ───────────────────────────────────────────────────────
  Future<void> forgotPassword(ForgotPasswordRequest body) async {
    emit(ForgotPasswordLoading());
    _repository.forgotPassword(body).then((value) {
      value.fold(
        (l) {
          emit(ForgotPasswordError(error: l.message));
          debugPrint("ForgotPassword error: ${l.message}");
        },
        (r) {
          if (r.result != null) {
            emit(ForgotPasswordSuccess(result: r.result!));
          } else {
            emit(ForgotPasswordError(error: r.message ?? "Failed to send OTP"));
          }
        },
      );
    });
  }

  // ── Verify OTP ────────────────────────────────────────────────────────────
  Future<void> verifyResetOtp(VerifyOtpRequest body) async {
    emit(VerifyOtpLoading());
    _repository.verifyResetOtp(body).then((value) {
      value.fold(
        (l) {
          emit(VerifyOtpError(error: l.message));
          debugPrint("VerifyOtp error: ${l.message}");
        },
        (r) {
          if (r.result != null) {
            emit(VerifyOtpSuccess(result: r.result!));
          } else {
            emit(VerifyOtpError(error: r.message ?? "OTP verification failed"));
          }
        },
      );
    });
  }

  // ── Reset Password ────────────────────────────────────────────────────────
  Future<void> resetPassword(ResetPasswordRequest body) async {
    emit(ResetPasswordLoading());
    _repository.resetPassword(body).then((value) {
      value.fold(
        (l) {
          emit(ResetPasswordError(error: l.message));
          debugPrint("ResetPassword error: ${l.message}");
        },
        (r) {
          emit(
            ResetPasswordSuccess(
              message: r.message ?? "Password changed successfully",
            ),
          );
        },
      );
    });
  }
}
