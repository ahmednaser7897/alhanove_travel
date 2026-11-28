import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../data/models/home_program_model.dart';

/// Tall photo card for a Hajj / Umrah program: badge, title, route and price.
class ProgramCard extends StatelessWidget {
  const ProgramCard({super.key, required this.program, this.onTap});

  final HomeProgramModel program;
  final VoidCallback? onTap;

  String _badgeText() {
    switch (program.badge) {
      case ProgramBadgeType.mostRequested:
        return 'Most requested'.tr();
      case ProgramBadgeType.hajj:
        return 'Hajj 1448'.tr();
      case ProgramBadgeType.ramadanUmrah:
        return 'Ramadan Umrah'.tr();
    }
  }

  Color _badgeColor() {
    switch (program.badge) {
      case ProgramBadgeType.mostRequested:
        return AppColors.ctaGradientEnd;
      case ProgramBadgeType.hajj:
        return AppColors.textMain;
      case ProgramBadgeType.ramadanUmrah:
        return AppColors.badgeGold;
    }
  }

  @override
  Widget build(BuildContext context) {
    final String locale = context.locale.languageCode == 'ar' ? 'ar_EG' : 'en';
    final String price = NumberFormat('#,##0', locale).format(program.price);
    final BorderRadius radius = BorderRadius.circular(5.5.w);
    return Container(
      height: 68.2.w,
      decoration: BoxDecoration(
        borderRadius: radius,
        color: AppColors.textMain,
        boxShadow: [
          BoxShadow(
            color: AppColors.textMain.withValues(alpha: 0.07),
            offset: Offset(0, 1.8.w),
            blurRadius: 5.w,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Material(
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppAssetImage(uri: program.image, fit: BoxFit.cover),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.3, 1],
                      colors: [
                        AppColors.darkSurface.withValues(alpha: 0),
                        AppColors.darkSurface.withValues(alpha: 0.9),
                      ],
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 3.6.w,
                  start: 3.6.w,
                  child: _Pill(
                    height: 6.1.w,
                    color: AppColors.white.withValues(alpha: 0.94),
                    child: Text(
                      _badgeText(),
                      style: AppTextStyle.body.copyWith(
                        color: _badgeColor(),
                        fontWeight: FontWeight.w700,
                       
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  start: 4.1.w,
                  end: 4.1.w,
                  bottom: 4.1.w,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              program.title.tr(),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyle.headline.copyWith(
                                color: AppColors.white,
                                fontSize: 16.5.sp,
                                fontWeight: FontWeight.w700,
                                height: 1.3,
                              ),
                            ),
                            Text(
                              program.route.tr(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyle.body.copyWith(
                                color: AppColors.white.withValues(alpha: 0.82),
                                fontSize: 11.3.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 2.7.w),
                      _Pill(
                        height: 8.4.w,
                        color: AppColors.white,
                        child: Text(
                          'From {} EGP'.tr(args: [price]),
                          style: AppTextStyle.title.copyWith(
                            color: AppColors.primary,
                            fontSize: 12.2.sp,
                            fontWeight: FontWeight.w700,
                            height: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.height, required this.color, required this.child});

  final double height;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: 3.2.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(height / 2),
      ),
      child: child,
    );
  }
}
