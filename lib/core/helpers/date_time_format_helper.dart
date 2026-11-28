import 'package:easy_localization/easy_localization.dart';
import 'package:hijri/hijri_calendar.dart';

import 'localized_digits.dart';

/// Locale-aware formatting for times and dates (Arabic uses Arabic-Indic digits).
class DateTimeFormatHelper {
  static String _locale(bool isArabic) => isArabic ? 'ar' : 'en';

  /// 4:44 AM  /  ٤:٤٤ ص
  static String time(DateTime time, {required bool isArabic}) =>
      DateFormat('h:mm a', _locale(isArabic))
          .format(time)
          .localizedDigits(isArabic);

  /// Friday  /  الجمعة
  static String weekday(DateTime date, {required bool isArabic}) =>
      DateFormat('EEEE', _locale(isArabic)).format(date);

  /// Friday, 6 November 2026  /  الجمعة، ٦ نوفمبر ٢٠٢٦
  static String gregorian(DateTime date, {required bool isArabic}) =>
      DateFormat(isArabic ? 'EEEE، d MMMM y' : 'EEEE, d MMMM y', _locale(isArabic))
          .format(date)
          .localizedDigits(isArabic);

  static HijriCalendar _hijri(DateTime date, bool isArabic) {
    HijriCalendar.setLocal(_locale(isArabic));
    return HijriCalendar.fromDate(date);
  }

  static String hijriDay(DateTime date, {required bool isArabic}) =>
      _hijri(date, isArabic).hDay.toString().localizedDigits(isArabic);

  static String hijriMonth(DateTime date, {required bool isArabic}) =>
      _hijri(date, isArabic).getLongMonthName();

  /// 1448 AH  /  ١٤٤٨ هـ
  static String hijriYear(DateTime date, {required bool isArabic}) =>
      '${_hijri(date, isArabic).hYear.toString().localizedDigits(isArabic)} ${'AH'.tr()}';

  /// 26 Jumada al-Ula 1448 AH  /  ٢٦ جمادى الأولى ١٤٤٨ هـ
  static String hijriFull(DateTime date, {required bool isArabic}) =>
      '${hijriDay(date, isArabic: isArabic)} ${hijriMonth(date, isArabic: isArabic)} ${hijriYear(date, isArabic: isArabic)}';

  /// In 4 h 20 m  /  بعد ٤ س ٢٠ د
  static String countdown(Duration left, {required bool isArabic}) {
    final int minutes = left.inMinutes < 0 ? 0 : left.inMinutes;
    return 'In {} h {} m'.tr(
      args: [
        (minutes ~/ 60).toString().localizedDigits(isArabic),
        (minutes % 60).toString().localizedDigits(isArabic),
      ],
    );
  }
}
