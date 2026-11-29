import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/helpers/localized_digits.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../data/models/rite_model.dart';

/// One Hajj step on the road: round photo with its number and a frosted label.
/// Even steps put the photo first, odd steps put it after the label.
class RiteStepTile extends StatelessWidget {
  const RiteStepTile({
    super.key,
    required this.index,
    required this.isNext,
    required this.isDone,
    this.onTap,
  });

  final int index;
  final bool isNext;
  final bool isDone;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final RiteModel rite = RiteModel.hajj[index];
    final Widget photo = _photo(rite, context.locale.languageCode == 'ar');
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (index.isEven) ...[photo, SizedBox(width: 2.7.w)],
          _label(rite),
          if (index.isOdd) ...[SizedBox(width: 2.7.w), photo],
        ],
      ),
    );
  }

  Widget _label(RiteModel rite) {
    final BorderRadius radius = BorderRadius.circular(3.6.w);
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 1.1.w, sigmaY: 1.1.w),
        child: Container(
          width: 34.5.w,
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.3.w),
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.82),
            borderRadius: radius,
            border: Border.all(color: AppColors.white.withValues(alpha: 0.92)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rite.date.tr(),
                style: AppTextStyle.body.copyWith(
                  color: AppColors.primary,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                rite.title.tr(),
                style: AppTextStyle.title.copyWith(
                  color: AppColors.textMain,
                  fontSize: 13.9.sp,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              Text(
                rite.summary.tr(),
                style: AppTextStyle.body.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 10.sp,
                ),
              ),
              if (rite.counterChip != null)
                Container(
                  margin: EdgeInsets.only(top: 1.8.w),
                  padding: EdgeInsets.symmetric(horizontal: 1.8.w, vertical: 0.5.w),
                  decoration: BoxDecoration(
                    color: AppColors.accentRed.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(2.5.w),
                  ),
                  child: Text(
                    rite.counterChip!.tr(),
                    style: AppTextStyle.body.copyWith(
                      color: AppColors.ctaGradientEnd,
                      fontSize: 9.6.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Round step photo with its number badge; the next step gets a red ring.
  Widget _photo(RiteModel rite, bool isAr) {
    final bool red = isNext || isDone;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 17.3.w,
          height: 17.3.w,
          padding: EdgeInsets.all(0.45.w),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isNext ? null : AppColors.white,
            gradient: isNext
                ? const LinearGradient(
                    colors: [AppColors.primaryLight, AppColors.ctaGradientEnd],
                  )
                : null,
            boxShadow: [
              BoxShadow(
                color: isNext
                    ? AppColors.accentRed.withValues(alpha: 0.35)
                    : AppColors.textMain.withValues(alpha: 0.18),
                offset: Offset(0, isNext ? 0 : 2.7.w),
                blurRadius: 4.1.w,
                spreadRadius: isNext ? 0.9.w : -1.8.w,
              ),
            ],
          ),
          child: ClipOval(
            child: Opacity(
              opacity: isNext ? 1 : 0.85,
              child: AppAssetImage(uri: rite.image, fit: BoxFit.cover),
            ),
          ),
        ),
        Positioned(
          left: -0.9.w,
          bottom: -0.9.w,
          child: Container(
            width: 6.4.w,
            height: 6.4.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: red ? AppColors.accentRed : AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.15),
                  offset: Offset(0, 0.9.w),
                  blurRadius: 2.3.w,
                ),
              ],
            ),
            child: Text(
              '${index + 1}'.localizedDigits(isAr),
              style: AppTextStyle.title.copyWith(
                color: red ? AppColors.white : AppColors.textMain,
                fontSize: 11.3.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
