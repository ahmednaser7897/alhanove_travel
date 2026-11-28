// ignore_for_file: use_build_context_synchronously

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'
    show BlocBuilder, BlocListener, BlocProvider;
import 'package:alhanove_travel/core/app_assets.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/app_sized_box.dart';
import 'package:alhanove_travel/core/app_validation.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/core/text_style.dart';
import 'package:alhanove_travel/core/app_router.dart';
import 'package:alhanove_travel/features/auth/controller/login_cubit.dart';
import 'package:alhanove_travel/features/componnents/custom_button.dart';
import 'package:alhanove_travel/features/componnents/custom_text_field.dart';
import 'package:alhanove_travel/features/componnents/show_app_toast.dart';
import '../../../../core/app_cubit/app_cubit.dart';
import '../../../../core/app_cubit/app_state.dart';

import '../../../../data/storage/local/app_prefs.dart';
import '../../../componnents/show_bottom_sheet.dart';
import '../../controller/more_cubit.dart';
import '../../controller/more_state.dart';
import '../../data/models/delete_account_request_model.dart';
import '../widgets/more_item_tile.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  void _showDeleteAccountDialog(BuildContext context) {
    final moreCubit = MoreScreenCubit.get(context);
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showAppBottomSheet(
      context: context,
      title: 'Delete Account'.tr(),
      body: BlocProvider.value(
        value: moreCubit,
        child: BlocBuilder<MoreScreenCubit, MoreScreenState>(
          builder: (context, state) {
            return Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Are you sure you want to delete your account? This action cannot be undone.'
                        .tr(),
                    style: AppTextStyle.body.copyWith(color: AppColors.error),
                    textAlign: TextAlign.center,
                  ),
                  AppSizedBox.h2,
                  Text(
                    "${'Enter your password to confirm'.tr()}:",
                    style: AppTextStyle.subTitle,
                  ),
                  AppSizedBox.h1,
                  CustomTextField(
                    controller: passwordController,
                    hint: 'Current Password'.tr(),
                    type: TextInputType.visiblePassword,
                    validator: Validations.normalValidation,
                  ),
                  AppSizedBox.h3,
                  CustomButton(
                    isLoading: state is DeleteAccountLoading,
                    text: 'Delete Account'.tr(),
                    butcolor: AppColors.error,
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        moreCubit.deleteAccount(
                          DeleteAccountRequestModel(
                            currentPassword: passwordController.text,
                          ),
                        );
                      }
                    },
                  ),
                  AppSizedBox.h1,
                  CustomButton(
                    text: 'Cancel'.tr(),
                    butcolor: AppColors.black,
                    txtcolor: AppColors.primary,
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showLanguageDialog() {
    showAppBottomSheet(
      context: context,
      title: 'Change Language'.tr(),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildLangOption(
            'English'.tr(),
            'en',
            context.locale.languageCode == 'en',
          ),
          const SizedBox(height: 12),
          _buildLangOption(
            'العربية'.tr(),
            'ar',
            context.locale.languageCode == 'ar',
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Confirm'.tr(), style: AppTextStyle.button),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLangOption(String label, String code, bool isSelected) {
    return InkWell(
      onTap: () {
        getIt<AppCubit>().changeLang(code);

        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.05)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : AppColors.primary.withValues(alpha: 0.1),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextStyle.title),
            if (isSelected)
              const Icon(Icons.check_circle_rounded, color: AppColors.primary)
            else
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MoreScreenCubit>(),
      child: BlocListener<MoreScreenCubit, MoreScreenState>(
        listener: (context, moreState) {
          if (moreState is DeleteAccountLoaded) {
            CustomToast.show(
              message: moreState.message,
              type: ToastType.success,
            );
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.loginScreen,
              (route) => false,
            );
          } else if (moreState is DeleteAccountError) {
            CustomToast.show(message: moreState.error, type: ToastType.error);
          }
        },
        child: BlocBuilder<AppCubit, AppState>(
          builder: (context, state) {
            return Scaffold(
             
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.miniEndDocked,
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.primaryDark],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Image.asset(AppAssets.appLogo, width: 40),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Al Hanove Travel'.tr(),
                                  style: AppTextStyle.subHeadline.copyWith(
                                    color: AppColors.white,
                                  ),
                                ),
                                Text(
                                  'Everything you need about the company'.tr(),
                                  style: AppTextStyle.smallBody.copyWith(
                                    color: AppColors.white.withValues(
                                      alpha: 0.8,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // List Items
                    if (getIt<AppPreferences>().isUserLogin) ...[
                      MoreItemTile(
                        title: 'Profile'.tr(),
                        subtitle: 'Profile details'.tr(),
                        iconPath: AppAssets.profile1,
                        onTap: () =>
                            Navigator.pushNamed(context, Routes.profile),
                      ),
                      
                    ],
                    
                    MoreItemTile(
                      title: 'Change Language'.tr(),
                      subtitle: 'Arabic / English'.tr(),
                      iconPath: AppAssets.language,
                      onTap: _showLanguageDialog,
                    ),
                    if (getIt<AppPreferences>().isUserLogin)
                      Builder(
                        builder: (context) {
                          return MoreItemTile(
                            title: 'Delete Account'.tr(),
                            subtitle: 'Permanently delete your account'.tr(),
                            iconPath: AppAssets.delete,
                            onTap: () => _showDeleteAccountDialog(context),
                          );
                        },
                      ),
                    BlocProvider(
                      create: (context) => getIt<LoginCubit>(),
                      child: BlocListener<LoginCubit, LoginState>(
                        listener: (context, state) async {
                          if (state is LogoutSuccess) {
                            await Navigator.pushNamedAndRemoveUntil(
                              context,
                              Routes.loginScreen,
                              (route) => false,
                            );
                          }
                        },
                        child: Builder(
                          builder: (context) {
                            return CustomButton(
                              isLoading: state is LogoutLoading,
                              text: getIt<AppPreferences>().isUserLogin
                                  ? 'Logout'.tr()
                                  : 'Login'.tr(),
                              onTap: () async {
                                if (getIt<AppPreferences>().isUserLogin) {
                                  await LoginCubit.get(context).logout();
                                } else {
                                  await Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    Routes.loginScreen,
                                    (route) => false,
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ),

                    ),
                    AppSizedBox.h2,
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "copyright_start".tr(),
                            style: AppTextStyle.smallBody.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: " ${"ProMix Gate".tr()} ",
                            style: AppTextStyle.smallBody.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: "copyright_end".tr(),
                            style: AppTextStyle.smallBody.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    AppSizedBox.h4,
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
