import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/app_colors.dart';
import '../../../../core/extensions.dart';
import '../../../../core/helpers/localized_digits.dart';
import '../../../../core/text_style.dart';
import '../../../componnents/custom_app_bar.dart';
import '../../../componnents/custom_button.dart';
import '../../../componnents/launch_glow.dart';
import '../../data/models/rite_model.dart';

/// Simple first version of the stoning / tawaf counter (no Figma yet).
/// Counts 7 for each part in [RiteModel.counterParts], one part after another.
class RiteCounterScreen extends StatefulWidget {
  const RiteCounterScreen({super.key, required this.index});

  final int index;

  @override
  State<RiteCounterScreen> createState() => _RiteCounterScreenState();
}

class _RiteCounterScreenState extends State<RiteCounterScreen> {
  static const int _target = 7;

  int _part = 0;
  int _count = 0;
  bool _complete = false;

  RiteModel get _rite => RiteModel.hajj[widget.index];

  void _tap() {
    if (_complete) return;
    HapticFeedback.selectionClick();
    setState(() {
      _count++;
      if (_count < _target) return;
      HapticFeedback.heavyImpact();
      if (_part < _rite.counterParts.length - 1) {
        _part++;
        _count = 0;
      } else {
        _complete = true;
      }
    });
  }

  void _reset() => setState(() {
    _part = 0;
    _count = 0;
    _complete = false;
  });

  @override
  Widget build(BuildContext context) {
    final bool isAr = context.locale.languageCode == 'ar';
    final List<String> parts = _rite.counterParts;

    return Scaffold(
      backgroundColor: AppColors.backGround,
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(title: _rite.counterTitle!.tr()),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _tap,
        child: Stack(
          children: [
            PositionedDirectional(
              end: -13.6.w,
              top: 13.6.w,
              child: LaunchGlow(size: 77.3.w, blurSigma: 13.6.w, opacity: 0.08),
            ),
            SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                5.5.w,
                MediaQuery.paddingOf(context).top + 15.w,
                5.5.w,
                MediaQuery.paddingOf(context).bottom + 6.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _rite.counterTitle!.tr(),
                    style: AppTextStyle.headline.copyWith(
                      color: AppColors.textMain,
                      fontSize: 24.3.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${_rite.counterHint!.tr()} · ${'Tap anywhere on the screen to add one'.tr()}',
                    style: AppTextStyle.body.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12.2.sp,
                    ),
                  ),
                  SizedBox(height: 5.w),

                  // ── Parts (Jamarat), counted in order ──
                  if (parts.isNotEmpty)
                    Wrap(
                      spacing: 1.8.w,
                      runSpacing: 1.8.w,
                      children: [
                        for (int i = 0; i < parts.length; i++)
                          Container(
                            height: 8.6.w,
                            padding: EdgeInsets.symmetric(horizontal: 3.6.w),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.3.w),
                              gradient: i == _part
                                  ? AppColors.ctaGradient
                                  : null,
                              color: i == _part
                                  ? null
                                  : AppColors.white.withValues(
                                      alpha: i < _part || _complete ? 0.9 : 0.55,
                                    ),
                              border: i == _part
                                  ? null
                                  : Border.all(
                                      color: AppColors.white.withValues(alpha: 0.85),
                                    ),
                            ),
                            child: Text(
                              parts[i].tr(),
                              style: AppTextStyle.body.copyWith(
                                color: i == _part
                                    ? AppColors.white
                                    : i < _part
                                    ? AppColors.primary
                                    : AppColors.textSecondary,
                                fontSize: 11.3.sp,
                              ),
                            ),
                          ),
                      ],
                    ),
                  SizedBox(height: 10.w),

                  // ── 7 pebbles / rounds ──
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 2.7.w,
                    runSpacing: 2.7.w,
                    children: [
                      for (int i = 0; i < _target; i++)
                        Container(
                          width: 9.w,
                          height: 9.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: i < _count || _complete
                                ? AppColors.ctaGradient
                                : null,
                            color: i < _count || _complete ? null : AppColors.white,
                            border: Border.all(
                              color: AppColors.textMain.withValues(alpha: 0.08),
                            ),
                            boxShadow: i < _count || _complete
                                ? [
                                    BoxShadow(
                                      color: AppColors.ctaGlow.withValues(alpha: 0.35),
                                      offset: Offset(0, 1.w),
                                      blurRadius: 2.7.w,
                                    ),
                                  ]
                                : null,
                          ),
                          child: Text(
                            '${i + 1}'.localizedDigits(isAr),
                            style: AppTextStyle.body.copyWith(
                              color: i < _count || _complete
                                  ? AppColors.white
                                  : AppColors.textSecondary,
                              fontSize: 11.3.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 6.w),
                  Text.rich(
                    TextSpan(
                      text: '${_complete ? _target : _count}'.localizedDigits(isAr),
                      style: AppTextStyle.headline.copyWith(
                        color: AppColors.accentRed,
                        fontSize: 48.7.sp,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                      children: [
                        TextSpan(
                          text: ' ${'of {}'.tr(args: ['$_target'])}'.localizedDigits(isAr),
                          style: AppTextStyle.body.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 15.6.sp,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (_complete)
                    Text(
                      'Counting complete, may Allah accept it'.tr(),
                      textAlign: TextAlign.center,
                      style: AppTextStyle.body.copyWith(
                        color: AppColors.primary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  SizedBox(height: 12.w),
                  CustomButton(
                    text: _rite.counterButton!.tr(),
                    height: 12.7.w,
                    fontsize: 13.9,
                    onTap: _complete ? null : _tap,
                  ),
                  SizedBox(height: 4.w),
                  Center(
                    child: GestureDetector(
                      onTap: _reset,
                      child: Text(
                        'Reset count'.tr(),
                        style: AppTextStyle.body.copyWith(
                          color: AppColors.primary,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
