import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/extensions.dart';
import 'package:alhanove_travel/features/componnents/custom_app_bar.dart';
import 'package:alhanove_travel/features/componnents/loading_widget.dart';
import 'package:alhanove_travel/features/componnents/show_app_toast.dart';
import 'package:photo_view/photo_view.dart';

import '../../core/app_assets.dart';

class FullScreenImagePage extends StatefulWidget {
  const FullScreenImagePage({super.key, required this.imageUrl});
  final String imageUrl;

  @override
  State<FullScreenImagePage> createState() => FullScreenImagePageState();
}

class FullScreenImagePageState extends State<FullScreenImagePage> {
  bool _isDownloading = false;

  Future<void> _downloadImage() async {
    setState(() {
      _isDownloading = true;
    });

    try {
      final response = await Dio().get<List<int>>(
        widget.imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );
      final bytes = Uint8List.fromList(response.data!);

      String extension = 'jpg';
      final uri = Uri.parse(widget.imageUrl);
      final pathSegments = uri.pathSegments;
      if (pathSegments.isNotEmpty) {
        final filename = pathSegments.last;
        final parts = filename.split('.');
        if (parts.length > 1) {
          extension = parts.last;
        }
      }

      final result = await FilePicker.platform.saveFile(
        dialogTitle: 'Save Image'.tr(),
        fileName:
            'car_image_${DateTime.now().millisecondsSinceEpoch}.$extension',
        bytes: bytes,
      );

      if (result != null) {
        CustomToast.show(
          message: 'Image saved successfully'.tr(),
          type: ToastType.success,
        );
      }
    } catch (e) {
      CustomToast.show(
        message: 'Error saving image'.tr(),
        type: ToastType.error,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isDownloading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Image Preview'.tr(),
        actions: [
          _isDownloading
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                )
              : IconButton(
                  icon: const Icon(
                    Icons.download_rounded,
                    color: AppColors.black,
                  ),
                  onPressed: _downloadImage,
                ),
        ],
      ),
      body: Stack(
        children: [
          Center(
            child: PhotoView(
              imageProvider: CachedNetworkImageProvider(widget.imageUrl),
              backgroundDecoration: const BoxDecoration(
                color: AppColors.backGround,
              ),
              loadingBuilder: (context, event) =>
                  const Center(child: LoaderWidget()),
              errorBuilder: (context, error, stackTrace) => Center(
                child: Image(
                  fit: BoxFit.fitWidth,
                  image: const AssetImage(AppAssets.appLogo),
                  height: 40.w,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
