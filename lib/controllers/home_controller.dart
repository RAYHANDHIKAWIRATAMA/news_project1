import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../services/news_api_service.dart';

class HomeController extends ChangeNotifier {
  List<Article> articles = [];
  bool loading = false;
  String? errorMessage;
  String? selectedCategory;

  Future<void> loadTopHeadlines({String country = 'us'}) async {
    _setLoading(true);

    final resp = await NewsApiService.fetchTopHeadlines(country: country);

    if (resp.error != null) {
      errorMessage = resp.error;
      articles = [];
    } else {
      articles = resp.articles;
      errorMessage = null;
    }

    _setLoading(false);
  }

  Future<void> search(String query) async {
    _setLoading(true);

    final resp = await NewsApiService.searchNews(query);

    if (resp.error != null) {
      errorMessage = resp.error;
      articles = [];
    } else {
      articles = resp.articles;
      errorMessage = null;
    }

    _setLoading(false);
  }

  Future<void> filterByCategory(String category) async {
    selectedCategory = category;
    notifyListeners();

    _setLoading(true);

    final resp = await NewsApiService.getNewsByCategory(category);

    if (resp.error != null) {
      errorMessage = resp.error;
      articles = [];
    } else {
      errorMessage = null;
      articles = resp.articles;
    }

    _setLoading(false);
  }

  void _setLoading(bool value) {
    loading = value;
    notifyListeners();
  }
}
