import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/image_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';

class CustomPlayScreenClipp extends StatelessWidget {
  const CustomPlayScreenClipp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: HeightManager.h100,),
            ClipRRect(
              child: Image(
                image: AssetImage(ImageManager.kimage11)),
            ),
            SizedBox(height: HeightManager.h12,),
            Text(StringsManager.kNewRulesSongText,style: TextStyle(color: ColorsManager.kcolorwhite,fontSize: FontSizeManager.kfontSize18),),
            SizedBox(height: HeightManager.h4,),
            Text(StringsManager.kDuaLipaArtistText,style: TextStyle(color: ColorsManager.kcolor5,fontSize: FontSizeManager.kfontSize12),),
          ],
        );
  }
}