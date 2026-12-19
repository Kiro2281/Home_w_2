import 'package:news_app/news/domain/entity/news_article_entity.dart';

class NewsArticleModel {
  NewsArticleModel({
    required this.sourceName,
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });

  final String? sourceName;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  factory NewsArticleModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic>? source = json['source'];
    return NewsArticleModel(
      sourceName: source?['name'],
      author: json['author'],
      title: json['title'],
      description: json['description'],
      url: json['url'],
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt'],
      content: json['content'],
    );
  }

  NewsArticleEntity toEntity() {
    return NewsArticleEntity(
      sourceName: _orDefault(sourceName, 'Неизвестный источник'),
      author: _orDefault(author, 'Неизвестный автор'),
      title: title ?? '',
      description: description ?? '',
      url: url ?? '',
      urlToImage: (urlToImage == null || urlToImage!.isEmpty) ? null : urlToImage,
      publishedAt: DateTime.tryParse(publishedAt ?? '') ?? DateTime.now(),
      content: (content ?? '').replaceAll(RegExp(r'\s*\[\+\d+ chars\]$'), ''),
    );
  }

  String _orDefault(String? value, String fallback) {
    if (value == null || value.trim().isEmpty) {
      return fallback;
    }
    return value;
  }
}