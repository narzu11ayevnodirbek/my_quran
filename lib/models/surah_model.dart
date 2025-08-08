// import 'package:my_quran/models/ayah_model.dart';

class SurahModel {
  final int number;
  final String name;
  final String englishName;
  final String revelationType;
  // final List<AyahModel> ayah;
  final int ayahCount;

  SurahModel({
    required this.number,
    required this.name,
    required this.englishName,
    required this.revelationType,
    // required this.ayah,
    required this.ayahCount,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    return SurahModel(
      number: json["number"],
      name: json["name"],
      englishName: json["englishName"],
      revelationType: json["revelationType"],
      // ayah: json["ayah"],
      ayahCount: (json["ayahs"] as List).length,
    );
  }
}
