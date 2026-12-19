import 'package:injectable/injectable.dart';

import 'package:news_app/news/data/data_source/remote/api/news_remote_data_source.dart';
import 'package:news_app/news/domain/entity/news_article_entity.dart';
import 'package:news_app/news/domain/repo/news_repo.dart';

@LazySingleton(as: NewsRepo)
class NewsRepoImpl implements NewsRepo {
  NewsRepoImpl(this._remoteDataSource);

  final NewsRemoteDataSource _remoteDataSource;

  @override
  Future<List<NewsArticleEntity>> getNewsArticles({
    required String query,
    required String from,
  }) async {
    final models = await _remoteDataSource.getNewsArticles(
      query: query,
      from: from,
    );
    return models
        .where((model) => model.title != '[Removed]')
        .map((model) => model.toEntity())
        .toList();
  }
}
