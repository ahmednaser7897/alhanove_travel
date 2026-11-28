import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/extensions.dart';
import 'package:alhanove_travel/features/componnents/search_bar.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../core/app_sized_box.dart';

class AppShimmer {
  // -------------------- CONFIG --------------------
  static const Duration duration = Duration(milliseconds: 1000);

  // -------------------- BASE --------------------
  static Widget wrapper({required Widget child}) {
    return Shimmer(
      period: duration,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.shimmerGradientColorStart,
          AppColors.shimmerGradientColorEnd,
        ],
      ),
      child: child,
    );
  }

  static Widget box({double? width, double? height, double radius = 10}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  static Widget placeholder({
    required double height,
    required double width,
    double radius = 8,
  }) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }

  // -------------------- SEARCH --------------------
  static Widget search() {
    return wrapper(
      child: AppSearchBar(
        controller: TextEditingController(),
        icon: AppAssets.addIcon,
        onTapIconButton: () {},
      ),
    );
  }

  // -------------------- GRID --------------------
  static Widget grid({int count = 2, double childAspectRatio = 0.85}) {
    return wrapper(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: count,
          childAspectRatio: childAspectRatio,
          crossAxisSpacing: 10,
          mainAxisSpacing: 15,
        ),
        padding: EdgeInsets.zero,
        itemCount: 10,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (_, _) => box(),
      ),
    );
  }

  // -------------------- SIMPLE GRID --------------------
  static Widget simpleGrid() {
    return wrapper(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: 10,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.4,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, _) => box(),
        ),
      ),
    );
  }

  // -------------------- SLIDER --------------------
  static Widget slider({
    double? width,
    double? height,
    double? viewportFraction,
  }) {
    return wrapper(
      child: CarouselSlider(
        options: CarouselOptions(
          height: height ?? 19.h,
          viewportFraction: viewportFraction ?? 0.8,
        ),
        items: List.generate(
          4,
          (_) => Container(
            width: width ?? 80.w,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
    );
  }

  static Widget homeSlider({
    double? width,
    double? height,
    double? viewportFraction,
  }) {
    return wrapper(
      child: CarouselSlider(
        options: CarouselOptions(
          height: height ?? 15.h,
          viewportFraction: viewportFraction ?? 1,
        ),
        items: List.generate(
          4,
          (_) => Container(width: width ?? 100.w, color: Colors.grey),
        ),
      ),
    );
  }

  // -------------------- BRANDS SLIDER --------------------
  static Widget brandsSlider() {
    return wrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(width: double.infinity),
          placeholder(height: 2.h, width: 50.w),
          AppSizedBox.h07,
          placeholder(height: 2.h, width: 30.w),
          AppSizedBox.h2,
          CarouselSlider.builder(
            itemCount: 5,
            options: CarouselOptions(height: 15.h, viewportFraction: 0.3),
            itemBuilder: (_, _, _) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Column(
                  children: [
                    Container(
                      height: 15.w,
                      width: 15.w,
                      decoration: const BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                    AppSizedBox.h1,
                    placeholder(height: 1.5.h, width: 20.w),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // -------------------- OFFERS SLIDER --------------------
  static Widget offersSlider() {
    return wrapper(
      child: Column(
        children: [
          placeholder(height: 2.h, width: 30.w),
          AppSizedBox.h2,
          slider(viewportFraction: 0.72, height: 26.h),
        ],
      ),
    );
  }

  // -------------------- HORIZONTAL LIST --------------------
  static Widget horizontalList({
    double? width,
    double? height,
    double? listHeight,
    String? title,
  }) {
    return wrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) Text(title),
          SizedBox(
            height: listHeight ?? 20.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, _) =>
                  box(width: width ?? 45.w, height: height ?? 275),
              separatorBuilder: (_, _) => SizedBox(width: 5.w),
              itemCount: 5,
            ),
          ),
        ],
      ),
    );
  }

  // -------------------- VERTICAL LIST --------------------
  static Widget verticalList({double? width, double? height}) {
    return wrapper(
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (_, _) =>
            box(width: width ?? double.infinity, height: height ?? 12.h),
        separatorBuilder: (_, _) => SizedBox(height: 2.h),
        itemCount: 10,
      ),
    );
  }

  // -------------------- BODY SHAPES --------------------
  static Widget bodyShapes() {
    return wrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          placeholder(height: 3.h, width: 40.w),
          AppSizedBox.h2,
          CarouselSlider.builder(
            itemCount: 3,
            options: CarouselOptions(
              viewportFraction: 0.5,
              height: 22.h,
              initialPage: 0,
              enableInfiniteScroll: true,
              enlargeCenterPage: true,
              enlargeFactor: 0.25,
              enlargeStrategy: CenterPageEnlargeStrategy.zoom,
            ),
            itemBuilder: (_, index, _) {
              return Container(
                margin: EdgeInsets.symmetric(vertical: 1.h, horizontal: 2.w),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(24),
                ),
              );
            },
          ),
          AppSizedBox.h1,
          placeholder(height: 1.h, width: 20.w, radius: 20),
        ],
      ),
    );
  }

  // -------------------- DASHBOARD --------------------
  static Widget dashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          search(),
          Row(
            children: List.generate(
              3,
              (index) => Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: index < 2 ? 8 : 0),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      placeholder(height: 14, width: 60),
                      const SizedBox(height: 12),
                      placeholder(height: 20, width: 80),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
            ),
            child: placeholder(height: 15.h, width: double.infinity),
          ),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                placeholder(height: 16, width: 120),
                const SizedBox(height: 16),
                placeholder(height: 22.h, width: double.infinity, radius: 12),
              ],
            ),
          ),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                placeholder(height: 16, width: 100),
                const SizedBox(height: 16),
                placeholder(height: 20, width: double.infinity, radius: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // -------------------- CAR DETAILS LOADER --------------------
  // -------------------- CAR DETAILS LOADER --------------------
  static Widget carDetailsLoader() {
    return SingleChildScrollView(
      child: wrapper(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // (1) Hero Header Shimmer
            Stack(
              children: [
                box(height: 38.h, width: double.infinity, radius: 0),

                PositionedDirectional(
                  bottom: 18,
                  start: 18,
                  end: 18,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      box(height: 2.h, width: 20.w),
                      AppSizedBox.h1,
                      box(height: 4.h, width: 60.w),
                      AppSizedBox.h1,
                      box(height: 2.h, width: 40.w),
                      AppSizedBox.h2,
                      Row(
                        children: List.generate(
                          5,
                          (index) => Padding(
                            padding: EdgeInsetsDirectional.only(end: 2.w),
                            child: box(height: 3.h, width: 15.w, radius: 20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Top Buttons
                PositionedDirectional(
                  top: 5.h,
                  start: 20,
                  end: 20,
                  child: Row(
                    children: [
                      box(height: 35, width: 35, radius: 10),
                      const Spacer(),
                      box(height: 35, width: 35, radius: 10),
                      AppSizedBox.w3,
                      box(height: 35, width: 35, radius: 10),
                      AppSizedBox.w3,
                      box(height: 35, width: 35, radius: 10),
                    ],
                  ),
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // (2) Basic Specifications Grid Shimmer
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      box(height: 2.5.h, width: 40.w),
                      AppSizedBox.h2,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          3,
                          (index) => box(height: 16.h, width: 28.w, radius: 16),
                        ),
                      ),
                    ],
                  ),

                  AppSizedBox.h3,

                  // (3) Exterior Images Shimmer
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      box(height: 2.5.h, width: 35.w),
                      AppSizedBox.h1,
                      box(height: 25.h, width: double.infinity, radius: 12),
                      AppSizedBox.h1,
                      Row(
                        children: List.generate(
                          4,
                          (index) => Padding(
                            padding: EdgeInsetsDirectional.only(end: 2.w),
                            child: box(height: 7.h, width: 20.w, radius: 10),
                          ),
                        ),
                      ),
                    ],
                  ),

                  AppSizedBox.h3,

                  // (4) Internal Images Shimmer
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      box(height: 2.5.h, width: 30.w),
                      AppSizedBox.h1,
                      box(height: 20.h, width: double.infinity, radius: 12),
                      AppSizedBox.h2,
                      Center(
                        child: box(height: 1.h, width: 15.w),
                      ),
                    ],
                  ),

                  AppSizedBox.h3,

                  // (5) Color Gallery Switcher Shimmer
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      box(height: 2.5.h, width: 35.w),
                      AppSizedBox.h1,
                      box(height: 25.h, width: double.infinity, radius: 12),
                      AppSizedBox.h1,
                      Row(
                        children: List.generate(
                          4,
                          (index) => Padding(
                            padding: EdgeInsetsDirectional.only(end: 2.w),
                            child: box(height: 7.h, width: 20.w, radius: 10),
                          ),
                        ),
                      ),
                      AppSizedBox.h2,
                      Row(
                        children: List.generate(
                          3,
                          (index) => Padding(
                            padding: EdgeInsetsDirectional.only(end: 3.w),
                            child: box(height: 4.h, width: 25.w, radius: 20),
                          ),
                        ),
                      ),
                    ],
                  ),

                  AppSizedBox.h3,

                  // (6) VIEW 360 Shimmer
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      box(height: 2.5.h, width: 30.w),
                      AppSizedBox.h1,
                      box(height: 22.h, width: double.infinity, radius: 12),
                    ],
                  ),

                  AppSizedBox.h3,

                  // (7) Description Shimmer
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: List.generate(
                          3,
                          (index) => Padding(
                            padding: EdgeInsets.only(bottom: 1.h),
                            child: box(
                              height: 1.5.h,
                              width: double.infinity,
                              radius: 4,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  AppSizedBox.h3,

                  // (8) Specifications Accordion Shimmer
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      box(height: 2.5.h, width: 30.w),
                      AppSizedBox.h2,
                      Column(
                        children: List.generate(
                          3,
                          (index) => Padding(
                            padding: EdgeInsets.only(bottom: 1.h),
                            child: box(
                              height: 6.h,
                              width: double.infinity,
                              radius: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AppSizedBox.h3,
          ],
        ),
      ),
    );
  }

  // -------------------- PACKAGE DETAILS LOADER --------------------
  static Widget packageDetailsLoader() {
    return SingleChildScrollView(
      child: wrapper(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // (1) Package Header Shimmer
            Stack(
              children: [
                box(height: 38.h, width: double.infinity, radius: 0),
                PositionedDirectional(
                  bottom: 18,
                  start: 18,
                  end: 18,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      box(height: 2.h, width: 20.w),
                      AppSizedBox.h1,
                      box(height: 4.h, width: 60.w),
                    ],
                  ),
                ),
                // Top Buttons
                PositionedDirectional(
                  top: 5.h,
                  start: 20,
                  end: 20,
                  child: Row(
                    children: [
                      box(height: 35, width: 35, radius: 10),
                      const Spacer(),
                      box(height: 35, width: 35, radius: 10),
                      AppSizedBox.w3,
                      box(height: 35, width: 35, radius: 10),
                    ],
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  box(height: 6.h, width: double.infinity),
                  AppSizedBox.h2,
                  Column(
                    children: List.generate(
                      6,
                      (index) => Padding(
                        padding: EdgeInsets.only(bottom: 1.h),
                        child: box(height: 2.h, width: double.infinity),
                      ),
                    ),
                  ),
                  AppSizedBox.h3,
                  box(height: 40.h, width: double.infinity, radius: 15),
                ],
              ),
            ),
            AppSizedBox.h3,
          ],
        ),
      ),
    );
  }
}
