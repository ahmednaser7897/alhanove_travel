import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/constants.dart';
import '../../../../core/di/di.dart';
import '../../../../core/extensions.dart';
import '../../../../core/helpers/date_time_format_helper.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/emblem_tile.dart';
import '../../../componnents/loading_widget.dart';
import '../../controller/prayer_times_cubit.dart';
import '../../data/models/prayer_day_model.dart';
import '../widgets/next_prayer_card.dart';
import '../../../componnents/custom_app_bar.dart';
import '../widgets/prayer_list_card.dart';

/// Figma: AR - Prayer Times – Cairo.
class PrayerTimesScreen extends StatelessWidget {
  const PrayerTimesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PrayerTimesCubit>()..getPrayerTimes(),
      child: const _PrayerTimesView(),
    );
  }
}

class _PrayerTimesView extends StatelessWidget {
  const _PrayerTimesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<PrayerTimesCubit, PrayerTimesState>(
        builder: (context, state) {
          if (state is PrayerTimesLoaded) {
            return _PrayerTimesContent(day: state.data);
          }
          if (state is PrayerTimesError) {
            return Center(
              child: Text(state.error, style: AppTextStyle.body),
            );
          }
          return const Center(child: LoaderWidget());
        },
      ),
    );
  }
}

class _PrayerTimesContent extends StatelessWidget {
  const _PrayerTimesContent({required this.day});

  final PrayerDayModel day;

  static const EmblemPlacement _azkarPlacement = EmblemPlacement(
    end: 0,
    top: 0.057,
    width: 0.7842,
    height: 0.943,
  );
  static const EmblemPlacement _qiblaPlacement = EmblemPlacement(
    end: 0,
    top: 0.1392,
    width: 0.7842,
    height: 0.8608,
  );

  @override
  Widget build(BuildContext context) {
    final bool isAr = context.locale.languageCode == 'ar';
   
    return SingleChildScrollView(
      child: Column(
        children: [ 
          CustomAppBar(title: 'Prayer times'.tr()),
          Padding(
            padding:EdgeInsets.symmetric(
              horizontal:  5.w,
            ),
            child: Column(
              children: [
                Text(
                  DateTimeFormatHelper.hijriFull(day.now, isArabic: isAr),
                  style: AppTextStyle.headline.copyWith(
                    fontFamily: Constants.amiriFont,
                    color: AppColors.textMain,
                    fontSize: 20.9.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                Text(
                  DateTimeFormatHelper.gregorian(day.now, isArabic: isAr),
                  style: AppTextStyle.body.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 11.3.sp,
                  ),
                ),
                SizedBox(height: 2.h),
                NextPrayerCard(day: day, city: 'Cairo'.tr()),
                SizedBox(height: 2.h),
                PrayerListCard(day: day),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Expanded(
                      child: EmblemTile(
                        title: 'Qibla direction'.tr(),
                        subtitle: 'Live compass'.tr(),
                        emblem: AppAssets.emblemQibla,
                        placement: _qiblaPlacement,
                        width: 43.2.w,
                        height: 35.9.w,
                        radius: 6.4.w,
                        titleSize: 13.9.sp,
                        fillOpacity: 0.82,
                        borderColor: AppColors.white.withValues(alpha: 0.92),
                        onTap: () => Navigator.pushNamed(context, Routes.qibla),
                      ),
                    ),
                    SizedBox(width: 2.7.w),
                    Expanded(
                      child: EmblemTile(
                        title: 'After-prayer azkar'.tr(),
                        subtitle: 'Tasbeeh and praise'.tr(),
                        emblem: AppAssets.emblemTasbeeh,
                        placement: _azkarPlacement,
                        width: 43.2.w,
                        height: 35.9.w,
                        radius: 6.4.w,
                        titleSize: 13.9.sp,
                        fillOpacity: 0.82,
                        borderColor: AppColors.white.withValues(alpha: 0.92),
                        onTap: () => Navigator.pushNamed(context, Routes.tasbeeh),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Text(
                  'Prayer times calculation note'.tr(),
                  textAlign: TextAlign.center,
                  style: AppTextStyle.body.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 10.sp,
                    height: 1.6,
                  ),
                ),
               SizedBox(height: 4.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
