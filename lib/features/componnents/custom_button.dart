import 'package:alhanove_travel/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/core/extensions.dart';
import 'package:alhanove_travel/core/text_style.dart';
import 'package:alhanove_travel/features/componnents/loading_widget.dart';

import '../../data/storage/local/app_prefs.dart';

/// The app's one primary button (Figma component "CTA").
/// By default: brand gradient pill with a red glow.
/// Pass [butcolor] for a flat solid button (no gradient, no glow),
/// e.g. destructive or secondary actions.
class CustomButton extends StatelessWidget {
  final double? width;
  final double? height;
  final String text;
  final VoidCallback? onTap;

  /// Corner radius in `.sp`. Null = fully rounded pill.
  final double? radius;
  final double fontsize;
  final FontWeight fontweight;

  /// Null = brand gradient + glow.
  final Color? butcolor;
  final Widget? iconRight;
  final Widget? iconLeft;
  final Color txtcolor;
  final bool isLoading;
  const CustomButton({
    required this.text,
    this.isLoading = false,
    this.height,
    this.width,
    this.butcolor,
    this.fontsize = 13.9,
    required this.onTap,
    this.radius,
    super.key,
    this.txtcolor = AppColors.white,
    this.fontweight = FontWeight.w600,
    this.iconRight,
    this.iconLeft,
  });

  @override
  Widget build(BuildContext context) {
    final double buttonHeight = height ?? 5.9.h;
    final BorderRadius borderRadius = BorderRadius.circular(
      radius?.sp ?? buttonHeight,
    );
    final bool isGradient = butcolor == null;

    if (isLoading) {
      return SizedBox(
        height: buttonHeight,
        width: width ?? double.infinity,
        child: const Center(child: LoaderWidget()),
      );
    }

    return Container(
      height: buttonHeight,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: butcolor,
        gradient: isGradient ? AppColors.ctaGradient : null,
        borderRadius: borderRadius,
        border: isGradient
            ? Border.all(
                color: AppColors.white.withValues(alpha: 0.12),
                width: 0.25.w,
              )
            : null,
        boxShadow: isGradient
            ? [
                BoxShadow(
                  color: AppColors.ctaGlow.withValues(alpha: 0.55),
                  offset: Offset(0, 2.3.w),
                  blurRadius: 7.3.w,
                  spreadRadius: -0.9.w,
                ),
              ]
            : null,
      ),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (iconRight != null)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  child: iconRight,
                ),
              Text(
                text,
                style: AppTextStyle.title.copyWith(
                  color: txtcolor,
                  fontSize: fontsize.sp,
                  fontWeight: fontweight,
                  fontFamily:
                      getIt<AppPreferences>().lang == Constants.arLanguage
                      ? Constants.arFont
                      : Constants.enFont,
                ),
              ),
              if (iconLeft != null)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  child: iconLeft,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
