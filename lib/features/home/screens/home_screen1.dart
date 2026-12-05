import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/alignment_manager.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/font_size_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/horizontal_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/core/resources/vertical_manager.dart';
import 'package:musicapp/features/home/widget/custom_recentlyplayed_widget.dart';
import 'package:musicapp/features/home/widget/custom_textfiled_widget.dart';


class HomeScreen1 extends StatelessWidget {
  const HomeScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration:BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(
                AlignmentManagerX.x0_20,
                AlignmentManagerY.y_0_98,
              ),
              end: Alignment(AlignmentManagerX.x_0_20, AlignmentManagerY.y0_98),
            colors: [
              ColorsManager.kprimary,
              ColorsManager.kprimary2,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: HorizontalManager.h16, vertical: VerticalManager.v32),
              child: 
              CustomTextFieldWidget(),
            ),
            Padding(
              padding: EdgeInsets.only(left: HorizontalManager.h24),
              child: Text(
                StringsManager.kRecentlyPlayedText,
                style: TextStyle(
                  color: ColorsManager.kcolorwhite,
                  fontSize: FontSizeManager.kfontSize18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(height:HeightManager.h24),
            CustomRecentlyplayedWidget(count: 3,songName: StringsManager.kSelenaGomezText,whoSong: StringsManager.kWhoSaysText,),
          ],
        ),
      ),
    );
  }
}
