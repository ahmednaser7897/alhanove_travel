import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';

/// Section title with a "view all" pill on the end side.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.onViewAll});

  final String title;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.headline.copyWith(
              color: AppColors.textMain,
              fontSize: 18.3.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        _ViewAllButton(onTap: onViewAll),
      ],
    );
  }
}

class _ViewAllButton extends StatelessWidget {
  const _ViewAllButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final BorderRadius radius = BorderRadius.circular(3.9.w);
    return Material(
      color: AppColors.accentRed.withValues(alpha: 0.10),
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Container(
          height: 7.7.w,
          padding: EdgeInsets.symmetric(horizontal: 3.4.w),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: AppColors.accentRed.withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'View all'.tr(),
                style: AppTextStyle.body.copyWith(
                  color: AppColors.accentRed,
                  fontSize: 11.3.sp,
                ),
              ),
              SizedBox(width: 2.w),
              Transform.flip(
                flipX: !isRtl,
                child: SvgPicture.asset(
                  AppAssets.chevronLeft,
                  height: 2.3.w,
                  colorFilter: const ColorFilter.mode(
                    AppColors.accentRed,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
