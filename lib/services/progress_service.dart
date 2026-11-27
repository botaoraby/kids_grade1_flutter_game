import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  static const _starsKey = 'user_stars_total';
  static const _completedWordsPrefix = 'completed_word_';

  static Future<int> getStars() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_starsKey) ?? 0;
  }

  static Future<void> addStars(int amount) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_starsKey) ?? 0;
    await prefs.setInt(_starsKey, current + amount);
  }

  static Future<void> markWordLearned(String wordId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_completedWordsPrefix$wordId', true);
  }

  static Future<bool> isWordLearned(String wordId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('$_completedWordsPrefix$wordId') ?? false;
  }
}
