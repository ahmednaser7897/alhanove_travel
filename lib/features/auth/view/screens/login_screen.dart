import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/constants.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/features/componnents/code_picker_textfield.dart';

import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/app_sized_box.dart';
import '../../../../core/app_validation.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/custom_button.dart';
import '../../../componnents/custom_text_field.dart';
import '../../../componnents/show_app_toast.dart';
import '../../controller/login_cubit.dart';
import '../widgets/auth_header.dart';
import '../widgets/title_row.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String phoneKey = Constants.supportedPhoneCodes.first;
  @override
  void initState() {
    // _passwordController.text = "12345678";
    // _phoneController.text = "1121362888";
    super.initState();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginCubit>(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppSizedBox.h4,
                  AuthHeader(
                    title: 'Login'.tr(),
                    subtitle: 'Welcome To Halacar App'.tr(),
                  ),
                  TitleRow(title: 'Phone'.tr(), icon: Icons.phone),
                  AppSizedBox.h1,
                  CodePickerTextField(
                    controller: _phoneController,
                    initCountryCode: phoneKey,
                    onInputChanged: (value) {
                      phoneKey = value.countryCode;
                      print("phonekey $phoneKey");
                    },
                  ),
                  AppSizedBox.h2,
                  TitleRow(title: 'Password'.tr(), icon: Icons.lock),
                  AppSizedBox.h1,
                  CustomTextField(
                    controller: _passwordController,
                    hint: 'password...'.tr(),
                    type: TextInputType.visiblePassword,
                    validator: Validations.passwordValidation,
                  ),
                  AppSizedBox.h2,
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          Routes.forgetPasswordScreen,
                        );
                      },
                      child: Text(
                        'Forget Password?'.tr(),
                        style: AppTextStyle.subTitle.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  AppSizedBox.h3,
                  BlocConsumer<LoginCubit, LoginState>(
                    buildWhen: (previous, current) =>
                        current is LoginLoading ||
                        current is LoginSuccess ||
                        current is LoginError,
                    builder: (context, state) {
                      var cubit = LoginCubit.get(context);
                      return CustomButton(
                        isLoading: state is LoginLoading,
                        text: 'Login'.tr(),
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            cubit.login(
                              phoneKey + _phoneController.text,
                              _passwordController.text,
                            );
                          }
                        },
                      );
                    },
                    listener: (BuildContext context, LoginState state) {
                      if (state is LoginSuccess) {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          Routes.mainScreen,
                          (route) => false,
                        );
                      } else if (state is LoginError) {
                        CustomToast.show(
                          message: state.error,
                          type: ToastType.error,
                        );
                      }
                    },
                  ),
                  AppSizedBox.h2,
                  CustomButton(
                    text: 'Continue as Guest'.tr(),
                    onTap: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        Routes.mainScreen,
                        (route) => false,
                      );
                    },
                    butcolor: AppColors.black,
                    txtcolor: AppColors.primary,
                  ),
                  AppSizedBox.h3,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?".tr(),
                        style: AppTextStyle.subTitle.copyWith(
                          color: AppColors.black.withValues(alpha: 0.7),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, Routes.registerScreen);
                        },
                        child: Text(
                          'Sign Up'.tr(),
                          style: AppTextStyle.subTitle.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  AppSizedBox.h3,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
