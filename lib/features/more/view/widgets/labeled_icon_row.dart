import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/text_style.dart';

class LabeledIconRow extends StatelessWidget {
  final String iconPath;
  final String label;
  final String value;
  final Function()? onTap;

  const LabeledIconRow({
    super.key,
    required this.iconPath,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset(iconPath, width: 18, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyle.smallBody.copyWith(
                      color: AppColors.textSub,
                    ),
                  ),
                  Text(value, style: AppTextStyle.subTitle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
