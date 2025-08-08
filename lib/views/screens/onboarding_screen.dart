import 'package:flutter/material.dart';
import 'package:my_quran/utils/app_colors.dart';
import 'package:my_quran/utils/app_images.dart';
import 'package:my_quran/utils/app_textstyles.dart';
import 'package:my_quran/views/screens/home_screen.dart';
import 'package:my_quran/views/widgets/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            title: "Boshlash",
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppImages.quran,
              width: 149,
              height: 195,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 13),
            Text(
              "My Quran",
              style: AppTextstyles.fw700s30.copyWith(color: AppColors.primary),
            ),
            Text(
              "Qur'onni qulay tarzda o'qing",
              style: AppTextstyles.fw400s15.copyWith(color: AppColors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
