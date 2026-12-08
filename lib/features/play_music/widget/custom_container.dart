import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/opacity_manager.dart';
import 'package:musicapp/core/resources/padding_manager.dart';
import 'package:musicapp/core/resources/radius_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/width_manager.dart';

class CustomContiner extends StatelessWidget {
  const CustomContiner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
            decoration: BoxDecoration(
              color: ColorsManager.kcolor5.withValues(alpha: OpacityManager.o0_5),
              borderRadius: BorderRadius.circular(RadiusManager.r10),
            ),
            width: WidthManager.w252,
            height: HeightManager.h46,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: PaddingManager.p24,vertical: PaddingManager.p5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Icon(
                        Icons.favorite_outline,
                        color: ColorsManager.kcolorwhite,
                      ),
                      Text(
                        StringsManager.klikeText,
                        style: TextStyle(
                          fontSize: FontSizeManager.kfontSize8,
                          color: ColorsManager.kcolorwhite,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(
                        Icons.playlist_play_outlined,
                        color: ColorsManager.kcolorwhite,
                      ),
                      Text(
                        StringsManager.kplaylistText,
                        style: TextStyle(
                          fontSize: FontSizeManager.kfontSize8,
                          color: ColorsManager.kcolorwhite,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(
                        Icons.file_download_outlined,
                        color: ColorsManager.kcolorwhite,
                      ),
                      Text(
                        StringsManager.kdownloadText,
                        style: TextStyle(
                          fontSize: FontSizeManager.kfontSize8,
                          color: ColorsManager.kcolorwhite,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(
                        Icons.more_vert_outlined,
                        color: ColorsManager.kcolorwhite,
                      ),
                      Text(
                        StringsManager.kmoreText,
                        style: TextStyle(
                          fontSize: FontSizeManager.kfontSize8,
                          color: ColorsManager.kcolorwhite,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
  }
}