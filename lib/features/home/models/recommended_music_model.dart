import 'package:musicapp/core/resources/image_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';

class RecommendedMusicModel {
  const RecommendedMusicModel({
    required this.imagePath,
    required this.songName,
    required this.artistName,
    required this.isFavorite,
  });

  final String imagePath;
  final String songName;
  final String artistName;
  final bool isFavorite;

  static const List<RecommendedMusicModel> sampleSongs = [
    RecommendedMusicModel(
      imagePath: ImageManager.kimage6,
      songName: StringsManager.kMagentaRiddimSongText,
      artistName: StringsManager.kDjSnakeArtistText,
      isFavorite: false,
    ),
    RecommendedMusicModel(
      imagePath: ImageManager.kimage7,
      songName: StringsManager.kFriendsSongText,
      artistName: StringsManager.kAnneMarieArtistText,
      isFavorite: true,
    ),
    RecommendedMusicModel(
      imagePath: ImageManager.kimage8,
      songName: StringsManager.kAloneSongText,
      artistName: StringsManager.kMarshmelloArtistText,
      isFavorite: false,
    ),
    RecommendedMusicModel(
      imagePath: ImageManager.kimage9,
      songName: StringsManager.kNewRulesSongText,
      artistName: StringsManager.kDuaLipaArtistText,
      isFavorite: true,
    ),
    RecommendedMusicModel(
      imagePath: ImageManager.kimage10,
      songName: StringsManager.kYouBelongWithMeSongText,
      artistName: StringsManager.kTaylorSwiftArtistText,
      isFavorite: false,
    ),
  ];
}
