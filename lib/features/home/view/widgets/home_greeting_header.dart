import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';

/// Greeting on the start side, avatar + notifications on the end side.
class HomeGreetingHeader extends StatelessWidget {
  const HomeGreetingHeader({super.key, this.onNotificationsTap, this.hasUnread = true});

  final VoidCallback? onNotificationsTap;
  final bool hasUnread;

  @override
  Widget build(BuildContext context) {
    final String name = 'Hello there'.tr();
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Peace be upon you'.tr(),
                style: AppTextStyle.body.copyWith(
                  color: AppColors.white,
                  fontSize: 10.4.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                name,
                style: AppTextStyle.title.copyWith(
                  color: AppColors.white,
                  fontSize: 15.6.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
        _CircleAction(
          fillAlpha: 0.10,
          child: Text(
            name.characters.first,
            style: AppTextStyle.title.copyWith(
              color: AppColors.offWhite,
              fontSize: 12.2.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(width: 2.3.w),
        GestureDetector(
          onTap: onNotificationsTap,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              _CircleAction(
                fillAlpha: 0.12,
                borderColor: AppColors.goldRing,
                child: SvgPicture.asset(
                  AppAssets.bellOutline,
                  height: 4.1.w,
                  colorFilter: const ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              if (hasUnread)
                PositionedDirectional(
                  top: 1.9.w,
                  start: 2.4.w,
                  child: Container(
                    width: 2.5.w,
                    height: 2.5.w,
                    decoration: BoxDecoration(
                      color: AppColors.accentRed,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 0.45.w),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({
    required this.child,
    required this.fillAlpha,
    this.borderColor,
  });

  final Widget child;
  final double fillAlpha;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10.w,
      height: 10.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.white.withValues(alpha: fillAlpha),
        border: borderColor == null ? null : Border.all(color: borderColor!),
      ),
      child: child,
    );
  }
}
