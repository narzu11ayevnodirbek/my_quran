import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_quran/utils/app_colors.dart';
import 'package:my_quran/utils/app_images.dart';
import 'package:my_quran/utils/app_textstyles.dart';
import 'package:my_quran/viewmodels/surah_viewmodel.dart';
import 'package:my_quran/views/widgets/surah_widget.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final surahsAsync = ref.watch(surahListProvider);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              height: 220,
              child: Stack(
                children: [
                  Image.asset(
                    AppImages.surah,
                    width: 220,
                    height: 214,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    right: 26,
                    top: 0,
                    child: Column(
                      children: [
                        Text(
                          "My Quran",
                          style: AppTextstyles.fw700s30.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(height: 14),
                        SizedBox(
                          width: 120,
                          child: Text(
                            "Qur'onni oson tarzda o'qing",
                            maxLines: 3,
                            overflow: TextOverflow.visible,
                            style: AppTextstyles.fw400s15,
                          ),
                        ),
                        Text("19:21", style: AppTextstyles.fw700s36),
                        Text(
                          "Ramadan 23, 1444 AH",
                          style: AppTextstyles.fw700s10,
                        ),
                        SizedBox(height: 14),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Center(
                            child: Text(
                              "Shubuh  4:17 AM",
                              style: AppTextstyles.fw700s10.copyWith(
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.only(right: 27, left: 17),
            child: Text("Suralar", style: AppTextstyles.fw700s16),
          ),
          SizedBox(height: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 27, left: 17),
              child: surahsAsync.when(
                data: (surahs) => ListView.builder(
                  itemCount: surahs.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final surah = surahs[index];
                    return SurahWidget(
                      index: index,
                      englishName: surah.englishName,
                      name: surah.name,
                      revelationType: surah.revelationType,
                      ayahCount: surah.ayahCount,
                    );
                  },
                ),
                error: (error, stackTrace) =>
                    Center(child: Text("Xatolik: $error\n$stackTrace")),
                loading: () => Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
