import 'package:flutter/foundation.dart';

/// Provider to manage favorite Pokemon
class FavoritesProvider with ChangeNotifier {
  final Set<int> _favoriteIds = {};

  Set<int> get favoriteIds => _favoriteIds;

  /// Check if Pokemon is in favorites
  bool isFavorite(int id) => _favoriteIds.contains(id);

  /// Toggle favorite status for a Pokemon
  void toggleFavorite(int id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }

  /// Get count of favorites
  int get favoriteCount => _favoriteIds.length;
}
