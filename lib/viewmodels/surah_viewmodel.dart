import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_quran/datasources/remote_datasource.dart';
import 'package:my_quran/models/surah_model.dart';
import 'package:my_quran/repositories/surah_repository.dart';

final surahRepositoryProvider = Provider<SurahRepository>((ref) {
  return SurahRepository(datasource: RemoteDatasource());
});

final surahListProvider = FutureProvider<List<SurahModel>>((ref) async {
  final repository = ref.watch(surahRepositoryProvider);
  return repository.getSurahsList();
});
