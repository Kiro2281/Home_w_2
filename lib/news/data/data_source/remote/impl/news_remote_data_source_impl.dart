import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/news/data/data_source/remote/api/news_remote_data_source.dart';
import 'package:news_app/news/data/model/news_article_model.dart';
import 'package:news_app/news/domain/repo/news_repo.dart';

abstract final class _ApiPath {
  static const String news = 'v2/everything';
}

@LazySingleton(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  const NewsRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<NewsArticleModel>> getNewsArticles(String query) async {
    final key = dio.options.headers['X-Api-Key'] as String?;
    if (key == null || key.trim().isEmpty) {
      throw const NewsRequestException(
        'Для поиска укажите ключ NewsAPI в параметрах запуска '
        'и перезапустите приложение.\n--dart-define=NEWS_API_KEY=ВАШ_КЛЮЧ',
      );
    }
    try {
      final response = await dio.get<Map<String, dynamic>>(
        _ApiPath.news,
        queryParameters: {'q': query, 'sortBy': 'publishedAt'},
      );
      return NewsArticleModel.fromJsonList(response.data?['articles']);
    } on DioException catch (error) {
      throw NewsRequestException(switch (error.response?.statusCode) {
        401 => 'Проверьте ключ NewsAPI.',
        429 => 'Лимит запросов исчерпан. Попробуйте позже.',
        400 => 'Проверьте текст запроса и попробуйте ещё раз.',
        _ => 'Не удалось получить новости. Проверьте соединение.',
      });
    }
  }
}
