import '../../../../core/app_assets.dart';
import '../../../../core/di/di.dart';
import '../../../../data/storage/local/app_prefs.dart';

class DuaModel {
  const DuaModel({required this.text, required this.when});

  final String text;
  final String when;
}

/// One Hajj step in the rituals guide. Texts are translation keys.
class RiteModel {
  const RiteModel({
    required this.image,
    required this.title,
    required this.date,
    required this.summary,
    required this.steps,
    required this.duas,
    required this.notes,
    this.counterTitle,
    this.counterHint,
    this.counterChip,
    this.counterButton,
    this.counterParts = const [],
  });

  final String image;
  final String title;
  final String date;
  final String summary;
  final List<String> steps;
  final List<DuaModel> duas;
  final List<String> notes;

  /// Counter card on the rite screen (stoning / tawaf), when the step has one.
  final String? counterTitle;
  final String? counterHint;

  /// Short counter label shown on the step card in the guide.
  final String? counterChip;

  /// Counter screen: the count button label and the parts counted one after
  /// another (e.g. the three Jamarat), 7 each. Empty = one run of 7.
  final String? counterButton;
  final List<String> counterParts;

  // ── Done steps (saved on the device) ──
  static Set<int> doneSteps() => getIt<AppPreferences>().doneRites
      .split(',')
      .where((e) => e.isNotEmpty)
      .map(int.parse)
      .toSet();

  static void markDone(int index) =>
      getIt<AppPreferences>().doneRites = (doneSteps()..add(index)).join(',');

  static const List<RiteModel> hajj = [
    RiteModel(
      image: AppAssets.riteTarwiyah,
      title: 'Day of Tarwiyah',
      date: '8 Dhul Hijjah',
      summary: 'Ihram for Hajj and heading to Mina',
      steps: [
        'Enter Ihram for Hajj from where you stay in Makkah: «Labbaik Hajjan»',
        'Head to Mina with the group (bus 7)',
        'Pray Dhuhr, Asr, Maghrib, Isha and Fajr shortened, not combined',
      ],
      duas: [DuaModel(text: 'Talbiyah dua', when: 'All the way and in Mina')],
      notes: ['Keep to your camp location, tent number and smart wristband'],
    ),
    RiteModel(
      image: AppAssets.launchMakkah,
      title: 'Day of Arafah',
      date: '9 Dhul Hijjah',
      summary: 'The greatest pillar of Hajj · until sunset',
      steps: [
        'Head to Arafah after sunrise',
        'Dhuhr and Asr combined early and shortened',
        'Spend your day in dua and dhikr facing the Qibla',
        'Do not leave Arafah before sunset',
      ],
      duas: [
        DuaModel(
          text: 'Arafah dua',
          when: 'The best dua is the dua of the day of Arafah',
        ),
        DuaModel(
          text: 'Rabbana dua',
          when: 'And pray for yourself and your family as you wish',
        ),
      ],
      notes: [
        'Make sure you are within the boundaries of Arafah (the signs)',
        'Drink plenty of water and use the umbrella',
      ],
    ),
    RiteModel(
      image: AppAssets.riteMuzdalifah,
      title: 'Muzdalifah',
      date: 'Night of 10 Dhul Hijjah',
      summary: 'Staying overnight and collecting pebbles',
      steps: [
        'Pray Maghrib and Isha combined and shortened as soon as you arrive',
        'Spend the night in Muzdalifah',
        'Collect 7 pebbles for Jamrat al-Aqabah (or 70 for all days)',
        'After Fajr make dua facing the Qibla until daylight',
      ],
      duas: [
        DuaModel(
          text: 'Takbir and tahlil dua',
          when: "After Fajr prayer at al-Mash'ar al-Haram",
        ),
      ],
      notes: [
        'A pebble is slightly bigger than a chickpea',
        'The elderly and the weak may leave after midnight',
      ],
    ),
    RiteModel(
      image: AppAssets.riteNahr,
      title: 'Day of Nahr',
      date: '10 Dhul Hijjah',
      summary: 'Aqabah stoning · sacrifice · shaving · Ifadah',
      steps: [
        'Stone Jamrat al-Aqabah with 7 pebbles, saying takbir with each one',
        'The sacrifice (handled by the company, who will inform you)',
        'Shaving or trimming · first release from Ihram',
        "Tawaf al-Ifadah and Hajj Sa'i · second release",
      ],
      duas: [DuaModel(text: 'Takbir dua', when: 'With every pebble')],
      notes: [
        'Stop the Talbiyah when you start stoning al-Aqabah',
        'Do not throw all the pebbles at once',
      ],
      counterTitle: 'Jamarat pebble counter',
      counterHint: '7 pebbles per Jamrah',
      counterChip: 'Pebble counter',
      counterButton: 'Count a pebble',
      counterParts: ['Jamrat al-Aqabah'],
    ),
    RiteModel(
      image: AppAssets.riteTashreeq,
      title: 'Days of Tashreeq',
      date: '11 – 13 Dhul Hijjah',
      summary: 'Staying in Mina and stoning the three Jamarat',
      steps: [
        'Spend the nights of Tashreeq in Mina',
        'After noon stone the small, then the middle, then the big one, 7 each',
        'After the small and middle ones, stand and make dua facing the Qibla',
        'If you leave early, leave Mina on the 12th before sunset',
      ],
      duas: [DuaModel(text: 'Takbir dua', when: 'With every pebble')],
      notes: [
        'Order matters: small ← middle ← big',
        "If you can't, appoint someone to stone on your behalf",
      ],
      counterTitle: 'Jamarat pebble counter',
      counterHint: '7 pebbles per Jamrah',
      counterChip: 'Pebble counter',
      counterButton: 'Count a pebble',
      counterParts: ['Small Jamrah', 'Middle Jamrah', 'Big Jamrah'],
    ),
    RiteModel(
      image: AppAssets.onboardingScene,
      title: 'Farewell Tawaf',
      date: 'Before travel',
      summary: 'Your last moment at the House',
      steps: [
        'Make 7 rounds without ramal or idtiba',
        'Leave for travel right after it',
        'Menstruating and postpartum women are exempt',
      ],
      duas: [
        DuaModel(
          text: 'Pray as you wish and thank Allah for completing it',
          when: 'During Tawaf',
        ),
        DuaModel(text: 'Rabbana dua', when: 'Between the two corners'),
      ],
      notes: ["Don't stay in Makkah after it except for travel needs"],
      counterTitle: 'Tawaf rounds counter',
      counterHint: '7 rounds · counts with you round by round',
      counterChip: 'Rounds counter',
      counterButton: 'Count a round',
    ),
  ];
}
