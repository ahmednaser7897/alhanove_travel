import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/app_sized_box.dart';
import 'package:alhanove_travel/core/constants.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/core/extensions.dart';
import 'package:alhanove_travel/core/text_style.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:alhanove_travel/features/auth/data/model/user_model.dart';
import 'package:alhanove_travel/features/auth/data/model/user_register_request.dart';
import 'package:alhanove_travel/features/componnents/code_picker_textfield.dart';
import 'package:alhanove_travel/features/componnents/show_app_toast.dart';
import '../../../../core/app_validation.dart';
import '../../../componnents/custom_app_bar.dart';
import '../../../componnents/custom_button.dart';
import '../../../componnents/custom_text_field.dart';
import '../../controller/more_cubit.dart';
import '../../controller/more_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MoreScreenCubit>(),
      child: const _ProfileScreenView(),
    );
  }
}

class _ProfileScreenView extends StatefulWidget {
  const _ProfileScreenView();

  @override
  State<_ProfileScreenView> createState() => _ProfileScreenViewState();
}

class _ProfileScreenViewState extends State<_ProfileScreenView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  //TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  late String phoneKey;

  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    loadUserData();
    super.initState();
  }

  void loadUserData() {
    UserModel? user = getIt<AppPreferences>().loadUserData;
    print("UserModel");
    print(user?.toJson());
    nameController.text = user?.name.orEmpty() ?? '';
    phoneController.text = Constants.getPhoneWithOutCode(
      user?.phone.orEmpty() ?? '',
    );
    //emailController.text = user?.email.orEmpty() ?? '';
    cityController.text = user?.city.orEmpty() ?? '';
    phoneKey = Constants.getPhoneCode(user?.phone.orEmpty() ?? '');
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    //emailController.dispose();
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Profile'.tr()),
      body: BlocListener<MoreScreenCubit, MoreScreenState>(
        listener: (context, state) {
          if (state is UpdateProfileLoaded) {
            CustomToast.show(message: "Updated Profile Successfully".tr());
            loadUserData();
            setState(() {});
          } else if (state is UpdateProfileError) {
            CustomToast.show(message: state.error);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                titleRow('Full Name', Icons.person),
                AppSizedBox.h1,
                CustomTextField(
                  controller: nameController,
                  hint: 'Name...'.tr(),
                  type: TextInputType.name,
                  validator: Validations.normalValidation,
                ),
                AppSizedBox.h2,
                titleRow('Phone Number', Icons.phone),
                AppSizedBox.h1,
                CodePickerTextField(
                  enabled: false,
                  initCountryCode: phoneKey,
                  controller: phoneController,
                  onInputChanged: (value) {
                    print(value.completeNumber);
                    print(value.countryCode);
                    print(value.countryISOCode);
                    print(value.number);
                  },
                ),
                AppSizedBox.h2,
                // titleRow('Email', Icons.email),
                // AppSizedBox.h1,
                // CustomTextField(
                //   controller: emailController,
                //   hint: 'Email...'.tr(),
                //   type: TextInputType.emailAddress,
                //   validator: Validations.emailValidation,
                // ),
                // AppSizedBox.h2,
                titleRow('City', Icons.location_city),
                AppSizedBox.h1,
                CustomTextField(
                  controller: cityController,
                  hint: 'City...'.tr(),
                  type: TextInputType.text,
                  validator: Validations.normalValidation,
                ),
                const Spacer(),
                BlocBuilder<MoreScreenCubit, MoreScreenState>(
                  buildWhen: (previous, current) =>
                      current is UpdateProfileLoading ||
                      current is UpdateProfileLoaded ||
                      current is UpdateProfileError,

                  builder: (context, sendState) {
                    return CustomButton(
                      isLoading: sendState is UpdateProfileLoading,
                      text: 'Update'.tr(),
                      onTap: () {
                        var cubit = MoreScreenCubit.get(context);
                        if (_formKey.currentState!.validate()) {
                          final request = UserRegisterRequestModel(
                            name: nameController.text,
                            //phone: phoneKey + phoneController.text,
                            //email: emailController.text,
                            city: cityController.text,
                          );
                          cubit.updateProfile(request);
                        }
                      },
                    );
                  },
                ),
                AppSizedBox.h4,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row titleRow(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.black),
        AppSizedBox.w2,
        Text(title.tr(), style: AppTextStyle.body),
        const Spacer(),
      ],
    );
  }
}
