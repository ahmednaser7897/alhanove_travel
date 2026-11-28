import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/constants.dart';
import 'package:alhanove_travel/core/di/di.dart';

import '../../../../core/app_router.dart';
import '../../../../core/app_sized_box.dart';
import '../../../componnents/code_picker_textfield.dart';
import '../../../componnents/custom_app_bar.dart';
import '../../../componnents/custom_button.dart';
import '../../../componnents/show_app_toast.dart';
import '../../controller/login_cubit.dart';
import '../../data/model/forgot_password_request.dart';
import '../widgets/auth_header.dart';
import '../widgets/title_row.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String phoneKey = Constants.supportedPhoneCodes.first;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginCubit>(),
      child: Scaffold(
        appBar: CustomAppBar(title: 'Forget Password'.tr()),
        body: Padding(
          padding: const EdgeInsets.all(15),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthHeader(
                  subtitle:
                      'Enter your phone number to reset your password'.tr(),
                ),

                TitleRow(title: 'Phone'.tr(), icon: Icons.phone),
                AppSizedBox.h1,
                CodePickerTextField(
                  controller: _phoneController,
                  onInputChanged: (value) {
                    phoneKey = value.countryCode;
                  },
                ),

                AppSizedBox.h6,

                BlocConsumer<LoginCubit, LoginState>(
                  buildWhen: (previous, current) =>
                      current is ForgotPasswordLoading ||
                      current is ForgotPasswordSuccess ||
                      current is ForgotPasswordError,
                  builder: (context, state) {
                    var cubit = LoginCubit.get(context);
                    return CustomButton(
                      isLoading: state is ForgotPasswordLoading,
                      text: 'Send OTP'.tr(),
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          cubit.forgotPassword(
                            ForgotPasswordRequest(
                              phone: phoneKey + _phoneController.text,
                            ),
                          );
                        }
                      },
                    );
                  },
                  listener: (BuildContext context, LoginState state) {
                    if (state is ForgotPasswordSuccess) {
                      Navigator.pushNamed(
                        context,
                        Routes.otpVerificationScreen,
                        arguments: state.result.challengeId,
                      );
                    } else if (state is ForgotPasswordError) {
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
      ),
    );
  }
}
