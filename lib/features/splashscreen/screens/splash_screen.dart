import 'package:flutter/material.dart';
import 'package:musicapp/features/splashscreen/widget/custom_widget_splash_screen.dart';


class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      CustomWidgetSplashScreen()
    );
  }
}