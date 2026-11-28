import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/constants.dart';
import '../../../../core/extensions.dart';
import '../../../../core/helpers/date_time_format_helper.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../data/models/prayer_day_model.dart';
import 'gold_gradient.dart';
import 'prayer_name_label.dart';

/// Photo card: today's weekday and Hijri date, the next prayer in gold
/// calligraphy, its time, the countdown and progress since the last prayer.
class NextPrayerCard extends StatelessWidget {
  const NextPrayerCard({super.key, required this.day, required this.city});

  final PrayerDayModel day;
  final String city;

  @override
  Widget build(BuildContext context) {
    final bool isAr = context.locale.languageCode == 'ar';
    final BorderRadius radius = BorderRadius.circular(6.4.w);
    final TextStyle smallWhite = AppTextStyle.body.copyWith(
      color: AppColors.white.withValues(alpha: 0.8),
      fontSize: 10.4.sp,
    );
    return Container(
      height: 90.9.w,
      decoration: BoxDecoration(
        borderRadius: radius,
        color: AppColors.darkSurface,
        boxShadow: [
          BoxShadow(
            color: AppColors.darkSurface.withValues(alpha: 0.45),
            offset: Offset(0, 4.5.w),
            blurRadius: 7.7.w,
            spreadRadius: -2.3.w,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const AppAssetImage(uri: AppAssets.prayerHeroBg, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.22, 0.5, 0.92],
                  colors: [
                    AppColors.darkSurface.withValues(alpha: 0.45),
                    AppColors.darkSurface.withValues(alpha: 0),
                    AppColors.darkSurface.withValues(alpha: 0.2),
                    AppColors.darkSurface,
                  ],
                ),
              ),
            ),
            PositionedDirectional(
              end: 5.w,
              top: 4.5.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  GoldGradient(
                    child: Text(
                      DateTimeFormatHelper.weekday(day.now, isArabic: isAr),
                      style: AppTextStyle.headline.copyWith(
                        fontFamily: Constants.amiriFont,
                        color: AppColors.white,
                        fontSize: 22.6.sp,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        DateTimeFormatHelper.hijriDay(day.now, isArabic: isAr),
                        style: smallWhite,
                      ),
                      SizedBox(width: 1.4.w),
                      GoldGradient(
                        child: Text(
                          DateTimeFormatHelper.hijriMonth(day.now, isArabic: isAr),
                          style: AppTextStyle.title.copyWith(
                            fontFamily: Constants.amiriFont,
                            color: AppColors.white,
                            fontSize: 13.9.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 1.4.w),
                      Text(
                        DateTimeFormatHelper.hijriYear(day.now, isArabic: isAr),
                        style: smallWhite,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(5.w, 0, 5.w, 3.2.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Next prayer · {}'.tr(args: [city]),
                    style: AppTextStyle.body.copyWith(
                      color: AppColors.white.withValues(alpha: 0.65),
                      fontSize: 12.2.sp,
                    ),
                  ),
                  SizedBox(height: 1.w),
                  GoldGradient(
                    child: PrayerNameLabel(
                      prayer: day.next.name,
                      height: 20.9.w,
                      color: AppColors.white,
                      fontSize: 41.7.sp,
                    ),
                  ),
                  SizedBox(height: 1.8.w),
                  Row(
                    children: [
                      Text(
                        DateTimeFormatHelper.time(day.next.time, isArabic: isAr),
                        style: AppTextStyle.headline.copyWith(
                          color: AppColors.white,
                          fontSize: 20.9.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(width: 2.7.w),
                      _CountdownPill(
                        text: DateTimeFormatHelper.countdown(
                          day.timeLeft,
                          isArabic: isAr,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3.w),
                  _ProgressBar(value: day.progress),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountdownPill extends StatelessWidget {
  const _CountdownPill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(3.w);
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 0.9.w, sigmaY: 0.9.w),
        child: Container(
          height: 5.9.w,
          padding: EdgeInsets.symmetric(horizontal: 2.7.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.14),
            borderRadius: radius,
          ),
          child: Text(
            text,
            style: AppTextStyle.body.copyWith(
              color: AppColors.offWhite,
              fontSize: 10.4.sp,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(0.5.w);
    return Container(
      height: 0.9.w,
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.16),
        borderRadius: radius,
      ),
      child: FractionallySizedBox(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: value,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: AppColors.prayerProgressGradient,
            borderRadius: radius,
          ),
        ),
      ),
    );
  }
}
