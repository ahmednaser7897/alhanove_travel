import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';

/// White card with a gold icon tile, a title and a short description (onboarding).
class BenefitCard extends StatelessWidget {
  const BenefitCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  final String icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 3.6.w, vertical: 1.5.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(4.5.w),
        border: Border.all(color: AppColors.cardBorder, width: 0.23.w),
        boxShadow: [
          BoxShadow(
            color: AppColors.textMain.withValues(alpha: 0.06),
            offset: Offset(0, 1.4.w),
            blurRadius: 4.1.w,
          ),
        ],
      ),
      child: Row(
        children: [
          _GoldIconTile(icon: icon),
          SizedBox(width: 2.7.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: AppTextStyle.title.copyWith(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMain,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 0.2.h),
                Text(
                  description,
                  style: AppTextStyle.body.copyWith(
                    fontSize: 11.sp,
                    color: AppColors.textSecondary,
                    height: 1.5,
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

class _GoldIconTile extends StatelessWidget {
  const _GoldIconTile({required this.icon});

  final String icon;

  @override
  Widget build(BuildContext context) {
    final double tileSize = 10.5.w;
    return Container(
      width: tileSize,
      height: tileSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: AppColors.goldTileGradient,
        borderRadius: BorderRadius.circular(3.2.w),
        border: Border.all(color: AppColors.goldBorder, width: 0.23.w),
        boxShadow: [
          BoxShadow(
            color: AppColors.goldShadow.withValues(alpha: 0.16),
            offset: Offset(0, 0.9.w),
            blurRadius: 2.7.w,
          ),
        ],
      ),
      child: SvgPicture.asset(
        icon,
        width: 3.6.w,
        colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
      ),
    );
  }
}
