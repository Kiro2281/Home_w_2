import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/news/domain/repo/news_repo.dart';
import 'package:news_app/news/domain/usecase/get_news_articles_use_case.dart';
import 'package:news_app/news/ui/bloc/news_event.dart';
import 'package:news_app/news/ui/bloc/news_state.dart';

@injectable
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc({required this.getNewsArticlesUseCase}) : super(NewsInitial()) {
    on<GetNewsEvent>(_getNewsEvent);
  }

  final GetNewsArticlesUseCase getNewsArticlesUseCase;

  int _lastRequest = 0;

  FutureOr<void> _getNewsEvent(
    GetNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    final query = event.query.trim();
    if (query.isEmpty) return;
    final request = ++_lastRequest;
    emit(const NewsLoading());

    try {
      final list = await getNewsArticlesUseCase.call(query);
      if (request != _lastRequest) return;
      emit(NewsSuccess(list));
    } catch (error) {
      if (request != _lastRequest) return;
      emit(
        NewsFailure(
          error is NewsRequestException
              ? error.message
              : 'Не удалось загрузить новости. Попробуйте ещё раз.',
        ),
      );
    }
  }
}
