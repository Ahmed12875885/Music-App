import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/routes_manager.dart';

class HomeScreenController {
  static void navigatorToPlayMusicScreen(BuildContext context) {
    Navigator.pushReplacementNamed(context, RouteName.kplayMusicScreen);
  }
}
