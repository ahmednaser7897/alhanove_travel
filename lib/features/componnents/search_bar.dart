import 'package:badges/badges.dart' as badges;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/text_style.dart';
import 'package:alhanove_travel/features/componnents/custom_text_field.dart';
import 'package:alhanove_travel/features/componnents/icon_button.dart'
    show AppMainIconButton;

import '../../../../core/app_assets.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_sized_box.dart';
import 'app_asset_image.dart';

class AppSearchBar extends StatelessWidget {
  const AppSearchBar({
    super.key,
    required this.controller,
    this.validator,
    this.hint,
    this.onSave,
    this.onChange,
    this.onTap,
    this.onFieldSubmitted,
    this.onFiterTap,
    this.readOnly = false,
    this.icon = AppAssets.filter,
    this.onTapIconButton,
    this.type,
    this.filterIconColor = AppColors.primary,
    this.badgeCount = 0,
  });
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? hint;
  final Function(String)? onSave;
  final Function(String)? onChange;
  final String icon;
  final Function()? onTap;
  final Function(String)? onFieldSubmitted;
  final Function(String)? onFiterTap;
  final dynamic Function()? onTapIconButton;
  final Color filterIconColor;
  final bool readOnly;
  final TextInputType? type;
  final int badgeCount;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomTextField(
            readOnly: readOnly,
            controller: controller,
            hint: hint ?? 'Search by name'.tr(),
            type: type ?? TextInputType.text,
            onChange: onChange,
            onFieldSubmitted: onFieldSubmitted,
            onTap: onTap,
            onSaved: onSave,
            prefix: const AppAssetImage(
              uri: AppAssets.search,
              color: AppColors.primary,
              fit: BoxFit.scaleDown,
              width: 23,
              height: 23,
            ),
            validator: (value) {
              return null;
            },
          ),
        ),
        if (onTapIconButton != null) ...[
          AppSizedBox.w2,
          badges.Badge(
            showBadge: badgeCount > 0,
            badgeContent: Text(
              '$badgeCount',
              style: AppTextStyle.smallBody.copyWith(color: AppColors.black),
            ),
            badgeStyle: const badges.BadgeStyle(
              badgeColor: AppColors.primary,
              elevation: 2,
              padding: EdgeInsets.all(6),
            ),
            position: badges.BadgePosition.topEnd(top: -10, end: -4),
            child: AppMainIconButton(
              isCirclar: true,
              borderColor: filterIconColor,
              icon: icon,
              iconColor: filterIconColor,
              padding: 10,
              onTap: () {
                if (onTapIconButton != null) {
                  onTapIconButton!();
                }
              },
            ),
          ),
        ],
      ],
    );
  }
}
