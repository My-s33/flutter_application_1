
import 'package:flutter/material.dart';
import 'catalog_item.dart';

class FavoritesModel extends ChangeNotifier {
  final List<CatalogItem> _favorites = [];

  List<CatalogItem> get favorites =>
      List.unmodifiable(_favorites);

  int get count => _favorites.length;

  bool isFavorite(CatalogItem item) {
    return _favorites.contains(item);
  }

  void toggleFavorite(CatalogItem item) {
    if (isFavorite(item)) {
      _favorites.remove(item);
    } else {
      _favorites.add(item);
    }

    notifyListeners();
  }

  void removeFavorite(CatalogItem item) {
    _favorites.remove(item);
    notifyListeners();
  }
}
