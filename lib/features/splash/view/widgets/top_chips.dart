import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/app_assets.dart';
import '../../../../core/app_cubit/app_cubit.dart';
import '../../../../core/constants.dart';
import '../../../../core/di/di.dart';
import '../../../../core/extensions.dart';
import '../../../componnents/glass_chip.dart';

/// Guest chip + language chip shown at the top of the launch and onboarding screens.
class TopChips extends StatelessWidget {
  const TopChips({super.key, required this.onGuestTap});

  final VoidCallback onGuestTap;

  @override
  Widget build(BuildContext context) {
    final appCubit = getIt<AppCubit>();
    final bool isAr = appCubit.isArSelected;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GlassChip(
          text: 'Guest'.tr(),
          onTap: onGuestTap,
        ),
        GlassChip(
          text: isAr ? 'Arabic language'.tr() : 'English'.tr(),
          icon: AppAssets.chevronDown,
          padding: EdgeInsetsDirectional.only(start: 4.5.w, end: 3.6.w),
          onTap: () => appCubit.changeLang(
            isAr ? Constants.enLanguage : Constants.arLanguage,
          ),
        ),
      ],
    );
  }
}
