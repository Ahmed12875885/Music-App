import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/image_manager.dart';
import 'package:musicapp/core/resources/opacity_manager.dart';
import 'package:musicapp/core/resources/padding_manager.dart';
import 'package:musicapp/core/resources/radius_manager.dart';
import 'package:musicapp/core/resources/size_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/width_manager.dart';
class CustomContinerPlayscreen extends StatelessWidget {
  const CustomContinerPlayscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
              decoration: BoxDecoration(
                color: ColorsManager.kcolor5.withValues(alpha: OpacityManager.o0_5),
                borderRadius: BorderRadius.circular(RadiusManager.r10),
              ),
              width: WidthManager.w362,
              height: HeightManager.h95,
              child: 
              Column(
                children: [
                Padding(
                  padding: const EdgeInsets.only(top: PaddingManager.p12,left: PaddingManager.p12 ,right: PaddingManager.p12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(StringsManager.kUpNextText,style: TextStyle(
                            fontSize: FontSizeManager.kfontSize8,  
                            color: ColorsManager.kcolorwhite,
                          ),),
                      Text(StringsManager.kQueueText,style: TextStyle(
                            fontSize: FontSizeManager.kfontSize8,
                            color: ColorsManager.kcolorwhite,
                          ),),
                    ],
                  ),
                ),
                  ListTile(
                    leading: Image(
                      width: WidthManager.w55,
                      height: HeightManager.h55,
                      image: AssetImage(ImageManager.kimage12)),
                      title: Text(StringsManager.ksingmetosleepText,style: TextStyle(color: ColorsManager.kcolorwhite),),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(left: PaddingManager.p43),
                        child: Text(StringsManager.kalanwalkerText,style: TextStyle(color: ColorsManager.kcolorwhite,fontSize: FontSizeManager.kfontSize12),),
                      ),
                      trailing: Icon(Icons.skip_next_outlined,color: ColorsManager.kcolorwhite,size: SizeManager.s30,),
                  )
                ]
              )
            );
  }
}