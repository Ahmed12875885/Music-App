import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/image_manager.dart';
import 'package:musicapp/core/resources/radius_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/width_manager.dart';

class CustomRecentlyplayedWidget extends StatelessWidget {
  const CustomRecentlyplayedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
              child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder :(context, index) => Column(
              children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(RadiusManager.r10),
                    child: Image(
                      width:WidthManager.w150 ,
                      height: HeightManager.h150,
                      image: AssetImage(ImageManager.kimage3),fit: BoxFit.cover,),
                  ),
                
                Text(StringsManager.kWhoSaysText,style: TextStyle(color: ColorsManager.kcolorwhite,fontSize: 15),),
                Text(StringsManager.kSelenaGomezText,style: TextStyle(color: ColorsManager.kcolorwhite,fontSize: 12),)
              ],
                          ),
              separatorBuilder :(context, index) => SizedBox(width: WidthManager.w16,), itemCount: 3),
            );
  }
}