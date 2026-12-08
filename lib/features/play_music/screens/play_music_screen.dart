import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/alignment_manager.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/features/play_music/widget/custom_appbar_playscreen.dart';
import 'package:musicapp/features/play_music/widget/custom_play_screen_clipp.dart';
import 'package:musicapp/features/play_music/widget/custom_playaction_playscreen.dart';

class PlayMusicScreen extends StatelessWidget {
  const PlayMusicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppbarPlayscreen(),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(AlignmentManagerX.x0_20, AlignmentManagerY.y_0_98),
            end: Alignment(AlignmentManagerX.x_0_20, AlignmentManagerY.y0_98),
            colors: [ColorsManager.kprimary, ColorsManager.kprimary2],
          ),
        ),
        child: 
        SingleChildScrollView(
          child: Column(
            children: [
              CustomPlayScreenClipp(),
              CustomPlayactionPlayscreen(onChanged: (double value) {  }, value: 0.5,),
              
            ],
          ),
        ),
        
      ),

    );
  }
}
