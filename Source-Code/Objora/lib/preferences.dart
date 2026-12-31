import 'package:shared_preferences/shared_preferences.dart';

/// Preferences manager for saving user data locally using shared_preferences.
/// Handles saving and loading the list of favorite heritage object IDs.
class Preferences {
  /// Key for storing favorites in shared preferences
  static const _favoritesKey = 'favorite_object_ids';

  /// Get the shared preferences instance
  static Future<SharedPreferences> _getPrefs() async {
    return await SharedPreferences.getInstance();
  }

  /// Save a list of favorite object IDs to local storage
  static Future<void> saveFavorites(List<String> favoriteIds) async {
    final prefs = await _getPrefs();
    await prefs.setStringList(_favoritesKey, favoriteIds);
  }

  /// Load the list of favorite object IDs from local storage
  static Future<List<String>> loadFavorites() async {
    final prefs = await _getPrefs();
    final savedIds = prefs.getStringList(_favoritesKey);
    return savedIds ?? [];
  }

  /// Check if a specific object ID is in favorites
  static Future<bool> isFavorite(String objectId) async {
    final favorites = await loadFavorites();
    return favorites.contains(objectId);
  }

  /// Add an object ID to favorites
  static Future<void> addFavorite(String objectId) async {
    final favorites = await loadFavorites();
    if (!favorites.contains(objectId)) {
      favorites.add(objectId);
      await saveFavorites(favorites);
    }
  }

  /// Remove an object ID from favorites
  static Future<void> removeFavorite(String objectId) async {
    final favorites = await loadFavorites();
    favorites.remove(objectId);
    await saveFavorites(favorites);
  }

  /// Clear all favorites
  static Future<void> clearFavorites() async {
    final prefs = await _getPrefs();
    await prefs.remove(_favoritesKey);
  }
}