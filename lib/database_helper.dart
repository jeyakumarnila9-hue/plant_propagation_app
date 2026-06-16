import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static const String _favoritesKey = 'user_favorites';
  static const String _historyKey = 'app_activity_user_history';

  // --- FAVORITES MANAGEMENT ---
  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }

  static Future<void> toggleFavorite(String plantEnName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList(_favoritesKey) ?? [];

    if (favorites.contains(plantEnName)) {
      favorites.remove(plantEnName);
    } else {
      favorites.add(plantEnName);
    }
    await prefs.setStringList(_favoritesKey, favorites);
  }

  // --- UNIFIED HISTORY OPERATIONS ---
  static Future<void> addToHistory(String logPayload) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> currentHistory = prefs.getStringList(_historyKey) ?? [];

    // Insert newest item directly at the top of the history list
    currentHistory.insert(0, logPayload);

    // Cap tracking log size at 60 items for performance optimization
    if (currentHistory.length > 60) {
      currentHistory = currentHistory.sublist(0, 60);
    }
    await prefs.setStringList(_historyKey, currentHistory);
  }

  static Future<List<String>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_historyKey) ?? [];
  }

  static Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }
}