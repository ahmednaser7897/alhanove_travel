import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';

/// Wide photo tile with a title and a round "open" arrow (Hajj / Umrah programs).
class ProgramBannerTile extends StatelessWidget {
  const ProgramBannerTile({
    super.key,
    required this.title,
    required this.image,
    this.imageFit = BoxFit.cover,
    this.onTap,
  });

  final String title;
  final String image;
  final BoxFit imageFit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(5.w);
    return Container(
      height: 22.7.w,
      decoration: BoxDecoration(
        borderRadius: radius,
        color: AppColors.darkSurface,
        boxShadow: [
          BoxShadow(
            color: AppColors.darkSurface.withValues(alpha: 0.42),
            offset: Offset(0, 4.1.w),
            blurRadius: 6.8.w,
            spreadRadius: -2.7.w,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Material(
          color: AppColors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppAssetImage(uri: image, fit: imageFit),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: AlignmentDirectional.centerStart,
                      end: AlignmentDirectional.centerEnd,
                      stops: const [0, 0.55, 0.9],
                      colors: [
                        AppColors.bannerScrim.withValues(alpha: 0.78),
                        AppColors.bannerScrim.withValues(alpha: 0.45),
                        AppColors.bannerScrim.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 4.1.w, end: 4.5.w),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.headline.copyWith(
                            color: AppColors.white,
                            fontSize: 18.3.sp,
                            fontWeight: FontWeight.w700,
                            shadows: [
                              Shadow(
                                color: AppColors.black.withValues(alpha: 0.35),
                                offset: Offset(0, 0.23.w),
                                blurRadius: 1.4.w,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const _OpenArrow(),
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

class _OpenArrow extends StatelessWidget {
  const _OpenArrow();

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 0.9.w, sigmaY: 0.9.w),
        child: Container(
          width: 8.2.w,
          height: 8.2.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.bannerScrim.withValues(alpha: 0.35),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.6)),
          ),
          child: Transform.flip(
            flipX: !isRtl,
            child: SvgPicture.asset(
              AppAssets.chevronLeft,
              height: 3.1.w,
              colorFilter: const ColorFilter.mode(
                AppColors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
