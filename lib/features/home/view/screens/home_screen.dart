import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/extensions.dart';
import '../../../componnents/app_asset_image.dart';
import '../../data/models/home_program_model.dart';
import '../widgets/home_greeting_header.dart';
import '../widgets/program_banner_tile.dart';
import '../widgets/program_card.dart';
import '../widgets/rituals_card.dart';
import '../widgets/section_header.dart';
import '../widgets/services_bento.dart';

/// Figma: AR - Home – Registered User with Trip.
/// Photo header, rituals card, services bento, program banners and program lists.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.paddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: AppColors.homeBackground,
        child: SingleChildScrollView(
          child: Stack(
            children: [
              const _HeaderBackground(),
              Padding(
                padding: EdgeInsets.only(top: topInset + 4.5.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5.5.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          HomeGreetingHeader(
                            onNotificationsTap: () => Navigator.pushNamed(
                              context,
                              Routes.notification,
                            ),
                          ),
                          SizedBox(height: 3.6.w),
                          const RitualsCard(),
                          SizedBox(height: 3.9.w),
                          ServicesBento(
                            onPrayerTap: () => Navigator.pushNamed(
                              context,
                              Routes.prayerTimes,
                            ),
                          ),
                          SizedBox(height: 3.9.w),
                          ProgramBannerTile(
                            title: 'Hajj programs 1448'.tr(),
                            image: AppAssets.launchMakkah,
                            imageFit: BoxFit.fill,
                          ),
                          SizedBox(height: 2.7.w),
                          ProgramBannerTile(
                            title: 'Umrah programs · Ramadan 1448'.tr(),
                            image: AppAssets.bannerUmrah,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10.9.w),
                    _ProgramsSection(
                      title: 'Hajj programs 1448'.tr(),
                      programs: HomeProgramModel.hajjPrograms,
                    ),
                    SizedBox(height: 3.9.w),
                    _ProgramsSection(
                      title: 'Umrah for your family in Ramadan'.tr(),
                      programs: HomeProgramModel.umrahPrograms,
                    ),
                    // Room for the floating nav bar (included in the bottom padding).
                    SizedBox(height: 6.w + MediaQuery.paddingOf(context).bottom),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Makkah sky photo that fades into the page background, plus the status bar scrim.
class _HeaderBackground extends StatelessWidget {
  const _HeaderBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppAssetImage(
          uri: AppAssets.homeHeaderBg,
          width: 100.w,
          height: 85.5.w,
          fit: BoxFit.cover,
        ),
        Container(
          width: 100.w,
          height: 31.8.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.black.withValues(alpha: 0.45),
                AppColors.black.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgramsSection extends StatelessWidget {
  const _ProgramsSection({required this.title, required this.programs});

  final String title;
  final List<HomeProgramModel> programs;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.5.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: title),
          for (final program in programs) ...[
            SizedBox(height: 3.7.w),
            ProgramCard(program: program),
          ],
        ],
      ),
    );
  }
}
