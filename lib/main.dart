import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/constants.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'core/bloc_observer.dart';
import 'data/storage/local/app_prefs.dart';
import 'my_app.dart';

void main() async {
  //By default, the splash screen will be removed when Flutter has drawn the first frame.
  // If you would like the splash screen to remain while your app initializes,
  // you can use the preserve() and remove() methods together.
  // Pass the preserve() method the value returned from WidgetsFlutterBinding.
  //ensureInitialized() to keep the splash on screen. Later,
  //when your app has initialized, make a call to remove() to remove the splash screen.
  WidgetsFlutterBinding.ensureInitialized();
  //await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //NotificationService.instance.initialize();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await EasyLocalization.ensureInitialized();
  //BlocObserver must be set before any Bloc is created
  //it must be before this: await configureDependencies();
  Bloc.observer = MyBlocObserver();
  await configureDependencies();

  runApp(
    EasyLocalization(
      supportedLocales: Constants.supportedLocales,
      path: Constants.translationsPath,
      fallbackLocale: const Locale(Constants.defaultLanguage),
      startLocale: Locale(getIt<AppPreferences>().lang),
      child: const MyApp(),
    ),
  );
}
