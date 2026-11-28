import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:alhanove_travel/core/constants.dart';
import 'app_colors.dart';
import 'extensions.dart';

class AppTextStyle {
  static String  get fontFamily => getIt<AppPreferences>().lang == 'ar' ? Constants.arFont : Constants.enFont;
  
  static TextStyle get headline => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.textMain,
    fontFamily: fontFamily,
  );

  static TextStyle get subHeadline => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.textMain,
    fontFamily: fontFamily,
  );
  static TextStyle get smallHeadline => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.textMain,
    fontFamily: fontFamily,
  );
  static TextStyle get title => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textMain,
    fontFamily: fontFamily,
  );

  static TextStyle get subTitle => TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textMain,
    fontFamily: fontFamily,
  );

  static TextStyle get body => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.normal,
    color: AppColors.textSub,
    fontFamily: fontFamily,
  );

  static TextStyle get subBody => TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeight.normal,
    color: AppColors.textSub,
    fontFamily: fontFamily,
  );
  static TextStyle get smallBody => TextStyle(
    fontSize: 10.sp,
    fontWeight: FontWeight.normal,
    color: AppColors.textSub,
    fontFamily: fontFamily,
  );

  static TextStyle get hint => TextStyle(
    fontSize: 9.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.hintText,
    fontFamily: fontFamily,
  );

  static TextStyle get subHint => TextStyle(
    fontSize: 8.sp,
    fontWeight: FontWeight.normal,
    color: AppColors.hintText,
    fontFamily: fontFamily,
  );
  static TextStyle get smallHint => TextStyle(
    fontSize: 7.sp,
    fontWeight: FontWeight.normal,
    color: AppColors.hintText,
    fontFamily: fontFamily,
  );
  static TextStyle get button => TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
    fontFamily: fontFamily,
  );

  static TextStyle getTextStyle(
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
  ) {
    return TextStyle(
      fontSize: fontSize ?? 14.sp,
      color: color ?? AppColors.white ,
      fontWeight: fontWeight ?? FontWeight.normal,
    );
  }
}
