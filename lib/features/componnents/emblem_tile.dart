import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/extensions.dart';
import '../../core/text_style.dart';
import 'app_asset_image.dart';

/// Where a trimmed emblem image sits inside its tile, as fractions of the
/// tile size. [end] is measured from the tile's end side (left in Arabic).
class EmblemPlacement {
  const EmblemPlacement({
    required this.end,
    required this.top,
    required this.width,
    required this.height,
  });

  final double end;
  final double top;
  final double width;
  final double height;
}

/// Frosted white tile with a faded decorative emblem and a title
/// (home services bento and prayer-times shortcuts).
class EmblemTile extends StatelessWidget {
  const EmblemTile({
    super.key,
    required this.title,
    required this.emblem,
    required this.placement,
    required this.width,
    required this.height,
    this.subtitle,
    this.onTap,
    this.radius,
    this.titleSize,
    this.fillOpacity = 0.86,
    this.borderColor,
    this.shadow,
  });

  final String title;
  final String? subtitle;
  final String emblem;
  final EmblemPlacement placement;
  final double width;
  final double height;
  final VoidCallback? onTap;
  final double? radius;
  final double? titleSize;
  final double fillOpacity;
  final Color? borderColor;
  final BoxShadow? shadow;

  @override
  Widget build(BuildContext context) {
    final BorderRadius borderRadius = BorderRadius.circular(radius ?? 5.w);
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: [
          shadow ??
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.09),
                offset: Offset(0, 1.8.w),
                blurRadius: 5.5.w,
                spreadRadius: -1.8.w,
              ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2.7.w, sigmaY: 2.7.w),
          child: Material(
            color: AppColors.white.withValues(alpha: fillOpacity),
            child: InkWell(
              onTap: onTap,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: borderRadius,
                  border: Border.all(
                    color:
                        borderColor ??
                        AppColors.textMain.withValues(alpha: 0.08),
                  ),
                ),
                child: Stack(
                  children: [
                    PositionedDirectional(
                      end: placement.end * width,
                      top: placement.top * height,
                      width: placement.width * width,
                      height: placement.height * height,
                      child: AppAssetImage(uri: emblem, fit: BoxFit.fill),
                    ),
                    PositionedDirectional(
                      start: 3.2.w,
                      end: 3.2.w,
                      top: 2.7.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // One line, shrunk when a longer (e.g. English)
                          // title doesn't fit the small tiles.
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              title,
                              maxLines: 1,
                              style: AppTextStyle.title.copyWith(
                                fontSize: titleSize ?? 13.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (subtitle != null)
                            Text(
                              subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyle.body.copyWith(
                                color: AppColors.textSecondary,
                                fontSize: 10.4.sp,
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
        ),
      ),
    );
  }
}
