import 'package:alhanove_travel/core/app_cubit/app_cubit.dart';
import 'package:alhanove_travel/core/app_cubit/app_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../../componnents/custom_button.dart';
import '../widgets/logo_tile.dart';
import '../widgets/top_chips.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
/// Figma: AR - Launch – Logo. Makkah photo, logo, app name and the start CTA.
/// Moves on to onboarding by itself after a short delay, or on CTA tap.
class LaunchScreen extends StatefulWidget {
  const LaunchScreen({super.key});

  @override
  State<LaunchScreen> createState() => _LaunchScreenState();
}

class _LaunchScreenState extends State<LaunchScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _goToOnboarding() {
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    Navigator.pushReplacementNamed(context, Routes.onBoarding);
  }

  void _goToLogin() {
    //Navigator.pushNamed(context, Routes.loginScreen);
  }

  void _continueAsGuest() {
    // Navigator.pushNamedAndRemoveUntil(
    //   context,
    //   Routes.mainScreen,
    //   (route) => false,
    // );
  }

  @override
  Widget build(BuildContext context) {
    final List<Shadow> textShadow = [
      Shadow(
        color: AppColors.black.withValues(alpha: 0.35),
        offset: Offset(0, 0.45.w),
        blurRadius: 2.7.w,
      ),
    ];
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            body: Stack(
              fit: StackFit.expand,
              children: [
                const AppAssetImage(
                  uri: AppAssets.launchMakkah,
                  fit: BoxFit.cover,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.3, 0.6, 1.0],
                      colors: [
                        AppColors.photoScrimDark.withValues(alpha: 0.55),
                        AppColors.photoScrimDark.withValues(alpha: 0.12),
                        AppColors.photoScrimDark.withValues(alpha: 0.35),
                        AppColors.photoScrimRed.withValues(alpha: 0.92),
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.5.w),
                    child: Column(
                      children: [
                        SizedBox(height: 2.h),
                        TopChips(onGuestTap: _continueAsGuest),
                        const Spacer(flex: 11),
                        LogoTile(size: 43.3.w),
                        Text(
                          'Al Hanove Travel'.tr(),
                          textAlign: TextAlign.center,
                          style: AppTextStyle.headline.copyWith(
                            color: AppColors.white,
                            fontSize: 27.8.sp,
                            fontWeight: FontWeight.w700,
                            height: 1.5,
                            shadows: textShadow,
                          ),
                        ),
                        Text(
                          'Labbaik Allahumma Labbaik · Your journey to the Two Holy Mosques starts here'
                              .tr(),
                          textAlign: TextAlign.center,
                          style: AppTextStyle.body.copyWith(
                            color: AppColors.white.withValues(alpha: 0.88),
                            fontSize: 13.9.sp,
                            height: 1.5,
                            shadows: textShadow,
                          ),
                        ),
                        const Spacer(flex: 10),
                        CustomButton(
                          text: 'Start your journey'.tr(),
                          onTap: _goToOnboarding,
                        ),
                        SizedBox(height: 1.5.h),
                        GestureDetector(
                          onTap: _goToLogin,
                          child: Text.rich(
                            TextSpan(
                              text: '${'Have an account?'.tr()} ',
                              children: [
                                TextSpan(
                                  text: 'Sign in'.tr(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                            style: AppTextStyle.title.copyWith(
                              color: AppColors.white.withValues(alpha: 0.9),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        SizedBox(height: 1.2.h),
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
