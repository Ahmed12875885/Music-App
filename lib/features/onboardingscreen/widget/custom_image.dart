import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/alignment_manager.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/image_manager.dart';
import 'package:musicapp/core/resources/opacity_manager.dart';
class CustomImage extends StatelessWidget {
  const CustomImage({super.key});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            child: Image(
              image: AssetImage(ImageManager.kimage2),
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: HeightManager.h70,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(AlignmentManagerX.x0, AlignmentManagerY.y1),
                  end: Alignment(AlignmentManagerX.x0,AlignmentManagerY.y_1),
                  colors: [
                    ColorsManager.kprimary,
                    ColorsManager.kcolor2.withValues(alpha: OpacityManager.o0),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
