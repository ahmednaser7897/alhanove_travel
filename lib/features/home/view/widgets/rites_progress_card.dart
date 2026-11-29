import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/helpers/localized_digits.dart';
import '../../../../core/text_style.dart';

/// Dark card with the progress ring, the next step and the "Follow" button.
/// [nextTitle] is null when every step is done.
class RitesProgressCard extends StatelessWidget {
  const RitesProgressCard({
    super.key,
    required this.done,
    required this.total,
    this.nextTitle,
    this.onFollow,
    this.margin,
  });

  final int done;
  final int total;
  final String? nextTitle;
  final VoidCallback? onFollow;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final bool isAr = context.locale.languageCode == 'ar';
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final double progress = done / total;

    return Container(
      height: 23.6.w,
      margin: margin,
      padding: EdgeInsets.symmetric(horizontal: 3.6.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.5.w),
        gradient: const LinearGradient(
          begin: AlignmentDirectional.topEnd,
          end: AlignmentDirectional.bottomStart,
          colors: [AppColors.progressCardStart, AppColors.darkSurface],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkSurface.withValues(alpha: 0.3),
            offset: Offset(0, 4.1.w),
            blurRadius: 6.8.w,
            spreadRadius: -2.7.w,
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 15.w,
            height: 15.w,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 1.4.w,
                  color: AppColors.goldSoft,
                  backgroundColor: AppColors.white.withValues(alpha: 0.2),
                ),
                Center(
                  child: Text(
                    '${(progress * 100).round()}${isAr ? '٪' : '%'}'
                        .localizedDigits(isAr),
                    style: AppTextStyle.title.copyWith(
                      color: AppColors.white,
                      fontSize: 13.9.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 3.6.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hajj · Tamattu, 8 – 13 Dhul Hijjah'.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.body.copyWith(
                    color: AppColors.white.withValues(alpha: 0.7),
                    fontSize: 9.6.sp,
                  ),
                ),
                Text(
                  nextTitle == null
                      ? 'All steps are done'.tr()
                      : 'Next step: {}'.tr(args: [nextTitle!]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.title.copyWith(
                    color: AppColors.white,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '{} of {} steps'
                      .tr(args: ['$done', '$total'])
                      .localizedDigits(isAr),
                  style: AppTextStyle.body.copyWith(
                    color: AppColors.goldSoft,
                    fontSize: 10.4.sp,
                  ),
                ),
              ],
            ),
          ),
          if (nextTitle != null)
            GestureDetector(
              onTap: onFollow,
              child: Container(
                height: 8.2.w,
                padding: EdgeInsets.symmetric(horizontal: 3.2.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.1.w),
                  gradient: const LinearGradient(
                    begin: AlignmentDirectional.centerEnd,
                    end: AlignmentDirectional.centerStart,
                    colors: [AppColors.primaryLight, AppColors.ctaGradientEnd],
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      'Follow'.tr(),
                      style: AppTextStyle.title.copyWith(
                        color: AppColors.white,
                        fontSize: 11.3.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 1.4.w),
                    // The arrow asset points right; forward is the end side.
                    Transform.flip(
                      flipX: isRtl,
                      child: SvgPicture.asset(
                        AppAssets.arrowBack,
                        height: 3.w,
                        colorFilter: const ColorFilter.mode(
                          AppColors.white,
                          BlendMode.srcIn,
                        ),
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
}
