import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:my_quran/models/surah_model.dart';

class RemoteDatasource {
  final baseUrl = "http://api.alquran.cloud/v1/quran/ar.alafasy";

  Future<List<SurahModel>> getSurahs() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);
      final List<dynamic> surahsList = decodedData["data"]["surahs"];
      return surahsList.map((json) => SurahModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load surahs");
    }
  }
}
