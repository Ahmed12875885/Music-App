import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/alignment_manager.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
import 'package:musicapp/core/resources/height_manager.dart';
import 'package:musicapp/core/resources/opacity_manager.dart';
import 'package:musicapp/core/resources/routes_manager.dart';
import 'package:musicapp/core/resources/strings_manager.dart';
import 'package:musicapp/features/onboardingscreen/widget/custom_button_onboarding.dart';
import 'package:musicapp/features/onboardingscreen/widget/custom_image.dart';
import 'package:musicapp/features/onboardingscreen/widget/custom_title_onboarding_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(
                AlignmentManagerX.x0_20,
                AlignmentManagerY.y_0_98,
              ),
              end: Alignment(AlignmentManagerX.x_0_20, AlignmentManagerY.y0_98),
              colors: [
                ColorsManager.kprimary,
                ColorsManager.kprimary2.withValues(alpha: OpacityManager.o0_85),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: HeightManager.h40),
              CustomTitleOnboardingScreen(),
              SizedBox(height: HeightManager.h50),
              CustomButtonOnboarding(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, RouteName.kMainHomeScreen);
                },
                buttonText: StringsManager.konboardingButtonText,
              ),
              CustomImage(),
            ],
          ),
        ),
      ),
    );
  }
}
