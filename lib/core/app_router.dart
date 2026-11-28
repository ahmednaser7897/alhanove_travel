import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/strings_manager.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/features/auth/view/screens/login_screen.dart'
    show LoginScreen;
import 'package:alhanove_travel/features/auth/view/screens/register_screen.dart';

import 'package:alhanove_travel/features/more/view/screens/profile_screen.dart';


import 'package:alhanove_travel/features/splash/view/screens/launch_screen.dart';
import 'package:alhanove_travel/features/splash/view/screens/onboarding_screen.dart';
import 'package:alhanove_travel/features/splash/view/screens/splash_screen.dart';

import 'helpers/fade_page_route.dart';

import '../features/auth/controller/login_cubit.dart';
import '../features/auth/view/screens/change_password_screen.dart';
import '../features/auth/view/screens/forget_password_screen.dart';
import '../features/auth/view/screens/otp_verification_screen.dart';


import '../features/home/view/screens/notifications_screen.dart';
import '../features/main_screen/view/screens/main_screen.dart';


import '../features/more/view/screens/more_screen.dart';
import '../features/home/view/screens/prayer_times_screen.dart';


class Routes {
  static const String splash = "/";
  static const String launch = "/launch";
  static const String onBoarding = "/onBoarding";
  static const String mainScreen = "/MainScreen";
  static const String loginScreen = "/loginScreen";
  static const String forgetPasswordScreen = "/forgetPasswordScreen";
  static const String otpVerificationScreen = "/otpVerificationScreen";
  static const String changePasswordScreen = "/changePasswordScreen";
  static const String registerScreen = "/registerScreen";
  static const String carDetails = "/carDetails";
  static const String packagesDetails = "/packagesDetails";
  static const String notification = "/notification";
  static const String prayerTimes = "/prayerTimes";

  static const String more = "/more";
  static const String profile = "/more/profile";
  

}

class AppRouter {
  static Route<dynamic> generatedRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.launch:
        return FadePageRoute(
          builder: (_) => const LaunchScreen(),
          duration: const Duration(milliseconds: 500),
          settings: settings,
        );
      case Routes.onBoarding:
        return FadePageRoute(
          builder: (_) => const OnboardingScreen(),
          settings: settings,
        );

      case Routes.mainScreen:
        return MaterialPageRoute(builder: (_) => const MainScreen());
      case Routes.loginScreen:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case Routes.forgetPasswordScreen:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());
      case Routes.otpVerificationScreen:
        final challengeId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<LoginCubit>(),
            child: OtpVerificationScreen(challengeId: challengeId),
          ),
        );
      case Routes.changePasswordScreen:
        final resetToken = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<LoginCubit>(),
            child: ChangePasswordScreen(resetToken: resetToken),
          ),
        );
      case Routes.registerScreen:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case Routes.more:
        return MaterialPageRoute(builder: (_) => const MoreScreen());
      case Routes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case Routes.notification:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      case Routes.prayerTimes:
        return MaterialPageRoute(builder: (_) => const PrayerTimesScreen());
      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text(AppStrings.noRouteFound)),
        body: const Center(child: Text(AppStrings.noRouteFound)),
      ),
    );
  }

  static String getInitialRoute(String initialRoute) {
    return initialRoute;
  }
}
