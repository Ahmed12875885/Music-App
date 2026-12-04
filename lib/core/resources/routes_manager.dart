import 'package:flutter/cupertino.dart';
import 'package:musicapp/features/home/screens/main_home_screen.dart';
import 'package:musicapp/features/home/screens/home_screen1.dart';
import 'package:musicapp/features/onboardingscreen/screens/onboarding_screen.dart';
import 'package:musicapp/features/splashscreen/screens/splash_screen.dart';

class RoutesManager {
  static Map<String, WidgetBuilder> routes = {

    RouteName.kSplashScreen:(context) => Splashscreen(),
    RouteName.kOnboardingScreen :(context) => OnboardingScreen(),
    RouteName.kMainHomeScreen :(context) => HomeScreen1(),
    RouteName.kHomeScreen2 :(context) => HomeScreen2(),
  };
}

class RouteName {
  static const String kSplashScreen = "KsplashScreen";
  static const String kOnboardingScreen = "KonboardingScreen";
  static const String kMainHomeScreen = "mainHomeScreen";
  static const String kHomeScreen2 = "KhomeScreen2";
}
