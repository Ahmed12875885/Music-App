import 'package:flutter/material.dart';
import 'package:musicapp/features/home/screens/home_screen1.dart';
class MainnHomeController {
  static  List<Icon> homeIcons = [
    Icon(Icons.align_horizontal_left_outlined),
    Icon(Icons.home_outlined),
    Icon(Icons.favorite_border_outlined),
    Icon(Icons.list),
    Icon(Icons.settings),
  ];

  static  List<Widget> homepages = [
    Scaffold(
      body: Center(
        child: Text('Left menu'),
      ),
    ),
    HomeScreen1(),
    Scaffold(
      body: Center(
        child: Text('Favorite'),
      ),
    ),
    Scaffold(
      body: Center(
        child: Text('List'),
      ),
    ),
    Scaffold(
      body: Center(
        child: Text('Settings'),
      ),
    ),
  ];
}