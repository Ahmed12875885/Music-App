import 'package:flutter/material.dart';
import 'package:musicapp/controller/home_controller.dart';

import 'package:musicapp/features/home/widget/custom_botton_nav_bar_main_home.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int index = 1 ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MainnHomeController.homepages[index],
      bottomNavigationBar: CustomBottonNavBarMainHome(
        index: index,
        onTap: (value) {
          index = value;
          setState(() {});
        }
      ),
    );
  }
}
