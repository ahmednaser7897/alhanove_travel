part of 'prayer_times_cubit.dart';

@immutable
abstract class PrayerTimesState {}

class PrayerTimesInitial extends PrayerTimesState {}

// ── Prayer times ──
class PrayerTimesLoaded extends PrayerTimesState {
  final PrayerDayModel data;

  PrayerTimesLoaded({required this.data});
}

class PrayerTimesError extends PrayerTimesState {
  final String error;

  PrayerTimesError({required this.error});
}
