import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/surah.dart';
import 'repositories/surah_repository.dart';

final surahRepositoryProvider = Provider<SurahRepository>((ref) {
  return SurahRepository();
});

final surahsProvider = FutureProvider<List<Surah>>((ref) async {
  final repository = ref.watch(surahRepositoryProvider);
  return repository.getSurahs();
});

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

class UserProgressNotifier extends Notifier<Set<int>> {
  @override
  Set<int> build() {
    try {
      final prefs = ref.watch(sharedPreferencesProvider);
      final progressList = prefs.getStringList('user_progress') ?? [];
      return progressList.map((e) => int.tryParse(e) ?? 0).where((e) => e != 0).toSet();
    } catch (e) {
      return {};
    }
  }

  void toggleSurah(int surahNumber) {
    if (state.contains(surahNumber)) {
      state = {...state}..remove(surahNumber);
    } else {
      state = {...state}..add(surahNumber);
    }
    _saveProgress();
  }

  Future<void> _saveProgress() async {
    try {
      final prefs = ref.read(sharedPreferencesProvider);
      await prefs.setStringList('user_progress', state.map((e) => e.toString()).toList());
    } catch (e) {
      // Handle error or ignore
    }
  }
}

final userProgressProvider = NotifierProvider<UserProgressNotifier, Set<int>>(UserProgressNotifier.new);
