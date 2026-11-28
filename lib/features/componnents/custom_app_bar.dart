import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../core/extensions.dart';
import '../../core/text_style.dart';

/// App top bar: dark scrim, round back button and a centered white title.
/// On photo screens set `extendBodyBehindAppBar: true` on the Scaffold.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.title, this.actions, this.onTap});

  final String title;
  final List<Widget>? actions;
  final VoidCallback? onTap;

  @override
  Size get preferredSize => Size.fromHeight(17.w);

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Container(
        padding: EdgeInsets.fromLTRB(
          5.w,
          MediaQuery.paddingOf(context).top +0.5.h,
          5.w,
          0,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.black.withValues(alpha: 0.45),
              AppColors.black.withValues(alpha: 0),
            ],
          ),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: onTap ?? () => Navigator.maybePop(context),
              child: Container(
                width: 9.8.w,
                height: 9.8.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white.withValues(alpha: 0.18),
                  border: Border.all(color: AppColors.backButtonBorder),
                ),
                // The arrow points right (back in Arabic); mirror it for LTR.
                child: Transform.flip(
                  flipX: !isRtl,
                  child: SvgPicture.asset(
                    AppAssets.arrowBack,
                    height: 3.75.w,
                    colorFilter: const ColorFilter.mode(
                      AppColors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.title.copyWith(
                  color: AppColors.white,
                  fontSize: 13.9.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (actions != null) ...actions! else SizedBox(width: 9.8.w),
          ],
        ),
      ),
    );
  }
}
