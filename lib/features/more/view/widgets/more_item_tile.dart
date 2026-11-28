import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/extensions.dart';
import 'package:alhanove_travel/core/text_style.dart';
import 'package:alhanove_travel/features/componnents/app_asset_image.dart';

class MoreItemTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String iconPath;
  final VoidCallback onTap;

  const MoreItemTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(Radius.circular(16));

    return Padding(
      padding: EdgeInsets.only(bottom: 1.5.h),
      child: Material(
        color: Colors.transparent,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: BoxDecoration(
            color: AppColors.backGround2,
            borderRadius: borderRadius,
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: ListTile(
            onTap: onTap,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 4.w,
              vertical: 0.5.h,
            ),
            leading: Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: AppAssetImage(
                uri: iconPath,
                width: 6.w,
                color: AppColors.primary,
              ),
            ),
            title: Text(title, style: AppTextStyle.title),
            subtitle: Text(
              subtitle,
              style: AppTextStyle.body.copyWith(fontSize: 10.sp),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: AppColors.textSub,
            ),
          ),
        ),
      ),
    );
  }
}
