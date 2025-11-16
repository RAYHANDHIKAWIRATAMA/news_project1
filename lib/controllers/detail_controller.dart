import '../models/article_model.dart';

class DetailController {
  final Article article;

  DetailController(this.article);

  String get displayTitle => article.title;
  String get displayContent => article.content ?? article.description ?? '';
}
