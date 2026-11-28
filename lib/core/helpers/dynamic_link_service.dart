// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';

import 'package:alhanove_travel/my_app.dart';

import '../app_router.dart';

class DynamicLinkService {
  late final AppLinks _appLinks;
  Uri? _pendingUri;
  Future<void> initDeepLinking() async {
    _appLinks = AppLinks();

    // Stream for when app is open
    _appLinks.uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        log("initdeeplinking2");
        _handleDeepLink(uri);
      }
    });

    // Cold start
    Uri? initialUri = await _appLinks.getInitialLink();
    if (initialUri != null) {
      log("initdeeplinking3");
      _handleDeepLink(initialUri, coldStart: true);
    }
  }

  void _handleDeepLink(Uri uri, {bool coldStart = false}) {
    log("initdeeplinking4");
    log("Received deep link: $uri");

    _pendingUri = uri;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      log("initdeeplinking5");
      await _navigateToDeepLink(coldStart: coldStart);
    });
  }

  // Future<bool> _checkIfUserIsLoggedIn() async {
  //   // var loginStatus = await Utils.getBool(R.pref.isLoggedIn);
  //   // return (loginStatus == null) ? false : loginStatus;
  //   return true; // For testing purposes, assume user is logged in
  // }

  Future<void> _navigateToDeepLink({bool coldStart = false}) async {
    log("initdeeplinking6");
    if (_pendingUri == null) return;
    log("initdeeplinking7");
    final uri = _pendingUri!;
    _pendingUri = null;
    log("initdeeplinking8");
    // bool isLoggedIn = await _checkIfUserIsLoggedIn();
    // if (!isLoggedIn) {
    //   log("initdeeplinking9");
    //   navigatorKey.currentState?.pushReplacement(MaterialPageRoute(
    //     builder: (context) => const IntroScreen(),
    //   ));
    // } else {
    //   log("initdeeplinking10");
    while (navigatorKey.currentState == null) {
      await Future.delayed(const Duration(milliseconds: 50));
    }
    await goToSpasifcPage(uri, coldStart: coldStart);
    //}
  }

  Future<void> goToSpasifcPage(Uri uri, {bool coldStart = false}) async {
    log("initdeeplinking13");
    if (uri.pathSegments.length >= 2 && uri.pathSegments[0] == 'Car') {
      final carId = uri.pathSegments[1];
      log("Test Deep Linking 7");

      log("carId: $carId");

      if (carId.isNotEmpty) {
        log("Navigating to CarDetailsPage with carId: $carId");
        await navigatorKey.currentState?.pushNamed(
          Routes.carDetails,
          arguments: carId,
        );
        await goToMainScreen(navigatorKey.currentState!.context);
      }
    } else if (uri.pathSegments.length >= 2 &&
        uri.pathSegments[0] == 'Package') {
      final packageId = uri.pathSegments[1];
      log("Test Deep Linking 7");

      log("packageId: $packageId");

      if (packageId.isNotEmpty) {
        log("Navigating to packageDetailsPage with packageId: $packageId");
        await navigatorKey.currentState?.pushNamed(
          Routes.packagesDetails,
          arguments: {'id': packageId, 'packageType': 'care'},
        );
        await goToMainScreen(navigatorKey.currentState!.context);
      }
    }
  }

  Future<void> goToMainScreen(BuildContext context) async {
    log("initdeeplinking15");
    // if (SharedPreferenceHelper.loadUserData().userID != null) {
    //   log("initdeeplinking17");
    //   await Navigator.pushReplacementNamed(
    //       context, RouteManager.templateFoodScreen);
    // } else {
    log("initdeeplinking18");
    await Navigator.pushReplacementNamed(context, Routes.mainScreen);
    //}
    log("initdeeplinking19");
  }
}
