import 'package:flutter/material.dart';
import 'package:musicapp/controller/splash_screen_controller.dart';
import 'package:musicapp/core/resources/routes_manager.dart';
import 'package:musicapp/features/splashscreen/widget/custom_widget_splash_screen.dart';

import 'dart:async';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    SplashScreenController.navigateToOnboardingScreen(context);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: CustomWidgetSplashScreen());
  }
}
