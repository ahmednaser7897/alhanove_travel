import 'package:flutter/material.dart';

import '../../../../core/app_colors.dart';

/// Paints its child (text or a white svg) with the gold calligraphy gradient.
class GoldGradient extends StatelessWidget {
  const GoldGradient({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: AppColors.calligraphyGoldGradient.createShader,
      child: child,
    );
  }
}
