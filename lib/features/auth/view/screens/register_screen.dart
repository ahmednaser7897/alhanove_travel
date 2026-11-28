import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/app_sized_box.dart';
import 'package:alhanove_travel/core/app_validation.dart';
import 'package:alhanove_travel/core/constants.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/features/auth/controller/login_cubit.dart';
import 'package:alhanove_travel/features/auth/data/model/user_register_request.dart';
import 'package:alhanove_travel/features/auth/view/widgets/title_row.dart';
import 'package:alhanove_travel/features/componnents/code_picker_textfield.dart';
import 'package:alhanove_travel/features/componnents/custom_button.dart';
import 'package:alhanove_travel/features/componnents/custom_text_field.dart';

import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/custom_app_bar.dart';
import '../../../componnents/show_app_toast.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  String phoneKey = Constants.supportedPhoneCodes.first;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    // _passwordController.text = "12345678";
    // _nameController.text = "Ahmed Naser";
    // _cityController.text = "cairo";
    // _phoneController.text = "1121362555";
    // _confirmPasswordController.text = "12345678";
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginCubit>(),
      child: Scaffold(
        appBar: CustomAppBar(title: 'Register'.tr()),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TitleRow(title: 'Name'.tr(), icon: Icons.person),
                  AppSizedBox.h1,
                  CustomTextField(
                    controller: _nameController,
                    hint: 'Name...'.tr(),
                    type: TextInputType.name,
                    validator: Validations.normalValidation,
                  ),
                  AppSizedBox.h2,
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
                  TitleRow(title: 'City'.tr(), icon: Icons.location_city),
                  AppSizedBox.h1,
                  CustomTextField(
                    controller: _cityController,
                    hint: 'City...'.tr(),
                    type: TextInputType.text,
                    validator: Validations.normalValidation,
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
                  TitleRow(title: 'Confirm Password'.tr(), icon: Icons.lock),
                  AppSizedBox.h1,
                  CustomTextField(
                    controller: _confirmPasswordController,
                    hint: 'confirm password...'.tr(),
                    type: TextInputType.visiblePassword,
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return 'This field is required'.tr();
                      } else if (val != _passwordController.text) {
                        return 'Passwords do not match'.tr();
                      }
                      return null;
                    },
                  ),
                  AppSizedBox.h4,
                  BlocConsumer<LoginCubit, LoginState>(
                    buildWhen: (previous, current) =>
                        current is RegisterLoading ||
                        current is RegisterSuccess ||
                        current is RegisterError,
                    builder: (context, state) {
                      var cubit = LoginCubit.get(context);
                      return CustomButton(
                        isLoading: state is RegisterLoading,
                        text: 'Register'.tr(),
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            var model = UserRegisterRequestModel(
                              name: _nameController.text,
                              phone: phoneKey + _phoneController.text,
                              city: _cityController.text,
                              password: _passwordController.text,
                              passwordConfirmation:
                                  _confirmPasswordController.text,
                              deviceName: Platform.isAndroid
                                  ? "ANDROID"
                                  : "IOS",
                            );
                            print(
                              "=============== Order Model ===============",
                            );
                            print(model.toJson().toString());
                            print(
                              "===============  Order Model ===============",
                            );
                            cubit.register(model);
                          }
                        },
                      );
                    },
                    listener: (BuildContext context, LoginState state) {
                      if (state is RegisterSuccess) {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          Routes.mainScreen,
                          (route) => false,
                        );
                      } else if (state is RegisterError) {
                        CustomToast.show(
                          message: state.error,
                          type: ToastType.error,
                        );
                      }
                    },
                  ),
                  AppSizedBox.h3,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?'.tr(),
                        style: AppTextStyle.subTitle.copyWith(
                          color: AppColors.black.withValues(alpha: 0.7),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Login'.tr(),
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
