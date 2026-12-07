import 'package:flutter/material.dart';
import 'package:musicapp/controller/home_screen_controller.dart';
import 'package:musicapp/core/resources/alignment_manager.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/horizontal_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/vertical_manager.dart';
import 'package:musicapp/features/home/models/recently_played_model.dart';
import 'package:musicapp/features/home/models/recommended_music_model.dart';
import 'package:musicapp/features/home/widget/custom_recentlyplayed_widget.dart';
import 'package:musicapp/features/home/widget/custom_recommanded_music.dart';
import 'package:musicapp/features/home/widget/custom_text_widget.dart';
import 'package:musicapp/features/home/widget/custom_textfiled_widget.dart';

class HomeScreen1 extends StatelessWidget {
  const HomeScreen1({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(AlignmentManagerX.x0_20, AlignmentManagerY.y_0_98),
            end: Alignment(AlignmentManagerX.x_0_20, AlignmentManagerY.y0_98),
            colors: [ColorsManager.kprimary, ColorsManager.kprimary2],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: HorizontalManager.h16,
                vertical: VerticalManager.v32,
              ),
              child: CustomTextFieldWidget(),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextWidget(text: StringsManager.kRecentlyPlayedText),
                    SizedBox(height: HeightManager.h24),

                    CustomRecentlyplayedWidget(
                      ontap: () {
                        HomeScreenController.navigatorToPlayMusicScreen(
                          context,
                        );
                      },
                      recentlyPlayedModels: RecentlyPlayedModel.sampleSongs,
                    ),

                    CustomTextWidget(
                      text: StringsManager.kRecommandedmusicText,
                    ),
                    SizedBox(height: HeightManager.h12),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: HeightManager.h9,
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) => CustomRecommandedMusic(
                          recommendedMusicModel:
                              RecommendedMusicModel.sampleSongs[index],
                        ),
                        itemCount: RecommendedMusicModel.sampleSongs.length,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
