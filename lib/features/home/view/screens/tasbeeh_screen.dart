import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/constants.dart';
import '../../../../core/extensions.dart';
import '../../../../core/helpers/localized_digits.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../../componnents/custom_app_bar.dart';
import '../../../componnents/custom_button.dart';
import '../../../componnents/launch_glow.dart';

/// Figma: AR - Tasbeeh – السبحة. Tap anywhere to count to 33. After a prayer
/// the first three adhkar run in order (Subhan Allah → Alhamdulillah → Allahu Akbar).
class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  static const int _target = 33;

  /// Chip label key; the big Amiri text key is the same with " dhikr".
  static const List<String> _adhkar = [
    'Subhan Allah',
    'Alhamdulillah',
    'Allahu Akbar',
    'La ilaha illa Allah',
    'Astaghfirullah',
  ];
  static const List<String> _rounds = [
    'Round one of three, then «{}»',
    'Round two of three, then «{}»',
    'Round three of three',
  ];

  int _selected = 0;
  int _count = 0;

  void _tap() {
    HapticFeedback.selectionClick();
    setState(() {
      _count++;
      if (_count < _target) return;
      HapticFeedback.heavyImpact();
      _count = 0;
      // Move on to the next of the first three adhkar.
      if (_selected < 2) _selected++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isAr = context.locale.languageCode == 'ar';
    final String dhikr = _adhkar[_selected];

    return Scaffold(
      appBar: CustomAppBar(title: 'Tasbeeh'.tr()),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _tap,
        child: Stack(
          children: [
            PositionedDirectional(
              end: -13.6.w,
              top: 13.6.w,
              child: LaunchGlow(size: 77.3.w, blurSigma: 13.6.w, opacity: 0.08),
            ),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                   SizedBox(height: 1.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tasbeeh'.tr(),
                          style: AppTextStyle.headline.copyWith(
                            color: AppColors.textMain,
                            fontSize: 24.3.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Tap anywhere on the screen to count'.tr(),
                          style: AppTextStyle.body.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 12.2.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 2.h),

                  // ── Adhkar chips ──
                  SizedBox(
                    height: 8.6.w,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 5.5.w),
                      itemCount: _adhkar.length,
                      separatorBuilder: (_, _) => SizedBox(width: 1.8.w),
                      itemBuilder: (context, i) {
                        final bool selected = i == _selected;
                        return GestureDetector(
                          onTap: () => setState(() {
                            _selected = i;
                            _count = 0;
                          }),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 3.6.w),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.3.w),
                              color: selected
                                  ? null
                                  : AppColors.white.withValues(alpha: 0.55),
                              border: selected
                                  ? null
                                  : Border.all(
                                      color: AppColors.white.withValues(alpha: 0.85),
                                    ),
                              gradient: selected
                                  ? const LinearGradient(
                                      begin: AlignmentDirectional.centerEnd,
                                      end: AlignmentDirectional.centerStart,
                                      colors: [
                                        AppColors.primaryLight,
                                        AppColors.ctaGradientEnd,
                                      ],
                                    )
                                  : null,
                            ),
                            child: Text(
                              _adhkar[i].tr(),
                              style: AppTextStyle.body.copyWith(
                                color: selected
                                    ? AppColors.white
                                    : AppColors.textSecondary,
                                fontSize: 11.3.sp,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // ── Beads ──
                  // Overlaps the chips above and the text below a little, as in Figma.
                  AppAssetImage(
                    uri: AppAssets.tasbeehBeads,
                    width: 83.2.w,
                    height: 83.2.w,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    '$dhikr dhikr'.tr(),
                    textAlign: TextAlign.center,
                    style: AppTextStyle.headline.copyWith(
                      fontFamily: Constants.amiriFont,
                      color: AppColors.textMain,
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w700,
                      
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      text: '$_count'.localizedDigits(isAr),
                      style: AppTextStyle.headline.copyWith(
                        color: AppColors.accentRed,
                        fontSize: 48.7.sp,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                      children: [
                        TextSpan(
                          text: ' ${'of {}'.tr(args: ['$_target'])}'.localizedDigits(isAr),
                          style: AppTextStyle.body.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 15.6.sp,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height:2.h),

                  // ── Progress + round ──
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(0.7.w),
                          child: LinearProgressIndicator(
                            value: _count / _target,
                            minHeight: 1.4.w,
                            color: AppColors.accentRed,
                            backgroundColor: AppColors.textMain.withValues(alpha: 0.08),
                          ),
                        ),
                        SizedBox(height: 2.h),
                        if (_selected < 3)
                          Text(
                            _rounds[_selected].tr(
                              args: [
                                if (_selected < 2) _adhkar[_selected + 1].tr(),
                              ],
                            ),
                            textAlign: TextAlign.center,
                            style: AppTextStyle.body.copyWith(
                              color: AppColors.textSecondary,
                              fontSize: 13.sp,                            
                            ),
                          ),
                        SizedBox(height: 10.w),
                        CustomButton(
                          text: 'Tap to count'.tr(),
                          height: 12.7.w,
                          fontsize: 13.9,
                          onTap: _tap,
                        ),
                        SizedBox(height: 4.w),
                        GestureDetector(
                          onTap: () => setState(() => _count = 0),
                          child: Text(
                            'Reset count'.tr(),
                            style: AppTextStyle.body.copyWith(
                              color: AppColors.primary,
                              fontSize: 13.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                 SizedBox(height: 3.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
