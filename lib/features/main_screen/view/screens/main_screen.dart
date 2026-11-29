import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_cubit/app_cubit.dart';
import '../../../../core/app_cubit/app_state.dart';
import '../../../../core/di/di.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/internet_check_screen.dart';
import '../../controller/main_screen_cubit.dart';
import '../../controller/main_screen_state.dart';
import '../../../componnents/custom_fab.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MainScreenCubit>(),
      child: BlocBuilder<AppCubit, AppState>(
        builder: (context, state) {
          return BlocConsumer<MainScreenCubit, MainScreenState>(
            listener: (context, state) {},
            builder: (context, state) {
              var cubit = MainScreenCubit.get(context);
              return InternetCheckWidget(
                child: Scaffold(
                  // The nav bar floats over the page, as in Figma.
                  extendBody: true,
                  body: Column(
                    children: [
                      // Home draws its own header over its photo background.
                      // if (cubit.index != 0)
                      //   Padding(
                      //     padding: EdgeInsets.only(
                      //       top: MediaQuery.of(context).padding.top,
                      //     ),
                      //     child: const HomeHeader(),
                      //   ),
                      Expanded(child: cubit.screens[cubit.index]),
                    ],
                  ),
                  bottomNavigationBar: _navBar(context, cubit),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// Figma: frosted tab pill (google_nav_bar) plus the red emergency button.
  /// The selected tab is a red pill with its icon and title in a row; the
  /// others show the title under the icon. Both looks are drawn in [GButton.leading].
  Widget _navBar(BuildContext context, MainScreenCubit cubit) {
    final BorderRadius pill = BorderRadius.circular(12.w);
    final double tabHeight = 13.w;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 3.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Tabs ──
          Container(
            decoration: BoxDecoration(
              borderRadius: pill,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.25),
                  blurRadius: 12.6.w,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: pill,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 2.8.w, sigmaY: 2.8.w),
                child: Container(
                  height: 14.w,
                  padding: EdgeInsetsDirectional.fromSTEB(0.2.w, 0.2.w, 1.5.w, 0.2.w),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.55),
                    borderRadius: pill,
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  child: GNav(
                    selectedIndex: cubit.index,
                    onTabChange: cubit.changeMainScreen,
                    mainAxisAlignment: MainAxisAlignment.start,
                    duration: const Duration(milliseconds: 300),
                    haptic: false,
                    tabBorderRadius: tabHeight / 2,
                    tabs: [
                      for (int i = 0; i < cubit.titles.length; i++)
                        GButton(
                          icon: Icons.circle, // unused, [leading] is drawn instead
                          padding: EdgeInsets.symmetric(
                            horizontal: i == cubit.index ? 4.w : 3.5.w,
                          ),
                          backgroundGradient: i == cubit.index
                              ? const LinearGradient(
                                  begin: AlignmentDirectional.centerEnd,
                                  end: AlignmentDirectional.centerStart,
                                  colors: [
                                    AppColors.primaryLight,
                                    AppColors.ctaGradientEnd,
                                  ],
                                )
                              : null,
                          leading: SizedBox(
                            height: tabHeight,
                            child: i == cubit.index
                                ? Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _tabIcon(cubit, i, AppColors.white),
                                      SizedBox(width: 1.5.w),
                                      Text(
                                        cubit.titles[i].tr(),
                                        style: AppTextStyle.title.copyWith(
                                          color: AppColors.white,
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.bold
                                        ),
                                      ),
                                    ],
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      _tabIcon(cubit, i, AppColors.textSecondary),
                                      SizedBox(height: 0.8.w),
                                      Text(
                                        cubit.titles[i].tr(),
                                        style: AppTextStyle.body.copyWith(
                                          color: AppColors.textSecondary,
                                          fontSize: 10.5.sp,
                                          height: 1.2,
                                          fontWeight: FontWeight.bold
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // The emergency button pulses at ~1.6x, so leave room for its scale.
          SizedBox(width: 10.w),

          // ── Emergency ──
          PulsingWidget(
            tween: Tween(begin: 1.54, end: 1.64),
            duration: const Duration(milliseconds: 700),  
            child: Container(
              width: 11.w,
              height: 11.w,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentRed,

              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(AppAssets.siren, height: 3.w),
                  const SizedBox(height: 1,),
                  Text(
                    'Emergency'.tr(),
                    maxLines: 1,
                    style: AppTextStyle.body.copyWith(
                      color: AppColors.white,
                      fontSize: 8.sp,
                      height: 1.3,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabIcon(MainScreenCubit cubit, int i, Color color) => SvgPicture.asset(
    cubit.logos[i],
    height: cubit.logoHeights[i].w,
    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
  );
}
