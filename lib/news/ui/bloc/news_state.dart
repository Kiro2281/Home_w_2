part of 'news_bloc.dart';

sealed class NewsState {}

final class NewsInitial extends NewsState {}

final class NewsLoading extends NewsState {}

final class NewsLoaded extends NewsState {
  NewsLoaded({required this.articles});

  final List<NewsArticleEntity> articles;
}

final class NewsError extends NewsState {
  NewsError({required this.message});

  final String message;
}