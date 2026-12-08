import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/size_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/width_manager.dart' show WidthManager;

class CustomAppbarPlayscreen extends StatelessWidget {
  const CustomAppbarPlayscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return 
        AppBar(
          automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        actions: [
          Icon(Icons.share,color: ColorsManager.kcolorwhite,size: SizeManager.s20),
          SizedBox(width: WidthManager.w16,),
          Icon(Icons.more_vert_rounded,color: ColorsManager.kcolorwhite,size: SizeManager.s20),
          SizedBox(width: WidthManager.w12,),
        ],
        title:Text(StringsManager.kNowplayingText,style: TextStyle(color: ColorsManager.kcolorwhite,fontSize: FontSizeManager.kfontSize18),) ,
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios,color: Colors.white,size: SizeManager.s20,),
        
      );
  }
  
}