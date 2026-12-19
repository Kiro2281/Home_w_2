import 'package:injectable/injectable.dart';
import 'package:news_app/news/data/data_source/remote/impl/news_remote_data_source_impl.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:news_app/news/domain/entity/news_article_entity.dart';
import 'package:news_app/news/domain/usecase/get_news_articles_use_case.dart';

part 'news_event.dart';
part 'news_state.dart';

@injectable
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc(this._getNewsArticlesUseCase) : super(NewsInitial()) {
    on<LoadNewsEvent>((event, emit) async {
      emit(NewsLoading());
      try {
        final List<NewsArticleEntity> articles =
            await _getNewsArticlesUseCase();
        emit(NewsLoaded(articles: articles));
      } catch (e, s) {
        addError(e, s);
        emit(NewsError(message: _errorMessage(e)));
      }
    });
  }

  final GetNewsArticlesUseCase _getNewsArticlesUseCase;

  String _errorMessage(Object error) {
    if (error is MissingNewsApiKey) {
      return 'Укажите ключ NewsAPI в параметре --dart-define=NEWS_API_KEY при запуске.';
    }
    if (error is DioException) {
      final int? code = error.response?.statusCode;
      if (code == 401) {
        return 'Неверный или не указан API-ключ (apiKey)';
      }
      if (code == 426 || code == 400) {
        return 'Запрос отклонён сервером (проверьте дату from и тариф)';
      }
      if (code == 429) {
        return 'Слишком много запросов, попробуйте позже';
      }
      return 'Ошибка сети, проверьте подключение';
    }
    return 'Не удалось загрузить новости';
  }
}
