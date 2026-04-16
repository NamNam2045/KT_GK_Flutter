import 'package:flutter/material.dart';

import '../models/article.dart';
import '../services/news_service.dart';

class ArticleViewModel extends ChangeNotifier {
  final NewsService _newsService = NewsService();

  final List<Article> _articles = [];
  bool _isLoading = false;
  String _searchQuery = '';
  String? _errorMessage;

  List<Article> get articles => List.unmodifiable(_articles);
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  String? get errorMessage => _errorMessage;

  List<Article> get filteredArticles {
    if (_searchQuery.trim().isEmpty) return articles;

    return articles.where((article) {
      return article.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  Future<void> fetchArticles({bool showLoading = true}) async {
    _isLoading = showLoading;
    _errorMessage = null;
    notifyListeners();

    try {
      final data = await _newsService.fetchArticles();
      _articles
        ..clear()
        ..addAll(data);
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshArticles() async {
    await fetchArticles(showLoading: false);
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
