import 'package:flutter/material.dart';
import 'package:musicapp/controller/home_controller.dart';
import 'package:musicapp/core/resources/colors_manager.dart';

class CustomBottonNavBarMainHome extends StatelessWidget {
  const CustomBottonNavBarMainHome({super.key, required this.onTap, required this.index});
  final ValueChanged<int> onTap;
  final int index ;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedItemColor: ColorsManager.kcolor4,
      unselectedItemColor: ColorsManager.kcolorwhite,
      currentIndex: index,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: ColorsManager.kcolor3,
      items: [
        for (int i = 0; i < MainnHomeController.homeIcons.length; i++)
          BottomNavigationBarItem(icon: MainnHomeController.homeIcons[i], label: ''),
      ],
    );
  }
}
