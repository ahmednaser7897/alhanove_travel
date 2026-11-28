import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/app_colors.dart';
import '../../../../core/app_router.dart';
import '../../../../core/extensions.dart';
import '../widgets/logo_tile.dart';

/// Figma: AR - Launch – Splash. Brand gradient + logo, then the launch screen.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Duration _delay = Duration(seconds: 2);
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer(_delay, _goNext);
  }

  void _goNext() {
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    Navigator.pushReplacementNamed(context, Routes.launch);
  }

  @override
  void dispose() {
   // timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: 
                LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.splashGradient1,
                    AppColors.splashGradient2,
                    AppColors.splashGradient3,
                  ],
                ),
              ),
            ),
           
             Align(
              alignment: AlignmentDirectional.center,
              child: LogoTile(size: 55.w),
            ),
          ],
        ),
      ),
    );
  }
}
