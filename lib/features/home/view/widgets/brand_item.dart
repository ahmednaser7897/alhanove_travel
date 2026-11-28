import 'package:alhanove_travel/features/home/data/models/brand_model.dart';
import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/api_urls.dart';
import 'package:alhanove_travel/core/extensions.dart';
import 'package:alhanove_travel/core/text_style.dart';
import 'package:alhanove_travel/features/componnents/app_network_image.dart';

import '../../../../core/app_colors.dart';

class BrandWidget extends StatefulWidget {
  final BrandModel? brandModel;
  final VoidCallback? onTap;
  const BrandWidget({super.key, required this.brandModel, this.onTap});

  @override
  State<BrandWidget> createState() => _BrandWidgetState();
}

class _BrandWidgetState extends State<BrandWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      reverseDuration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.92,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.onTap ??
          () {
           
          },
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.002) // Perspective
                ..rotateX(_controller.value * -0.05) // Subtle 3D tilt
                ..rotateY(_controller.value * 0.05),
              alignment: Alignment.center,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.backGround2,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: 0.08 - (_controller.value * 0.04),
                      ),
                      blurRadius: 10 - (_controller.value * 5),
                      spreadRadius: 1 - (_controller.value * 1),
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                clipBehavior: Clip.hardEdge,
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AppNetworkImage(
                      uri: ApiUrls.getGinralImageLink(
                        (widget.brandModel?.image).orEmpty(),
                      ),
                      fit: BoxFit.contain,
                      cacheWidth: 400,
                      filterQuality: FilterQuality.low,
                      height: 30.w,
                      width: 30.w,
                    ),

                    Text(
                      widget.brandModel?.localName.orEmpty() ?? "",
                      style: AppTextStyle.body.copyWith(
                        color: AppColors.textMain,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
