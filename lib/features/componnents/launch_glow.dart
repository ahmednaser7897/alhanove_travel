import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/app_colors.dart';

/// Soft blurred red circle used to light up an area behind content.
class LaunchGlow extends StatelessWidget {
  const LaunchGlow({
    super.key,
    required this.size,
    required this.blurSigma,
    required this.opacity,
  });

  final double size;
  final double blurSigma;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(
          sigmaX: blurSigma,
          sigmaY: blurSigma,
          tileMode: TileMode.decal,
        ),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryLight.withValues(alpha: opacity),
          ),
        ),
      ),
    );
  }
}
