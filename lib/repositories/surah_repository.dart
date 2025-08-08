import 'package:my_quran/datasources/remote_datasource.dart';
import 'package:my_quran/models/surah_model.dart';

class SurahRepository {
  final RemoteDatasource datasource;

  SurahRepository({required this.datasource});

  Future<List<SurahModel>> getSurahsList() {
    return datasource.getSurahs();
  }
}
