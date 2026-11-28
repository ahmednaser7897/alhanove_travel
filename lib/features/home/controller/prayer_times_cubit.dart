import 'dart:async';

import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../data/models/prayer_day_model.dart';

part 'prayer_times_state.dart';

/// Calculates the prayer times on the device (no API): Egyptian General
/// Authority of Survey method, Shafi'i Asr. Refreshes every 30 seconds so the
/// countdown and the "next" highlight stay current.
@injectable
class PrayerTimesCubit extends Cubit<PrayerTimesState> {
  PrayerTimesCubit() : super(PrayerTimesInitial());

  static PrayerTimesCubit get(BuildContext context) =>
      context.read<PrayerTimesCubit>();

  // Cairo until the screen gets the device location.
  static final Coordinates _coordinates = Coordinates(30.0444, 31.2357);

  Timer? _timer;

  // ── Prayer times ──
  void getPrayerTimes() {
    _emitDay();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _emitDay());
  }

  void _emitDay() {
    try {
      emit(PrayerTimesLoaded(data: _buildDay(DateTime.now())));
    } catch (e) {
      emit(PrayerTimesError(error: e.toString()));
      debugPrint('PrayerTimesCubit: $e');
    }
  }

  PrayerDayModel _buildDay(DateTime now) {
    final today = _itemsFor(now);
    final upcomingToday = today.where(
      (item) => item.name.hasAlert && item.time.isAfter(now),
    );

    // After Isha: show tomorrow, counting down to its Fajr.
    if (upcomingToday.isEmpty) {
      final tomorrowDate = now.add(const Duration(days: 1));
      final tomorrow = _itemsFor(tomorrowDate);
      return PrayerDayModel(
        date: tomorrowDate,
        items: tomorrow,
        next: tomorrow.first,
        previousTime: today.last.time,
        now: now,
      );
    }

    final next = upcomingToday.first;
    final passed = today.where(
      (item) => item.name.hasAlert && !item.time.isAfter(now),
    );
    final DateTime previousTime = passed.isNotEmpty
        ? passed.last.time
        : _itemsFor(now.subtract(const Duration(days: 1))).last.time;

    return PrayerDayModel(
      date: now,
      items: today,
      next: next,
      previousTime: previousTime,
      now: now,
    );
  }

  List<PrayerTimeItem> _itemsFor(DateTime date) {
    final params = CalculationMethod.egyptian.getParameters()
      ..madhab = Madhab.shafi;
    final times = PrayerTimes(_coordinates, DateComponents.from(date), params);
    return [
      PrayerTimeItem(name: PrayerName.fajr, time: times.fajr),
      PrayerTimeItem(name: PrayerName.sunrise, time: times.sunrise),
      PrayerTimeItem(name: PrayerName.dhuhr, time: times.dhuhr),
      PrayerTimeItem(name: PrayerName.asr, time: times.asr),
      PrayerTimeItem(name: PrayerName.maghrib, time: times.maghrib),
      PrayerTimeItem(name: PrayerName.isha, time: times.isha),
    ];
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
