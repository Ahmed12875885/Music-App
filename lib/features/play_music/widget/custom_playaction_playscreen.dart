import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/alignment_manager.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/opacity_manager.dart';
import 'package:musicapp/core/resources/padding_manager.dart';

import 'package:musicapp/core/resources/radius_manager.dart';
import 'package:musicapp/core/resources/size_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/width_manager.dart';

class CustomPlayactionPlayscreen extends StatelessWidget {
  const CustomPlayactionPlayscreen({
    super.key,
    required this.onChanged,
    required this.value,
  });
  final ValueChanged<double> onChanged;
  final double value;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(PaddingManager.p16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.shuffle, color: ColorsManager.kcolorwhite),
                Container(
                  width: WidthManager.w36,
                  height: HeightManager.h36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment(
                        AlignmentManagerX.x0,
                        AlignmentManagerY.y_1,
                      ),
                      end: Alignment(
                        AlignmentManagerX.x0,
                        AlignmentManagerY.y1,
                      ),
                      colors: [ColorsManager.kcolor4, ColorsManager.kcolor5],
                    ),
                    borderRadius: BorderRadius.circular(RadiusManager.r20),
                  ),
                  child: Icon(
                    Icons.skip_previous_outlined,
                    color: ColorsManager.kcolorwhite,
                    size: SizeManager.s30,
                  ),
                ),
                Container(
                  width: WidthManager.w60,
                  height: HeightManager.h60,
                  decoration: BoxDecoration(
                    color: ColorsManager.kcolor5,
                    borderRadius: BorderRadius.circular(RadiusManager.r50),
                  ),
                  child: Icon(
                    Icons.pause,
                    color: ColorsManager.kcolorwhite,
                    size: SizeManager.s30,
                  ),
                ),
                Container(
                  width: WidthManager.w36,
                  height: HeightManager.h36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment(
                        AlignmentManagerX.x0,
                        AlignmentManagerY.y_1,
                      ),
                      end: Alignment(
                        AlignmentManagerX.x0,
                        AlignmentManagerY.y1,
                      ),
                      colors: [ColorsManager.kcolor4, ColorsManager.kcolor5],
                    ),
                    borderRadius: BorderRadius.circular(RadiusManager.r20),
                  ),
                  child: Icon(
                    Icons.skip_next_outlined,
                    color: ColorsManager.kcolorwhite,
                    size: SizeManager.s30,
                  ),
                ),
                Icon(Icons.repeat, color: ColorsManager.kcolorwhite),
              ],
            ),
          ),
          Slider(
            activeColor: ColorsManager.kcolor5,
            inactiveColor: ColorsManager.kcolorblue,
            value: value,
            onChanged: (value) {},
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: PaddingManager.p24,
              right: PaddingManager.p24,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "2:05",
                  style: TextStyle(color: ColorsManager.kcolorwhite),
                ),
                Text(
                  "3:45",
                  style: TextStyle(color: ColorsManager.kcolorwhite),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: ColorsManager.kcolor5.withOpacity(OpacityManager.o0_5),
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
          ),
        ],
      ),
    );
  }
}
