import 'package:musicapp/core/resources/image_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';

class RecentlyPlayedModel {
  const RecentlyPlayedModel({
    required this.imagePath,
    required this.songName,
    required this.artistName,
  });

  final String imagePath;
  final String songName;
  final String artistName;

  static const List<RecentlyPlayedModel> sampleSongs = [
    RecentlyPlayedModel(
      imagePath: ImageManager.kimage3,
      songName: StringsManager.kWhoSaysText,
      artistName: StringsManager.kSelenaGomezText,
    ),
    RecentlyPlayedModel(
      imagePath: ImageManager.kimage4,
      songName: StringsManager.kSorrySongText,
      artistName: StringsManager.kJustinBieberArtistText,
    ),
    RecentlyPlayedModel(
      imagePath: ImageManager.kimage5,
      songName: StringsManager.kSingMeSongText,
      artistName: StringsManager.kAlanWalkerArtistText,
    ),
  ];
}
