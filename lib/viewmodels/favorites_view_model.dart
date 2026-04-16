import 'package:flutter/material.dart';

import '../models/article.dart';

class FavoritesViewModel extends ChangeNotifier {
  final Set<int> _favoriteIds = <int>{};

  List<int> get favoriteIds => _favoriteIds.toList(growable: false);

  bool isFavorite(Article article) => _favoriteIds.contains(article.id);

  void toggleFavorite(Article article) {
    if (isFavorite(article)) {
      _favoriteIds.remove(article.id);
    } else {
      _favoriteIds.add(article.id);
    }
    notifyListeners();
  }

  List<Article> favoriteArticlesFrom(List<Article> articles) {
    return articles.where((article) => _favoriteIds.contains(article.id)).toList();
  }
}
