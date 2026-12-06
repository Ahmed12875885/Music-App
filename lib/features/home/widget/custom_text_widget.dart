import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/horizontal_manager.dart';

class CustomTextWidget extends StatelessWidget {
  const CustomTextWidget({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: HorizontalManager.h24),
      child: Text(
        text,
        style: TextStyle(
          color: ColorsManager.kcolorwhite,
          fontSize: FontSizeManager.kfontSize18,
          fontWeight: FontWeight.w400,
        ),
      ),
      
    );
  }
}
