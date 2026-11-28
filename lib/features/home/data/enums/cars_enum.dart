import 'package:easy_localization/easy_localization.dart';

enum CarType { bestSeller, latest, youth, women }

extension CarTypeExtension on CarType {
  String get name {
    switch (this) {
      case CarType.bestSeller:
        return "Best Seller".tr();
      case CarType.latest:
        return "Latest Cars".tr();
      case CarType.youth:
        return "Youth Cars".tr();
      case CarType.women:
        return "Women's Cars".tr();
    }
  }

  String get value {
    switch (this) {
      case CarType.bestSeller:
        return "best_seller";
      case CarType.latest:
        return "new";
      case CarType.youth:
        return "youth";
      case CarType.women:
        return "women";
    }
  }
}
