import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_router.dart';
import '../../../../core/extensions.dart';
import '../../../componnents/emblem_tile.dart';

/// Quran tile on the start side, a 2x2 grid of small service tiles on the end side.
class ServicesBento extends StatelessWidget {
  const ServicesBento({super.key, this.onPrayerTap});

  final VoidCallback? onPrayerTap;

  static const EmblemPlacement _quranPlacement = EmblemPlacement(
    end: 0,
    top: 0.1394,
    width: 1,
    height: 0.8606,
  );
  static const EmblemPlacement _smallPlacement = EmblemPlacement(
    end: 0,
    top: 0.1233,
    width: 1,
    height: 0.8767,
  );
  static const EmblemPlacement _tasbeehPlacement = EmblemPlacement(
    end: 0.0254,
    top: 0.2033,
    width: 0.9746,
    height: 0.7967,
  );

  @override
  Widget build(BuildContext context) {
    final double gap = 1.8.w;
    final double smallWidth = 20.9.w;
    final double smallHeight = 22.7.w;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EmblemTile(
          title: 'The Holy Quran'.tr(),
          emblem: AppAssets.emblemQuran,
          placement: _quranPlacement,
          width: 43.6.w,
          height: smallHeight * 2 + gap,
          titleSize: 13.9.sp,
        ),
        SizedBox(width: gap),
        Column(
          children: [
            Row(
              children: [
                EmblemTile(
                  title: 'Qibla'.tr(),
                  emblem: AppAssets.emblemQiblaSmall,
                  onTap: () => Navigator.pushNamed(context, Routes.qibla),
                  placement: _smallPlacement,
                  width: smallWidth,
                  height: smallHeight,
                ),
                SizedBox(width: gap),
                EmblemTile(
                  title: 'Tasbeeh'.tr(),
                  emblem: AppAssets.emblemTasbeehSmall,
                  onTap: () => Navigator.pushNamed(context, Routes.tasbeeh),
                  placement: _tasbeehPlacement,
                  width: smallWidth,
                  height: smallHeight,
                ),
              ],
            ),
            SizedBox(height: gap),
            Row(
              children: [
                EmblemTile(
                  title: 'Morning Azkar'.tr(),
                  emblem: AppAssets.emblemAzkarSmall,
                  placement: _smallPlacement,
                  width: smallWidth,
                  height: smallHeight,
                  titleSize: 13.9.sp,
                ),
                SizedBox(width: gap),
                EmblemTile(
                  title: 'Prayer'.tr(),
                  emblem: AppAssets.emblemPrayerSmall,
                  placement: _smallPlacement,
                  width: smallWidth,
                  height: smallHeight,
                  onTap: onPrayerTap,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
