import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/constants.dart';
import '../../../../core/extensions.dart';
import '../../../../core/helpers/localized_digits.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../../componnents/custom_app_bar.dart';
import '../../../componnents/custom_button.dart';
import '../../data/models/rite_model.dart';

/// Figma: AR - Rite – (Tarwiyah / Arafah / Muzdalifah / Nahr / Tashreeq / Farewell).
/// One screen for every Hajj step; [index] picks the step from [RiteModel.hajj].
class RiteScreen extends StatelessWidget {
  const RiteScreen({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final RiteModel rite = RiteModel.hajj[index];
    final bool isAr = context.locale.languageCode == 'ar';
    final TextStyle sectionStyle = AppTextStyle.headline.copyWith(
      color: AppColors.textMain,
      fontSize: 14.8.sp,
      fontWeight: FontWeight.w700,
    );

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Hero ──
            SizedBox(
              height: 68.2.w,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppAssetImage(uri: rite.image, fit: BoxFit.cover),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0, 0.4, 1],
                        colors: [
                          AppColors.darkSurface.withValues(alpha: 0.5),
                          AppColors.darkSurface.withValues(alpha: 0.1),
                          AppColors.darkSurface.withValues(alpha: 0.88),
                        ],
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    start: 5.5.w,
                    end: 5.5.w,
                    bottom: 5.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hajj · Step {} of {}, {}'
                              .tr(
                                args: [
                                  '${index + 1}',
                                  '${RiteModel.hajj.length}',
                                  rite.date.tr(),
                                ],
                              )
                              .localizedDigits(isAr),
                          style: AppTextStyle.body.copyWith(
                            color: AppColors.white.withValues(alpha: 0.85),
                            fontSize: 10.4.sp,
                          ),
                        ),
                        Text(
                          rite.title.tr(),
                          style: AppTextStyle.headline.copyWith(
                            color: AppColors.white,
                            fontSize: 27.8.sp,
                            fontWeight: FontWeight.w700,
                            height: 1.4,
                          ),
                        ),
                        Text(
                          rite.summary.tr(),
                          style: AppTextStyle.body.copyWith(
                            color: AppColors.white.withValues(alpha: 0.9),
                            fontSize: 12.2.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                Align(alignment: AlignmentDirectional.topCenter,
                  child: CustomAppBar(title: rite.title.tr()))
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(5.5.w, 4.5.w, 5.5.w, 6.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ── Counter card (stoning / tawaf steps only) ──
                  if (rite.counterTitle != null) ...[
                    Container(
                      height: 16.8.w,
                      padding: EdgeInsets.symmetric(horizontal: 4.1.w),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(5.5.w),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryDark.withValues(alpha: 0.55),
                            offset: Offset(0, 3.6.w),
                            blurRadius: 6.4.w,
                            spreadRadius: -2.7.w,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  rite.counterTitle!.tr(),
                                  style: AppTextStyle.title.copyWith(
                                    color: AppColors.white,
                                    fontSize: 13.9.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  rite.counterHint!.tr(),
                                  style: AppTextStyle.body.copyWith(
                                    color: AppColors.white.withValues(alpha: 0.85),
                                    fontSize: 10.4.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Opens the stoning / tawaf counter.
                          GestureDetector(
                            onTap: () => Navigator.pushNamed(
                              context,
                              Routes.riteCounter,
                              arguments: index,
                            ),
                            child: Container(
                              height: 8.4.w,
                              padding: EdgeInsets.symmetric(horizontal: 4.1.w),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(4.2.w),
                              ),
                              child: Text(
                                'Start'.tr(),
                                style: AppTextStyle.title.copyWith(
                                  color: AppColors.primaryDark,
                                  fontSize: 12.2.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 5.w),
                  ],

                  // ── What you will do ──
                  Text('What you will do'.tr(), style: sectionStyle),
                  SizedBox(height: 2.7.w),
                  for (int i = 0; i < rite.steps.length; i++)
                    Padding(
                      padding: EdgeInsets.only(bottom: 2.3.w),
                      child: Row(
                        children: [
                          Container(
                            width: 6.4.w,
                            height: 6.4.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.accentRed.withValues(alpha: 0.1),
                            ),
                            child: Text(
                              '${i + 1}'.localizedDigits(isAr),
                              style: AppTextStyle.title.copyWith(
                                color: AppColors.primary,
                                fontSize: 11.3.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(width: 2.7.w),
                          Expanded(
                            child: Text(
                              rite.steps[i].tr(),
                              style: AppTextStyle.body.copyWith(
                                color: AppColors.textMain,
                                fontSize: 12.6.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // ── What you will say ──
                  SizedBox(height: 2.3.w),
                  Text('What you will say'.tr(), style: sectionStyle),
                  for (final dua in rite.duas)
                    Container(
                      margin: EdgeInsets.only(top: 2.7.w),
                      padding: EdgeInsets.fromLTRB(4.1.w, 3.6.w, 4.1.w, 3.6.w),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(5.w),
                        border: Border.all(
                          color: AppColors.textMain.withValues(alpha: 0.08),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.textMain.withValues(alpha: 0.08),
                            offset: Offset(0, 1.8.w),
                            blurRadius: 5.5.w,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dua.text.tr(),
                            style: AppTextStyle.title.copyWith(
                              fontFamily: Constants.amiriFont,
                              color: AppColors.textMain,
                              fontSize: 18.3.sp,
                              fontWeight: FontWeight.w700,
                              height: 1.7,
                            ),
                          ),
                          SizedBox(height: 1.4.w),
                          Text(
                            dua.when.tr(),
                            style: AppTextStyle.body.copyWith(
                              color: AppColors.primary,
                              fontSize: 10.4.sp,
                            ),
                          ),
                        ],
                      ),
                    ),

                  // ── Watch out ──
                  SizedBox(height: 5.w),
                  Text('Watch out'.tr(), style: sectionStyle),
                  for (final note in rite.notes)
                    Container(
                      margin: EdgeInsets.only(top: 1.8.w),
                      padding: EdgeInsets.symmetric(
                        horizontal: 3.6.w,
                        vertical: 3.w,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.backGround3,
                        borderRadius: BorderRadius.circular(4.1.w),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(AppAssets.infoCircle, height: 3.5.w),
                          SizedBox(width: 2.3.w),
                          Expanded(
                            child: Text(
                              note.tr(),
                              style: AppTextStyle.body.copyWith(
                                color: AppColors.textSub,
                                fontSize: 11.7.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ── Step done ──
      bottomNavigationBar: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 1.1.w, sigmaY: 1.1.w),
          child: Container(
            color: AppColors.bottomBarBackground.withValues(alpha: 0.96),
            padding: EdgeInsets.fromLTRB(
              5.5.w,
              3.2.w,
              5.5.w,
              MediaQuery.paddingOf(context).bottom + 3.2.w,
            ),
            child: CustomButton(
              text: 'Step done'.tr(),
              height: 12.7.w,
              fontsize: 13.9,
              iconLeft: SvgPicture.asset(AppAssets.check, height: 2.3.w),
              onTap: () {
                RiteModel.markDone(index);
                Navigator.pop(context);
              },
            ),
          ),
        ),
      ),
    );
  }
}
