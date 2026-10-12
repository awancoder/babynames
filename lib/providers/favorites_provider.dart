import 'package:flutter/foundation.dart';
import '../database/baby_names_repository.dart';

class FavoritesProvider extends ChangeNotifier {
  final BabyNamesRepository _repository = BabyNamesRepository();
  final Set<String> _favorites = {};

  FavoritesProvider() {
    _loadFavorites();
  }

  Set<String> get favorites => _favorites;

  Future<void> _loadFavorites() async {
    await _repository.initialize();
    final ids = await _repository.getFavoriteIds();
    _favorites
      ..clear()
      ..addAll(ids);
    notifyListeners();
  }

  bool isFavorite(String id) {
    return _favorites.contains(id);
  }

  void toggleFavorite(String id) {
    if (_favorites.contains(id)) {
      removeFavorite(id);
    } else {
      addFavorite(id);
    }
  }

  void addFavorite(String id) {
    if (_favorites.add(id)) {
      notifyListeners();
      _persist(id, true);
    }
  }

  void removeFavorite(String id) {
    if (_favorites.remove(id)) {
      notifyListeners();
      _persist(id, false);
    }
  }

  Future<void> _persist(String id, bool isFavorite) async {
    try {
      await _repository.setFavorite(id, isFavorite);
    } catch (e) {
      // Best-effort: UI already reflects the optimistic in-memory state;
      // a failed write here just means it won't survive the next restart.
    }
  }
}
