import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/horizontal_manager.dart';
import 'package:musicapp/core/resources/image_manager.dart';
import 'package:musicapp/core/resources/radius_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/width_manager.dart';

class CustomRecentlyplayedWidget extends StatelessWidget {
  const CustomRecentlyplayedWidget({super.key, required this.songName, required this.whoSong, required this.count});
  final String songName;
  final String whoSong;
  final int count;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HorizontalManager.h8),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(RadiusManager.r10),
                child: Image(
                  width: WidthManager.w150,
                  height: HeightManager.h150,
                  image: AssetImage(ImageManager.kimage3),
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: HeightManager.h9),
              Text(
                whoSong,
                style: TextStyle(
                  color: ColorsManager.kcolorwhite,
                  fontSize: FontSizeManager.kfontSize15,
                ),
              ),
              SizedBox(height: HeightManager.h4),
              Text(
                songName,
                style: TextStyle(
                  color: ColorsManager.kcolor1,
                  fontSize: FontSizeManager.kfontSize12,
                ),
              ),
            ],
          ),
          separatorBuilder: (context, index) =>
              SizedBox(width: WidthManager.w16),
          itemCount: count,
        ),
      ),
    );
  }
}
