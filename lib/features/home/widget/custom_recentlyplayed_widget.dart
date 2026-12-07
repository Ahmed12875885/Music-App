import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/horizontal_manager.dart';
import 'package:musicapp/core/resources/radius_manager.dart';

import 'package:musicapp/core/resources/width_manager.dart';
import 'package:musicapp/features/home/models/recently_played_model.dart';

class CustomRecentlyplayedWidget extends StatelessWidget {
  const CustomRecentlyplayedWidget({
    super.key,
    required this.recentlyPlayedModels, required this.ontap,
  });

  final List<RecentlyPlayedModel> recentlyPlayedModels;
  final GestureTapCallback ontap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: HeightManager.h220,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HorizontalManager.h8),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final song = recentlyPlayedModels[index];
            return GestureDetector(
              onTap:ontap 
              ,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(
                      RadiusManager.r10,
                    ),
                    child: Image(
                      width: WidthManager.w150,
                      height: HeightManager.h150,
                      image: AssetImage(song.imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: HeightManager.h9),
                  Text(
                    song.artistName,
                    style: TextStyle(
                      color: ColorsManager.kcolorwhite,
                      fontSize: FontSizeManager.kfontSize15,
                    ),
                  ),
                  SizedBox(height: HeightManager.h4),
                  Text(
                    song.songName,
                    style: TextStyle(
                      color: ColorsManager.kcolor5,
                      fontSize: FontSizeManager.kfontSize12,
                    ),
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) =>
              SizedBox(width: WidthManager.w16),
          itemCount: recentlyPlayedModels.length,
        ),
      ),
    );
  }
}
