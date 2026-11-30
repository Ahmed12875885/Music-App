import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/routes_manager.dart';

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RouteName.kSplashScreen,
      routes: RoutesManager.routes,
    );
  }
}