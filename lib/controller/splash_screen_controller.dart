import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/routes_manager.dart';
import 'package:musicapp/core/resources/timer_manager.dart';

class SplashScreenController {
  static void navigateToOnboardingScreen(BuildContext context) {
    Future.delayed(TimerManager.splashScreenDuration, () {
      if (context.mounted) {
        Navigator.pushReplacementNamed(context, RouteName.kOnboardingScreen);
      }
    });
  }
}
