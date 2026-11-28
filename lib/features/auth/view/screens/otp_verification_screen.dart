import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'dart:ui' as ui;

import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/app_sized_box.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/custom_app_bar.dart';
import '../../../componnents/custom_button.dart';
import '../../../componnents/show_app_toast.dart';
import '../../controller/login_cubit.dart';
import '../../data/model/forgot_password_request.dart';
import '../widgets/auth_header.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String challengeId;

  const OtpVerificationScreen({super.key, required this.challengeId});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 15.w,
      height: 15.w,
      textStyle: AppTextStyle.headline.copyWith(color: AppColors.textMain),
      decoration: BoxDecoration(
        color: AppColors.backGround,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.iconBorderColor, width: 2),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.primary),
    );

    final errorPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.error),
    );

    return Scaffold(
      appBar: CustomAppBar(title: 'OTP Verification'.tr()),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthHeader(
                subtitle: 'Enter your OTP code to verify your identity'.tr(),
              ),

              Directionality(
                textDirection: ui.TextDirection.ltr,
                child: Pinput(
                  controller: _otpController,
                  length: 6,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                  errorPinTheme: errorPinTheme,
                  validator: (s) {
                    return s == null || s.length < 6
                        ? 'Please Enter Valid OTP'.tr()
                        : null;
                  },
                ),
              ),

              AppSizedBox.h4,

              Align(
                alignment: Alignment.center,
                child: TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () {
                    // Re-send OTP using the same challengeId flow from the previous screen
                  },
                  child: Text(
                    'Resend OTP'.tr(),
                    style: AppTextStyle.subTitle.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              AppSizedBox.h6,

              BlocConsumer<LoginCubit, LoginState>(
                buildWhen: (previous, current) =>
                    current is VerifyOtpLoading ||
                    current is VerifyOtpSuccess ||
                    current is VerifyOtpError,
                builder: (context, state) {
                  var cubit = LoginCubit.get(context);
                  return CustomButton(
                    isLoading: state is VerifyOtpLoading,
                    text: 'Verify'.tr(),
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        cubit.verifyResetOtp(
                          VerifyOtpRequest(
                            challengeId: widget.challengeId,
                            otp: _otpController.text,
                          ),
                        );
                      }
                    },
                  );
                },
                listener: (BuildContext context, LoginState state) {
                  if (state is VerifyOtpSuccess) {
                    Navigator.pushNamed(
                      context,
                      Routes.changePasswordScreen,
                      arguments: state.result.resetToken,
                    );
                  } else if (state is VerifyOtpError) {
                    CustomToast.show(
                      message: state.error,
                      type: ToastType.error,
                    );
                  }
                },
              ),

              AppSizedBox.h3,
            ],
          ),
        ),
      ),
    );
  }
}
