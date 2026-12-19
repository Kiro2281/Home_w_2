import 'package:news_app/news/domain/entity/news_article_entity.dart';

abstract class NewsRepo {
  Future<List<NewsArticleEntity>> getNewsArticles({
    required String query,
    required String from,
  });
}