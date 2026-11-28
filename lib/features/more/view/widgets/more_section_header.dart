import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/text_style.dart';

class MoreSectionHeader extends StatelessWidget {
  final String title;

  const MoreSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(title, style: AppTextStyle.smallHeadline),
        ],
      ),
    );
  }
}
