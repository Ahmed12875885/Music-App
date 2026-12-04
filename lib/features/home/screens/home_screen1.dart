import 'package:flutter/material.dart';
import 'package:musicapp/controller/home_controller.dart';

import 'package:musicapp/features/home/widget/custom_botton_nav_bar.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeController.homepages[index],
      bottomNavigationBar: CustomBottonNavBar(
        index: index,
        onTap: (value) {
          index = value;
          setState(() {});
        }
      ),
    );
  }
}
