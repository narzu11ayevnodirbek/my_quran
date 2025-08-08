import 'package:flutter/material.dart';
import 'package:my_quran/utils/app_colors.dart';
import 'package:my_quran/utils/app_textstyles.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  const CustomButton({super.key, required this.onPressed, required this.title});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primary,
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 15),
      ),
      child: Text(
        title,
        style: AppTextstyles.fw700s15.copyWith(color: AppColors.white),
      ),
    );
  }
}
