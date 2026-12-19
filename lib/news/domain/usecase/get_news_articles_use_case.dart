import 'package:injectable/injectable.dart';

import 'package:news_app/news/domain/entity/news_article_entity.dart';
import 'package:news_app/news/domain/repo/news_repo.dart';

@lazySingleton
class GetNewsArticlesUseCase {
  GetNewsArticlesUseCase(this._newsRepo);

  final NewsRepo _newsRepo;

  Future<List<NewsArticleEntity>> call({String query = 'tesla'}) {
    final DateTime weekAgo = DateTime.now().subtract(const Duration(days: 7));
    final String from =
        '${weekAgo.year}-${weekAgo.month.toString().padLeft(2, '0')}-${weekAgo.day.toString().padLeft(2, '0')}';
    return _newsRepo.getNewsArticles(query: query, from: from);
  }
}
