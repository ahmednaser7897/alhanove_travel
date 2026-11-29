import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_sized_box.dart';
import '../../../../core/constants.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../../componnents/show_app_toast.dart';
import 'gold_gradient.dart';

/// Rituals hub hero: photo, gold Talbiyah and the Umrah / Hajj switch.
class RitualsHero extends StatelessWidget {
  const RitualsHero({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 75.w,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const AppAssetImage(uri: AppAssets.launchMakkah, fit: BoxFit.cover),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0, 0.4, 1],
                colors: [
                  AppColors.darkSurface.withValues(alpha: 0.55),
                  AppColors.darkSurface.withValues(alpha: 0.25),
                  AppColors.darkSurface.withValues(alpha: 0.85),
                ],
              ),
            ),
          ),
          PositionedDirectional(
            start: 5.5.w,
            end: 5.5.w,
            bottom: 14.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'The rituals guide step by step'.tr(),
                  style: AppTextStyle.body.copyWith(
                    color: AppColors.white.withValues(alpha: 0.85),
                    fontSize: 11.3.sp,
                  ),
                ),
                AppSizedBox.h2,
                GoldGradient(
                  child: Text(
                    'Labbaik Allahumma Labbaik'.tr(),
                    style: AppTextStyle.headline.copyWith(
                      fontFamily: Constants.amiriFont,
                      color: AppColors.white,
                      fontSize: 33.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                ),
                AppSizedBox.h1,
                // Umrah / Hajj switch (only Hajj has a guide for now).
                ClipRRect(
                  borderRadius: BorderRadius.circular(5.w),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 1.4.w, sigmaY: 1.4.w),
                    child: Container(
                      padding: EdgeInsets.all(0.9.w),
                      color: AppColors.white.withValues(alpha: 0.16),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final (label, selected) in [
                            ('Umrah', false),
                            ('Hajj', true),
                          ])
                            GestureDetector(
                              onTap: selected
                                  ? null
                                  : () => CustomToast.show(
                                      message: 'Umrah guide coming soon'.tr(),
                                      type: ToastType.info,
                                    ),
                              child: Container(
                                width: 15.9.w,
                                height: 8.2.w,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selected ? AppColors.white : null,
                                  borderRadius: BorderRadius.circular(4.1.w),
                                ),
                                child: Text(
                                  label.tr(),
                                  style: AppTextStyle.title.copyWith(
                                    color: selected
                                        ? AppColors.textMain
                                        : AppColors.white.withValues(alpha: 0.8),
                                    fontSize: 12.2.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
