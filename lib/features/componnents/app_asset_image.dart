import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/extensions.dart';

import '../../../../core/app_assets.dart';

class AppAssetImage extends StatelessWidget {
  const AppAssetImage({
    super.key,
    required this.uri,
    this.height,
    this.fit,
    this.width,
    this.color,
    this.cacheWidth,
    this.cacheHeight,
    this.filterQuality = FilterQuality.low,
    this.alignment = Alignment.center,
  });
  final String uri;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final Color? color;
  final int? cacheWidth;
  final int? cacheHeight;
  final FilterQuality filterQuality;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      uri,
      width: width,
      height: height,
      fit: fit ?? BoxFit.cover,
      alignment: alignment,
      color: color,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      filterQuality: filterQuality,
      errorBuilder: (context, error, stackTrace) {
        return Image(
          fit: fit ?? BoxFit.cover,
          image: const AssetImage(AppAssets.appLogo),
          height: height ?? 15.w,
          width: width ?? 15.w,
        );
      },
    );
  }
}
