import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/alignment_manager.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/radius_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/width_manager.dart';
class CustomButtonOnboarding extends StatelessWidget {
  const CustomButtonOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MaterialButton(
                  child: Container(
                    
                    alignment: Alignment.center,
                    width: WidthManager.w150,
                    height: HeightManager.h50,
                    decoration :BoxDecoration(
                      border:Border(
                        top :BorderSide(color: ColorsManager.kcolorwhite, width: WidthManager.w1),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment(AlignmentManagerX.x0, AlignmentManagerY.y_1),
                        end: Alignment(AlignmentManagerX.x0, AlignmentManagerY.y1),
                        colors: [
                          ColorsManager.kcolorblue,
                          ColorsManager.kcolor1,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(RadiusManager.r50),
                    ),
                    child: Text(
                                    StringsManager.konboardingButtonText,
                                    style: TextStyle(
                    height: HeightManager.h1,
                    color: ColorsManager.kcolorwhite,
                    fontSize: FontSizeManager.kfontSize18,
                    fontWeight: FontWeight.w400,
                                    ),
                                  ),
                  ),
                onPressed: () {
                  
                },
                ),
      ],
    );
  }
}