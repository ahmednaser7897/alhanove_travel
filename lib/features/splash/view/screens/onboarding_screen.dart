import 'package:alhanove_travel/core/app_cubit/app_cubit.dart';
import 'package:alhanove_travel/core/app_cubit/app_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../../componnents/custom_button.dart';
import '../widgets/benefit_card.dart';
import '../widgets/top_chips.dart';

/// Figma: AR - Onboarding – One Screen. Photo header, title and three benefits.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _goHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      Routes.mainScreen,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: AppColors.white,
            body: Stack(
              fit: StackFit.expand,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: AppAssetImage(
                    uri: AppAssets.onboardingScene,
                    width: 100.w,
                    height: 45.h,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.3, 0.45, 1.0],
                      colors: [
                        AppColors.white.withValues(alpha: 0),
                        AppColors.white.withValues(alpha: 0),
                        AppColors.white,
                        AppColors.white,
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 2.h),
                        TopChips(onGuestTap: () => _goHome(context)),
                        const Spacer(),
                        Text(
                          'Your whole journey in your hands'.tr(),
                          style: AppTextStyle.headline.copyWith(
                            color: AppColors.textMain,
                            fontSize: 22.6.sp,
                            fontWeight: FontWeight.w700,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 1.2.h),
                        Text(
                          'From the first day of Hajj until you return home'
                              .tr(),
                          style: AppTextStyle.body.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 13.sp,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 2.9.h),
                        BenefitCard(
                          icon: AppAssets.calendarIcon,
                          title: 'Your journey day by day'.tr(),
                          description:
                              'From Tarwiyah to the Farewell Tawaf: schedule, places and duas in one place.'
                                  .tr(),
                        ),
                        SizedBox(height: 1.2.h),
                        BenefitCard(
                          icon: AppAssets.busIcon,
                          title: 'Never miss the meeting point'.tr(),
                          description:
                              'Bus location and meeting point on the map, with a reminder before the time.'
                                  .tr(),
                        ),
                        SizedBox(height: 1.2.h),
                        BenefitCard(
                          icon: AppAssets.shieldIcon,
                          title: 'Your safety first, always'.tr(),
                          description:
                              'Three-level alerts, an SOS button that reaches your supervisor within seconds, and elderly mode.'
                                  .tr(),
                        ),
                        SizedBox(height: 2.5.h),
                        CustomButton(
                          text: 'Start now'.tr(),
                          onTap: () => _goHome(context),
                        ),
                        SizedBox(height: 2.5.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
