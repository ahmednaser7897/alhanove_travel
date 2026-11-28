import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/helpers/date_time_format_helper.dart';
import '../../../../core/text_style.dart';
import '../../data/models/prayer_day_model.dart';
import 'prayer_name_label.dart';

/// White card listing the day's six times; the next prayer is highlighted.
class PrayerListCard extends StatelessWidget {
  const PrayerListCard({super.key, required this.day});

  final PrayerDayModel day;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(5.5.w);
    return Container(
      padding: EdgeInsets.all(1.6.w),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.82),
        borderRadius: radius,
        border: Border.all(color: AppColors.white.withValues(alpha: 0.92)),
        boxShadow: [
          BoxShadow(
            color: AppColors.textMain.withValues(alpha: 0.08),
            offset: Offset(0, 3.2.w),
            blurRadius: 5.5.w,
            spreadRadius: -1.4.w,
          ),
        ],
      ),
      child: Column(
        children: [
          for (final item in day.items)
            _PrayerRow(item: item, isNext: item.name == day.next.name),
        ],
      ),
    );
  }
}

class _PrayerRow extends StatelessWidget {
  const _PrayerRow({required this.item, required this.isNext});

  final PrayerTimeItem item;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    final bool isAr = context.locale.languageCode == 'ar';
    final Color nameColor = isNext ? AppColors.ctaGradientEnd : AppColors.textMain;
    return Container(
      height: 13.2.w,
      padding: EdgeInsets.symmetric(horizontal: 2.7.w),
      decoration: BoxDecoration(
        color: isNext ? AppColors.accentRed.withValues(alpha: 0.08) : null,
        borderRadius: BorderRadius.circular(4.1.w),
      ),
      child: Row(
        children: [
          _IconTile(icon: item.name.icon, isNext: isNext),
          SizedBox(width: 2.7.w),
          PrayerNameLabel(
            prayer: item.name,
            height: 6.8.w,
            color: nameColor,
            fontSize: 13.9.sp,
          ),
          if (isNext) ...[SizedBox(width: 2.7.w), const _NextBadge()],
          const Spacer(),
          Text(
            DateTimeFormatHelper.time(item.time, isArabic: isAr),
            style: AppTextStyle.title.copyWith(
              color: nameColor,
              fontSize: 13.9.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: 2.7.w),
          // Sunrise has no alert, but keeps the space so the times line up.
          Visibility(
            visible: item.name.hasAlert,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: const _BellButton(),
          ),
        ],
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon, required this.isNext});

  final String icon;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8.2.w,
      height: 8.2.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(2.7.w),
        color: isNext ? null : AppColors.textMain.withValues(alpha: 0.05),
        gradient: isNext
            ? const LinearGradient(
                begin: AlignmentDirectional.centerEnd,
                end: AlignmentDirectional.centerStart,
                colors: [AppColors.primaryLight, AppColors.ctaGradientEnd],
              )
            : null,
      ),
      child: SvgPicture.asset(
        icon,
        width: 4.1.w,
        height: 4.1.w,
        colorFilter: ColorFilter.mode(
          isNext ? AppColors.white : AppColors.textMain,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}

class _NextBadge extends StatelessWidget {
  const _NextBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4.8.w,
      padding: EdgeInsets.symmetric(horizontal: 1.8.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.accentRed,
        borderRadius: BorderRadius.circular(2.4.w),
      ),
      child: Text(
        'Upcoming'.tr(),
        style: AppTextStyle.body.copyWith(
          color: AppColors.white,
          fontSize: 9.6.sp,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8.6.w,
      height: 8.6.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.accentRed.withValues(alpha: 0.08),
      ),
      child: SvgPicture.asset(
        AppAssets.bellOutline,
        height: 3.4.w,
        colorFilter: const ColorFilter.mode(
          AppColors.accentRed,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
