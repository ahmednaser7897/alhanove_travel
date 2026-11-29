import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/constants.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';

/// Red photo card: rituals guide chip, Talbiyah, title and "learn" button.
class RitualsCard extends StatelessWidget {
  const RitualsCard({super.key, this.onLearnTap});

  final VoidCallback? onLearnTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(6.4.w);
    return Container(
      height: 48.w,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: AppColors.darkSurface.withValues(alpha: 0.3),
            offset: Offset(0, 4.w),
            blurRadius: 7.w,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const AppAssetImage(uri: AppAssets.ritualsCardBg, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.55, 1],
                  colors: [
                    AppColors.accentRed.withValues(alpha: 0.30),
                    AppColors.ritualsScrimEnd.withValues(alpha: 0.78),
                    AppColors.ritualsScrimEnd.withValues(alpha: 0.95),
                  ],
                ),
              ),
            ),
            PositionedDirectional(
              end: 4.1.w,
              top: 3.6.w,
              child: AppAssetImage(
                uri: AppAssets.appLogo,
                width: 15.w,
                height: 14.3.w,
                fit: BoxFit.contain,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(4.1.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, Routes.ritualsHub),
                    child: _GlassChip(text: 'Rituals guide'.tr()),
                  ),
                  const Spacer(),
                  Text(
                    'Labbaik Allahumma Labbaik'.tr(),
                    style: AppTextStyle.title.copyWith(
                      fontFamily: Constants.amiriFont,
                      color: AppColors.talbiyahGold,
                      fontSize: 19.1.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  Text(
                    'Hajj and Umrah step by step'.tr(),
                    style: AppTextStyle.headline.copyWith(
                      color: AppColors.white,
                      fontSize: 18.3.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 2.7.w),
                  _LearnButton(
                    onTap:
                        onLearnTap ??
                        () => Navigator.pushNamed(context, Routes.ritualsHub),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassChip extends StatelessWidget {
  const _GlassChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(3.6.w);
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 1.1.w, sigmaY: 1.1.w),
        child: Container(
          height: 7.3.w,
          width: 30.w,
          padding: EdgeInsets.symmetric(horizontal: 2.7.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.18),
            borderRadius: radius,
            border: Border.all(color: AppColors.white.withValues(alpha: 0.32)),
          ),
          child: Text(
            text,
            style: AppTextStyle.body.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _LearnButton extends StatelessWidget {
  const _LearnButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(5.w);
    return Material(
      color: AppColors.white,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Container(
          height: 10.w,
          padding: EdgeInsets.symmetric(horizontal: 3.6.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(AppAssets.bookOpen, height: 3.6.w),
              SizedBox(width: 1.8.w),
              Text(
                'Learn the rituals'.tr(),
                style: AppTextStyle.title.copyWith(
                  color: AppColors.primary,
                  fontSize: 11.3.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
