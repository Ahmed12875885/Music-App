import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/alignment_manager.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/horizontal_manager.dart';
import 'package:musicapp/core/resources/vertical_manager.dart';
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
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HorizontalManager.h16, vertical: VerticalManager.v32),
              child: 
              CustomTextFieldWidget(),
            ),
          ],
        ),
      ),
    );
  }
}
