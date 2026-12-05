import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/alignment_manager.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/image_manager.dart';
import 'package:musicapp/core/resources/opacity_manager.dart';
import 'package:musicapp/core/resources/width_manager.dart';
class CustomWidgetSplashScreen extends StatelessWidget {
  const CustomWidgetSplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(gradient: LinearGradient(
          begin: Alignment(AlignmentManagerX.x0_20, AlignmentManagerY.y_0_98),
          end: Alignment(AlignmentManagerX.x_0_20, AlignmentManagerY.y0_98),
          colors: [ColorsManager.kprimary,ColorsManager.kprimary2.withValues(alpha: OpacityManager.o0_85)])),
          child: Center(child: Image(
          width: WidthManager.w150,
          height: HeightManager.h150,
          image: AssetImage(ImageManager.kimage1))),
      );
  }
}