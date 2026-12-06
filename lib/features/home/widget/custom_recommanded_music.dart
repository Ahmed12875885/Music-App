import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/radius_manager.dart';
import 'package:musicapp/features/home/models/recommended_music_model.dart';

class CustomRecommandedMusic extends StatelessWidget {
  const CustomRecommandedMusic({
    super.key,
    required this.recommendedMusicModel,
  });

  final RecommendedMusicModel recommendedMusicModel;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        recommendedMusicModel.songName,
        style: TextStyle(color: ColorsManager.kcolorwhite),
      ),
      subtitle: Text(
        recommendedMusicModel.artistName,
        style: TextStyle(color: ColorsManager.kcolor5, fontSize: 12),
      ),
      leading: CircleAvatar(
        maxRadius: RadiusManager.r24,
        backgroundImage: AssetImage(recommendedMusicModel.imagePath),
      ),
      trailing: Icon(
        recommendedMusicModel.isFavorite
            ? Icons.favorite
            : Icons.favorite_outline,
        color: ColorsManager.kcolorwhite,
      ),
    );
  }
}