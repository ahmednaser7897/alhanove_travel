import '../../../../core/app_assets.dart';

enum ProgramBadgeType { mostRequested, hajj, ramadanUmrah }

/// A Hajj / Umrah program shown as a photo card on the home screen.
/// Texts are translation keys. Static until the programs API is ready.
class HomeProgramModel {
  const HomeProgramModel({
    required this.image,
    required this.title,
    required this.route,
    required this.price,
    required this.badge,
  });

  final String image;
  final String title;
  final String route;
  final int price;
  final ProgramBadgeType badge;

  static const List<HomeProgramModel> hajjPrograms = [
    HomeProgramModel(
      image: AppAssets.programHajj1,
      title: 'Program 1 · Private flight',
      route: 'Madinah 3 → Makkah 5, Fairmont',
      price: 2200000,
      badge: ProgramBadgeType.mostRequested,
    ),
    HomeProgramModel(
      image: AppAssets.programHajj2,
      title: 'Program 2 · Madinah · Tarwiyah',
      route: 'Madinah 3 → Jeddah 5, charter flight',
      price: 1700000,
      badge: ProgramBadgeType.hajj,
    ),
    HomeProgramModel(
      image: AppAssets.programHajj3,
      title: 'Program 3 · Saudia Airlines',
      route: 'Madinah 2 → Jeddah 4',
      price: 1650000,
      badge: ProgramBadgeType.hajj,
    ),
  ];

  static const List<HomeProgramModel> umrahPrograms = [
    HomeProgramModel(
      image: AppAssets.programUmrah1,
      title: 'Program 1 · Fairmont Makkah · Quran completion',
      route: 'Madinah 3 → Makkah 10',
      price: 865000,
      badge: ProgramBadgeType.ramadanUmrah,
    ),
    HomeProgramModel(
      image: AppAssets.programUmrah2,
      title: 'Program 2 · Royal Gold floor',
      route: 'Madinah 3 → Makkah 10, Royal Gold',
      price: 985000,
      badge: ProgramBadgeType.ramadanUmrah,
    ),
  ];
}
