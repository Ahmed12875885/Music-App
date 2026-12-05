import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/horizontal_manager.dart';
import 'package:musicapp/core/resources/opacity_manager.dart';
import 'package:musicapp/core/resources/radius_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/vertical_manager.dart';
class CustomTextFieldWidget extends StatelessWidget {
  const CustomTextFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(vertical: VerticalManager.v15),
                      fillColor: Colors.white.withOpacity(OpacityManager.o0_6),
                      filled: true,
                      hintText: StringsManager.konboardingHintText,
                      hintStyle: TextStyle(color: ColorsManager.kcolorwhite),
                      prefixIcon: Padding(
                        padding:  EdgeInsets.only(left: HorizontalManager.h24),
                        child: Icon(
                          Icons.search,
                          color: ColorsManager.kcolorwhite,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(RadiusManager.r50),
                      ),
                    ),
                  );
  }
}