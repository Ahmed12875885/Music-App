import 'package:flutter/material.dart';
import 'package:musicapp/core/resources/colors_manager.dart';
class CustomTextFieldWidget extends StatelessWidget {
  const CustomTextFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
                    decoration: InputDecoration(
                      fillColor: Colors.white.withValues(alpha: 0.7),
                      filled: true,
                      hintText: 'Search Song',
                      hintStyle: TextStyle(color: ColorsManager.kcolorwhite),
                      prefixIcon: Icon(
                        Icons.search,
                        color: ColorsManager.kcolorwhite,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  );
  }
}