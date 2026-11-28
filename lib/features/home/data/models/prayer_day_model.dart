import '../../../../core/app_assets.dart';

enum PrayerName { fajr, sunrise, dhuhr, asr, maghrib, isha }

extension PrayerNameX on PrayerName {
  /// Translation key of the prayer name.
  String get key {
    switch (this) {
      case PrayerName.fajr:
        return 'Fajr';
      case PrayerName.sunrise:
        return 'Sunrise';
      case PrayerName.dhuhr:
        return 'Dhuhr';
      case PrayerName.asr:
        return 'Asr';
      case PrayerName.maghrib:
        return 'Maghrib';
      case PrayerName.isha:
        return 'Isha';
    }
  }

  String get calligraphy {
    switch (this) {
      case PrayerName.fajr:
        return AppAssets.calligraphyFajr;
      case PrayerName.sunrise:
        return AppAssets.calligraphySunrise;
      case PrayerName.dhuhr:
        return AppAssets.calligraphyDhuhr;
      case PrayerName.asr:
        return AppAssets.calligraphyAsr;
      case PrayerName.maghrib:
        return AppAssets.calligraphyMaghrib;
      case PrayerName.isha:
        return AppAssets.calligraphyIsha;
    }
  }

  String get icon {
    switch (this) {
      case PrayerName.fajr:
        return AppAssets.prayerFajrIcon;
      case PrayerName.sunrise:
        return AppAssets.prayerSunriseIcon;
      case PrayerName.dhuhr:
        return AppAssets.prayerDhuhrIcon;
      case PrayerName.asr:
        return AppAssets.prayerAsrIcon;
      case PrayerName.maghrib:
        return AppAssets.prayerMaghribIcon;
      case PrayerName.isha:
        return AppAssets.prayerIshaIcon;
    }
  }

  /// Sunrise is listed but is not a prayer you get reminded for.
  bool get hasAlert => this != PrayerName.sunrise;
}

class PrayerTimeItem {
  const PrayerTimeItem({required this.name, required this.time});

  final PrayerName name;
  final DateTime time;
}

/// One day of prayer times plus where "now" sits between two prayers.
class PrayerDayModel {
  const PrayerDayModel({
    required this.date,
    required this.items,
    required this.next,
    required this.previousTime,
    required this.now,
  });

  final DateTime date;
  final List<PrayerTimeItem> items;
  final PrayerTimeItem next;
  final DateTime previousTime;
  final DateTime now;

  Duration get timeLeft => next.time.difference(now);

  /// 0 → just after the previous prayer, 1 → at the next prayer.
  double get progress {
    final total = next.time.difference(previousTime).inSeconds;
    if (total <= 0) return 0;
    return (now.difference(previousTime).inSeconds / total).clamp(0.0, 1.0);
  }
}
