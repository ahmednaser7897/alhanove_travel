import 'dart:math' as math;

import 'package:adhan/adhan.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/helpers/locathion_name.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../../componnents/custom_app_bar.dart';

/// Figma: AR - Qibla – Cairo / Madinah. Live compass: the needle points to the
/// Qibla; when it meets the top pointer the phone faces the Qibla.
class QiblaScreen extends StatefulWidget {
  const QiblaScreen({super.key});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen> {
  // Cairo until the device location is known.
  LatLng _position = const LatLng(30.0444, 31.2357);
  String _city = 'Cairo'.tr();

  @override
  void initState() {
    super.initState();
    _loadLocation();
  }

  Future<void> _loadLocation() async {
    final LatLng? position = await LocationHelper.getMyLocation();
    if (position == null) return;
    final String city = await LocationHelper.getLocationCityName(position);
    if (!mounted) return;
    setState(() {
      _position = position;
      if (city.isNotEmpty) _city = city;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double qibla = Qibla(
      Coordinates(_position.latitude, _position.longitude),
    ).direction;

    return Scaffold(
      appBar: CustomAppBar(title: 'Qibla'.tr()),
      body: SingleChildScrollView(
        
        child: StreamBuilder<CompassEvent>(
          stream: FlutterCompass.events,
          builder: (context, snapshot) {
            final double? heading = snapshot.data?.heading;
            // -180..180: how far the Qibla is from where the phone points.
            final double turn = heading == null
                ? 0
                : ((qibla - heading + 540) % 360) - 180;
            final bool facing = heading != null && turn.abs() < 5;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                 padding: EdgeInsets.symmetric(
          horizontal: 5.w,
        ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Qibla direction'.tr(),
                        style: AppTextStyle.headline.copyWith(
                          color: AppColors.textMain,
                          fontSize: 24.3.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Point the top of your phone until the pointer meets the crescent'
                            .tr(),
                        style: AppTextStyle.body.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 12.2.sp,
                        ),
                      ),
                      SizedBox(height: 4.w),
                      Container(
                        height: 8.6.w,
                        padding: EdgeInsets.symmetric(horizontal: 3.6.w),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(4.3.w),
                          border: Border.all(
                            color: AppColors.white.withValues(alpha: 0.85),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(AppAssets.mapPin, height: 3.w),
                            SizedBox(width: 1.8.w),
                            Text(
                              'Your location · {}'.tr(args: [_city]),
                              style: AppTextStyle.body.copyWith(
                                color: AppColors.textSecondary,
                                fontSize: 11.3.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
      
                // ── Compass ──
                SizedBox(
                  //height: 115.w,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      AppAssetImage(
                        uri: AppAssets.qiblaDial,
                        width: 100.w,
                        height: 103.2.w,
                        fit: BoxFit.fill,
                      ),
                      Positioned(
                        top: 5.2.w,
                        child: SvgPicture.asset(AppAssets.qiblaPointer, width: 5.w),
                      ),
                      Positioned(
                        top: 51.6.w - 24.85.w,
                        child: Transform.rotate(
                          angle: turn * math.pi / 180,
                          child: AppAssetImage(
                            uri: AppAssets.qiblaNeedle,
                            width: 49.7.w,
                            height: 49.7.w,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                if (heading != null ||
                          FlutterCompass.events == null ||
                          snapshot.hasError)
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 15.w),
                  child: _status(heading == null, facing, turn),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _status(bool noCompass, bool facing, double turn) {
    final TextStyle style = AppTextStyle.body.copyWith(fontSize: 11.3.sp);
    if (facing) {
      return Container(
        height: 8.2.w,
        alignment: AlignmentDirectional.center,
        padding: EdgeInsets.symmetric(horizontal: 3.6.w),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: AlignmentDirectional.centerEnd,
            end: AlignmentDirectional.centerStart,
            colors: [AppColors.primaryLight, AppColors.ctaGradientEnd],
          ),
          borderRadius: BorderRadius.circular(4.1.w),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'You are facing the Qibla'.tr(),
              style: style.copyWith(color: AppColors.white),
            ),
            SizedBox(width: 1.8.w),
            SvgPicture.asset(AppAssets.check, height: 1.7.w),
            SizedBox(width: 2.7.w),
            Container(
              width: 1.8.w,
              height: 1.8.w,
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      );
    }
    return Container(
      height: 8.6.w,
      padding: EdgeInsets.symmetric(horizontal: 3.6.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(4.3.w),
        border: Border.all(color: AppColors.textMain.withValues(alpha: 0.08)),
      ),
      child: Text(
        noCompass
            ? 'The compass is not available on this device'.tr()
            : turn > 0
            ? 'Turn your phone slightly to the right'.tr()
            : 'Turn your phone slightly to the left'.tr(),
        style: style.copyWith(color: AppColors.textMain),
      ),
    );
  }
}
