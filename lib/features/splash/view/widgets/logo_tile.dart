import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';

/// The Al Hanove emblem inside its square tile, with the soft drop shadow
/// from the design (shadow follows the emblem's shape, not the tile).
class LogoTile extends StatelessWidget {
  const LogoTile({super.key, required this.size});

  /// Tile side length. The emblem fills ~74% of it, centered.
  final double size;

  @override
  Widget build(BuildContext context) {
    final double emblemWidth = size * 0.7417;
    final double emblemHeight = size * 0.725;
    // Figma shadow: y 19.83, blur 47.6, black 16% on a 238px tile.
    final double shadowOffset = size * 0.0833;
    final double shadowSigma = size * 0.1;

    Widget emblem({Color? tint}) => Image.asset(
      AppAssets.appLogo,
      width: emblemWidth,
      height: emblemHeight,
      fit: BoxFit.contain,
      color: tint,
      colorBlendMode: tint == null ? null : BlendMode.srcIn,
    );

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Transform.translate(
            offset: Offset(0, shadowOffset),
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: shadowSigma,
                sigmaY: shadowSigma,
              ),
              child: emblem(tint: AppColors.black.withValues(alpha: 0.16)),
            ),
          ),
          emblem(),
        ],
      ),
    );
  }
}
