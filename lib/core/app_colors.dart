import 'package:flutter/material.dart';

class AppColors {
  // static const Color backGround = Color(0xFF131222);
  // static const Color backGround2 = Color(0xFF1b1a28);
  // static const Color textMain = Colors.white;
  // static const Color textSub = Color(0xFFB3B3B3);
  static const Color backGround = Color(0xFFf3eee7);
  static const Color backGround2 = Color(0xFFFFFFFF);
   static const Color backGround3 = Color(0xFFFFF7E6);
  static const Color textMain = Color(0xFF172022);
  static const Color textSub = Color(0xFF5C3D00);

  static const Color primary = Color(0xFFA8161F);
  static const Color primaryLight = Color(0xFFD7343C);
  static const Color primaryDark = Color(0xFF8F0F17);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryLight, primaryDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  static Color borderColor = Colors.white.withValues(alpha: .05);
  static Color shadowColor = Colors.black.withValues(alpha: .4);
  static Color iconBorderColor = Colors.white.withValues(alpha: 0.08);
  static const Color darkGrey = Color(0xff6E6A7C);
  static const Color lightgrey = Color(0xffa5a5a5);
  static const Color grey = Color(0xff7F7F7F);
  static const Color black = Color(0xff000000);
  static const Color white = Color(0xffFFFFFF);
  static const Color filler = Color(0xfff2f2f2);
  static const Color yellow = Colors.yellow;
  static const Color border = Color(0xffFDE2D7);
  static const Color green = Color(0xff0EAB00);
  static const Color deepPurple = Color.fromARGB(255, 6, 5, 8);
  static const Color red = Color(0xffAB0000);
  static const Color darkBlue = Color(0xff182775);
  static const Color hintText = Color(0xffBABABA);
  static const Color unSelectedNav = Color(0xffD1D1D1);
  static const Color iconBackGround = Color(0xffa26912);
  static const Color fillerBackGround = Color(0xffFAF8F6);
  static const Color textFieldHint = Color(0xff373948);
  static Color shimmerGradientColorStart = Colors.grey.shade300;
  static Color shimmerGradientColorEnd = Colors.grey.shade100;

  // new colors
  static const Color orange = Color(0xffFF7D53);
  static const Color blue = Color(0xff0087FF); // color with 80% opacity
  static const Color error = red; // red color

  static const Color transparent = Colors.transparent;

  // launch / onboarding (Figma: AR - Launch, AR - Onboarding)
  static const Color splashGradient1 = Color(0xFF172022);
  static const Color splashGradient2 = Color(0xFF3A0E12);
  static const Color splashGradient3 = Color(0xFF8E0F16);
  static const Color brandGradientMid = Color(0xFF3A0E12);
  static const Color brandGradientEnd = Color(0xFF8E0F16);
  static const Color photoScrimDark = Color(0xFF080A0D);
  static const Color photoScrimRed = Color(0xFF4D080F);
  static const Color ctaGradientEnd = Color(0xFFB3161F);
  static const Color ctaGlow = Color(0xFFC8202A);
  static const Color textSecondary = Color(0xFF56625F);
  static const Color cardBorder = Color(0xFFE7E0D8);
  static const Color goldTileStart = Color(0xFFFFFDF8);
  static const Color goldTileEnd = Color(0xFFF2E4C8);
  static const Color goldBorder = Color(0xFFC9A86A);
  static const Color goldShadow = Color(0xFF78571F);

  // home / prayer times (Figma: AR - Home, AR - Prayer Times)
  static const Color homeBackground = Color(0xFFF2F0EA);
  static const Color darkSurface = Color(0xFF0E1415);
  static const Color accentRed = Color(0xFFC81F29);
  static const Color ritualsScrimEnd = Color(0xFF6B0A12);
  static const Color talbiyahGold = Color(0xFFE9C98B);
  static const Color bannerScrim = Color(0xFF0D0A0A);
  static const Color badgeGold = Color(0xFF7A5A1C);
  static const Color offWhite = Color(0xFFF4F6F5);
  static const Color goldRing = Color(0xFFE3C891);
  static const Color goldLight = Color(0xFFF6E3B4);
  static const Color goldMid = Color(0xFFE9CF95);
  static const Color goldDeep = Color(0xFFC9A35A);
  static const Color backButtonBorder = Color(0xFF2C3739);

  // rituals guide (Figma: AR - Rituals Hub, AR - Rite)
  static const Color progressCardStart = Color(0xFF1D2628);
  static const Color goldSoft = Color(0xFFF0C97A);
  static const Color noteIcon = Color(0xFF9A5D00);
  static const Color bottomBarBackground = Color(0xFFF7F4F1);

  static const LinearGradient calligraphyGoldGradient = LinearGradient(
    colors: [goldLight, goldMid, goldDeep],
    stops: [0, 0.45, 1],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient prayerProgressGradient = LinearGradient(
    colors: [goldDeep, goldLight],
    begin: AlignmentDirectional.centerEnd,
    end: AlignmentDirectional.centerStart,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [textMain, brandGradientMid, brandGradientEnd],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient ctaGradient = LinearGradient(
    colors: [primaryLight, ctaGradientEnd],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient goldTileGradient = LinearGradient(
    colors: [goldTileStart, goldTileEnd],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
