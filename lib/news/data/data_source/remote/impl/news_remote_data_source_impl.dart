import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import 'package:news_app/news/data/data_source/remote/api/news_remote_data_source.dart';
import 'package:news_app/news/data/model/news_article_model.dart';

class MissingNewsApiKey implements Exception {
  const MissingNewsApiKey();
}

@LazySingleton(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  NewsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  static const String _apiKey = String.fromEnvironment('NEWS_API_KEY');

  @override
  Future<List<NewsArticleModel>> getNewsArticles({
    required String query,
    required String from,
  }) async {
    if (_apiKey.trim().isEmpty) throw const MissingNewsApiKey();
    final Response response = await _dio.get(
      'v2/everything',
      options: Options(headers: {'X-Api-Key': _apiKey}),
      queryParameters: {'q': query, 'from': from, 'sortBy': 'publishedAt'},
    );
    final List<dynamic> articles = response.data['articles'];
    return articles.map((json) => NewsArticleModel.fromJson(json)).toList();
  }
}
