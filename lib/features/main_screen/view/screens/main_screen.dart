import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/app_sized_box.dart';
import 'package:alhanove_travel/core/extensions.dart';
import 'package:alhanove_travel/core/text_style.dart';
import 'package:alhanove_travel/features/componnents/app_asset_image.dart';
import 'package:alhanove_travel/features/componnents/login_dialog.dart';

import '../../../../core/app_cubit/app_cubit.dart';
import '../../../../core/app_cubit/app_state.dart';
import '../../../../core/di/di.dart';
import '../../../componnents/custom_fab.dart';
import '../../../componnents/internet_check_screen.dart';
import '../widgets/header_widget.dart';
import '../../controller/main_screen_cubit.dart';
import '../../controller/main_screen_state.dart';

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
                  body: Column(
                    children: [
                      // Home draws its own header over its photo background.
                      if (cubit.index != 0)
                        Padding( 
                        padding: EdgeInsets.only(
                          top: MediaQuery.of(context).padding.top,
                        ),
                        child: const HomeHeader(),
                      ),
                      Expanded(child: cubit.screens[cubit.index]),
                    ],
                  ),
                  floatingActionButton: PulsingWidget(
                    tween: Tween(begin: 1.54, end: 1.64),
                    duration: const Duration(milliseconds: 700),
                    child: InkWell(
                      onTap: () {
                        LoginRequiredDialog.show(
                          onTap: () {
                            // Navigator.pushNamed(
                            //   context,
                            //   Routes.purchaseRequestScreen,
                            // );
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(
                          color: AppColors.backGround2,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.add,
                          size: 20,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  ),
                  floatingActionButtonLocation:
                      FloatingActionButtonLocation.centerDocked,
                  bottomNavigationBar: BlocBuilder<AppCubit, AppState>(
                    builder: (context, state) {
                      return AnimatedBottomNavigationBar.builder(
                        backgroundColor: AppColors.backGround2,
                        height: 8.h,
                        itemCount: cubit.screens.length,

                        tabBuilder: (int index, bool isActive) {
                          return Padding(
                            padding: EdgeInsets.only(top: 1.h),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                AppAssetImage(
                                  uri: cubit.logos[index],
                                  height: 6.w,
                                  width: 6.w,
                                  color: isActive
                                      ? AppColors.primary
                                      : AppColors.black,
                                ),
                                AppSizedBox.h05,
                                Text(
                                  cubit.titles[index].tr(),
                                  style: AppTextStyle.smallBody.copyWith(
                                    color: isActive
                                        ? AppColors.primary
                                        : AppColors.black,
                                    fontSize: 10.sp,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          );
                        },
                        activeIndex: cubit.index,
                        splashSpeedInMilliseconds: 0,
                        notchSmoothness: NotchSmoothness.smoothEdge,
                        gapLocation: GapLocation.center,
                        leftCornerRadius: 20,
                        rightCornerRadius: 20,
                        onTap: (index) {
                          cubit.changeMainScreen(index);
                        },
                        notchMargin: 20,
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
