import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/constants.dart';
import '../../../../core/extensions.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/app_asset_image.dart';
import '../../../componnents/custom_app_bar.dart';
import '../../data/models/rite_model.dart';
import '../widgets/rite_step_tile.dart';
import '../widgets/rites_progress_card.dart';
import '../widgets/rituals_hero.dart';

/// Figma: AR - Rituals Hub – Hajj. Progress card and the six Hajj steps on a road.
class RitualsHubScreen extends StatefulWidget {
  const RitualsHubScreen({super.key});

  @override
  State<RitualsHubScreen> createState() => _RitualsHubScreenState();
}

class _RitualsHubScreenState extends State<RitualsHubScreen> {
  Set<int> _done = RiteModel.doneSteps();

  Future<void> _openRite(int index) async {
    await Navigator.pushNamed(context, Routes.rite, arguments: index);
    setState(() => _done = RiteModel.doneSteps());
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    const rites = RiteModel.hajj;
    // The next step is the first one not done yet (-1 when all are done).
    final int next = List.generate(rites.length, (i) => i)
        .firstWhere((i) => !_done.contains(i), orElse: () => -1);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                const RitualsHero(),
                RitesProgressCard(
                  margin: EdgeInsets.fromLTRB(5.5.w, 68.6.w, 5.5.w, 0),
                  done: _done.length,
                  total: rites.length,
                  nextTitle: next == -1 ? null : rites[next].title.tr(),
                  onFollow: () => _openRite(next),
                ),
                CustomAppBar(title: 'Rituals guide'.tr()),
              ],
            ),

            // ── Steps on the road ──
            SizedBox(height: 11.4.w),
            Stack(
              children: [
                PositionedDirectional(
                  end: 27.5.w,
                  top: 5.7.w,
                  child: Transform.flip(
                    flipX: !isRtl,
                    child: AppAssetImage(
                      uri: AppAssets.roadMap,
                      width: 45.w,
                      height: 176.4.w,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Column(
                  children: [
                    for (int i = 0; i < rites.length; i++)
                      SizedBox(
                        height: i == rites.length - 1 ? null : 34.1.w,
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: i.isEven ? 21.8.w : 23.6.w,
                          ),
                          child: Align(
                            alignment: AlignmentDirectional.topStart,
                            child: RiteStepTile(
                              index: i,
                              isNext: i == next,
                              isDone: _done.contains(i),
                              onTap: () => _openRite(i),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 2.7.w),
            Text(
              'Hajj mabrur and sins forgiven'.tr(),
              textAlign: TextAlign.center,
              style: AppTextStyle.headline.copyWith(
                fontFamily: Constants.amiriFont,
                color: AppColors.ctaGradientEnd,
                fontSize: 17.4.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 6.w),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.5.w),
              child: Text(
                'Rituals guide disclaimer'.tr(),
                textAlign: TextAlign.center,
                style: AppTextStyle.body.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 10.sp,
                ),
              ),
            ),
            SizedBox(height: 10.w + MediaQuery.paddingOf(context).bottom),
          ],
        ),
      ),
    );
  }
}
