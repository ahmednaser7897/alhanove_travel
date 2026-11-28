import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/app_colors.dart';
import 'package:alhanove_travel/core/app_router.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/core/text_style.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:alhanove_travel/my_app.dart';

class LoginRequiredDialog {
  static Future<void> show({required Function() onTap}) async {
    final context = navigatorKey.currentState!.context;
    if (getIt<AppPreferences>().isUserLogin) {
      onTap();
    } else {
      return await showDialog(
        context: context,
        barrierDismissible: true,
        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text('Login Required'.tr(), style: AppTextStyle.title),
            content: Text(
              'You need to log in to access this feature.'.tr(),
              style: AppTextStyle.subTitle,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel'.tr(), style: AppTextStyle.body),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    Routes.loginScreen,
                    (route) => false,
                  );
                },
                child: Text(
                  'Login'.tr(),
                  style: AppTextStyle.body.copyWith(color: AppColors.primary),
                ),
              ),
            ],
          );
        },
      );
    }
  }
}
