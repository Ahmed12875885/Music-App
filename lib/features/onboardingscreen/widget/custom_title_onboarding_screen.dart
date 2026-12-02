import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
class CustomTitleOnboardingScreen extends StatelessWidget {
  const CustomTitleOnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Text(
                
                textAlign: TextAlign.center,
                StringsManager.konboardingTitle1,
                style: TextStyle(
                  height: HeightManager.h1,
                  color: ColorsManager.kcolorwhite,
                  fontSize: FontSizeManager.kfontSize50,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                textAlign: TextAlign.center,
                StringsManager.konboardingTitle2,
                style: TextStyle(
                  height: HeightManager.h1,
                  color: ColorsManager.kcolor1,
                  fontSize: FontSizeManager.kfontSize50,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: HeightManager.h12,
              ),
              Text(
                textAlign: TextAlign.center,
                StringsManager.konboardingTitle3,
                style: TextStyle(
                  height: HeightManager.h1,
                  color: ColorsManager.kcolorwhite,
                  fontSize: FontSizeManager.kfontSize16,
                  fontWeight: FontWeight.w400,
                ),
              ),
        ],
    );
  }
}