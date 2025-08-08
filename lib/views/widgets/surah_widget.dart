import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_quran/utils/app_colors.dart';
import 'package:my_quran/utils/app_images.dart';
import 'package:my_quran/utils/app_textstyles.dart';

class SurahWidget extends StatelessWidget {
  final String englishName;
  final String name;
  final String revelationType;
  final int ayahCount;
  final int index;
  const SurahWidget({
    super.key,
    required this.index,
    required this.englishName,
    required this.name,
    required this.revelationType,
    required this.ayahCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 10,
            children: [
              Container(
                width: 7,
                height: 68,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.primary,
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(
                    top: 10,
                    left: 6,
                    bottom: 15,
                    right: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9),
                    color: AppColors.white,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withOpacity(0.14),
                        offset: Offset(0, 4),
                        blurRadius: 7,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SvgPicture.asset(
                            AppImages.container,
                            width: 36,
                            height: 36,
                            fit: BoxFit.cover,
                          ),
                          Text("${index + 1}", style: AppTextstyles.fw500s14),
                        ],
                      ),
                      SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            englishName,
                            style: AppTextstyles.fw500s16.copyWith(
                              color: AppColors.surahName,
                            ),
                          ),
                          Row(
                            spacing: 5,
                            children: [
                              Text(
                                revelationType,
                                style: AppTextstyles.fw500s12.copyWith(
                                  color: AppColors.ayahInfo,
                                ),
                              ),
                              Container(
                                width: 4,
                                height: 4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: AppColors.ayahInfo,
                                ),
                              ),
                              Text(
                                "$ayahCount AYAH",
                                style: AppTextstyles.fw500s12.copyWith(
                                  color: AppColors.ayahInfo,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Spacer(),
                      Text(
                        name,
                        style: AppTextstyles.fw700s16.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
