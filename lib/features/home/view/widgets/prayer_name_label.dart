import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/text_style.dart';
import '../../data/models/prayer_day_model.dart';

/// Prayer name: Arabic calligraphy in Arabic, plain text otherwise.
class PrayerNameLabel extends StatelessWidget {
  const PrayerNameLabel({
    super.key,
    required this.prayer,
    required this.height,
    required this.color,
    required this.fontSize,
  });

  final PrayerName prayer;
  final double height;
  final Color color;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    if (context.locale.languageCode == 'ar') {
      return SvgPicture.asset(
        prayer.calligraphy,
        height: height,
        semanticsLabel: prayer.key.tr(),
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
    }
    return Text(
      prayer.key.tr(),
      style: AppTextStyle.headline.copyWith(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        height: 1.2,
      ),
    );
  }
}
