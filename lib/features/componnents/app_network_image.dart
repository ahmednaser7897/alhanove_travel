import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/extensions.dart';
import '../../../../core/app_assets.dart';
import 'loading_widget.dart';
import 'network_fullscreen_image.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.uri,
    this.height,
    this.width,
    this.fit,
    this.cacheWidth,
    this.cacheHeight,
    this.filterQuality = FilterQuality.low,
    this.showBigImageOnTap = false,
    this.color,
  });
  final String uri;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final int? cacheWidth;
  final int? cacheHeight;
  final FilterQuality filterQuality;
  final bool showBigImageOnTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: showBigImageOnTap
          ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FullScreenImagePage(imageUrl: uri),
                ),
              );
            }
          : null,
      child: CachedNetworkImage(
        width: width ?? 15.w,
        height: height ?? 15.w,
        fit: fit ?? BoxFit.cover,
        imageUrl: uri,
        maxWidthDiskCache: cacheWidth,
        maxHeightDiskCache: cacheHeight,
        filterQuality: filterQuality,
        color: color,
        placeholder: (context, url) {
          return const LoaderWidget(size: 40);
          // Image(
          //   fit: BoxFit.scaleDown,
          //   image: const AssetImage(AppAssets.appLogo),
          //   width: width ?? 15.w,
          //   height: height ?? 15.w,
          // );
          // LoadingAnimationWidget.inkDrop(
          //   size: 30,
          //   color: AppColors.primary,
          // );
        },
        errorWidget: (context, url, error) => ClipOval(
          child: Image(
            fit: BoxFit.scaleDown,
            image: const AssetImage(AppAssets.appLogo),
            width: width ?? 15.w,
            height: height ?? 15.w,
          ),
        ),
      ),
    );
  }
}
