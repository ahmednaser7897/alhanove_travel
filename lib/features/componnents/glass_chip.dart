import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/app_colors.dart';
import '../../core/extensions.dart';
import '../../core/text_style.dart';

/// Frosted glass pill used on top of photos: a text with an optional
/// svg [icon] after it.
class GlassChip extends StatelessWidget {
  const GlassChip({
    super.key,
    required this.text,
    this.icon,
    this.iconSize,
    this.onTap,
    this.padding,
  });

  final String text;

  /// Svg asset path shown after the text. Optional.
  final String? icon;
  final double? iconSize;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final double chipHeight = 4.5.h;
    final radius = BorderRadius.circular(chipHeight);
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 3.w, sigmaY: 3.w),
          child: Container(
            height: chipHeight,
            alignment: Alignment.center,
            padding: padding ?? EdgeInsets.symmetric(horizontal: 4.w),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.16),
              borderRadius: radius,
              border: Border.all(
                color: AppColors.white.withValues(alpha: 0.10),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  text,
                  style: AppTextStyle.title.copyWith(
                    color: AppColors.white,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
                if (icon != null) ...[
                  SizedBox(width: 2.7.w),
                  SvgPicture.asset(icon!, width: iconSize ?? 2.5.w),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
