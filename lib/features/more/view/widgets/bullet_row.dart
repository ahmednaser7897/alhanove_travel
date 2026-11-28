import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/text_style.dart';

class BulletRow extends StatelessWidget {
  final String text;

  const BulletRow({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: AppTextStyle.body.copyWith(height: 1.4)),
          ),
        ],
      ),
    );
  }
}
