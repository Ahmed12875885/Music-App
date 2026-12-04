import 'package:flutter/material.dart';
import 'package:musicapp/controller/home_controller.dart';
import 'package:musicapp/core/resources/colors_manager.dart';

class CustomBottonNavBar extends StatelessWidget {
  const CustomBottonNavBar({super.key, required this.onTap, required this.index});
  final ValueChanged<int> onTap;
  final int index ;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      selectedItemColor: ColorsManager.kcolor4,
      unselectedItemColor: ColorsManager.kcolorwhite,
      currentIndex: index,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: ColorsManager.kcolor3,
      items: [
        for (int i = 0; i < HomeController.homeIcons.length; i++)
          BottomNavigationBarItem(icon: HomeController.homeIcons[i], label: ''),
      ],
    );
  }
}
