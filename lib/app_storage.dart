import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static const String _favoritesKey = 'user_favorites';
  static const String _historyKey = 'user_history_logs';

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
      // Log the removal action to history using structured fallback
      await addToHistory('', actionType: "Removed from Favorites", rawDetails: "$plantEnName (Removed from Favorites)");
    } else {
      favorites.add(plantEnName);
      // Log the addition action to history using structured fallback
      await addToHistory('', actionType: "Added to Favorites", rawDetails: "$plantEnName (Added to Favorites)");
    }
    await prefs.setStringList(_favoritesKey, favorites);
  }

  // --- ADVANCED HISTORY LOG ENGINE ---
  /// Commits a detailed event log. Accepts both traditional inputs or raw payloads from scanning screens.
  static Future<void> addToHistory(String plantNameOrPayload, {String actionType = "Viewed Profile", String? rawDetails}) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyStrings = prefs.getStringList(_historyKey) ?? [];

    Map<String, dynamic> newLog;

    // Check if the parameter string itself is already a structured JSON payload from the scanners
    if (plantNameOrPayload.startsWith('{') && plantNameOrPayload.endsWith('}')) {
      try {
        newLog = jsonDecode(plantNameOrPayload);
        // Ensure standard UI rendering keys exist in incoming payloads
        if (!newLog.containsKey('plantName')) {
          newLog['plantName'] = newLog['details'] ?? 'Unknown Plant';
        }
        if (!newLog.containsKey('action')) {
          newLog['action'] = newLog['actionType'] ?? 'Propagation';
        }
      } catch (e) {
        // Fallback mapping if parsing fails
        newLog = {
          'plantName': 'Scanned Item',
          'action': 'Propagation',
          'details': plantNameOrPayload,
          'timestamp': DateTime.now().toIso8601String(),
        };
      }
    } else {
      // Standard local execution layout block
      newLog = {
        'plantName': plantNameOrPayload.isEmpty && rawDetails != null ? rawDetails : plantNameOrPayload,
        'action': actionType,
        'details': rawDetails ?? "$plantNameOrPayload ($actionType)",
        'timestamp': DateTime.now().toIso8601String(),
      };
    }

    String uniquePlantKey = newLog['plantName'] ?? '';
    String uniqueActionKey = newLog['action'] ?? '';

    // Clean up older identical actions for the same plant to avoid duplicate spamming
    historyStrings.removeWhere((item) {
      try {
        final Map<String, dynamic> existingLog = jsonDecode(item);
        String existingPlant = existingLog['plantName'] ?? existingLog['details'] ?? '';
        String existingAction = existingLog['action'] ?? existingLog['actionType'] ?? '';
        return existingPlant == uniquePlantKey && existingAction == uniqueActionKey;
      } catch (_) {
        return false;
      }
    });

    // Insert the newest event structural record right at the top
    historyStrings.insert(0, jsonEncode(newLog));

    // Cap the logs limit to the last 50 entries so storage remains fast and optimal
    if (historyStrings.length > 50) {
      historyStrings = historyStrings.sublist(0, 50);
    }

    await prefs.setStringList(_historyKey, historyStrings);
  }

  /// Retrieves structured log maps parsed out of JSON strings
  static Future<List<Map<String, dynamic>>> getHistoryLogs() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyStrings = prefs.getStringList(_historyKey) ?? [];

    return historyStrings.map((item) {
      try {
        return jsonDecode(item) as Map<String, dynamic>;
      } catch (e) {
        return <String, dynamic>{
          'plantName': 'Error log payload',
          'action': 'Parsing Failed',
          'timestamp': DateTime.now().toIso8601String()
        };
      }
    }).toList();
  }

  /// Clears out the entire tracking history log records instantly
  static Future<void> clearHistoryLog() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }
}