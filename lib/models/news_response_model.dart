import 'article_model.dart';

class NewsResponse {
  final List<Article> articles;
  final String? error;

  NewsResponse({required this.articles, this.error});

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return NewsResponse(
      articles: (json['articles'] as List<dynamic>)
          .map((e) => Article.fromJson(e))
          .toList(),
      error: null,
    );
  }

  factory NewsResponse.withError(String message) {
    return NewsResponse(articles: [], error: message);
  }
}
