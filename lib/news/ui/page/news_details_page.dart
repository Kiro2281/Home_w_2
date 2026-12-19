import 'package:flutter/material.dart';
import 'package:news_app/news/domain/entity/news_article_entity.dart';
import 'package:news_app/news/ui/utilis/format_date.dart';
import 'package:news_app/news/ui/widgets/news_image.dart';

class NewsDetailsPage extends StatelessWidget {
  const NewsDetailsPage({super.key, required this.article});

  final NewsArticleEntity article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          article.sourceName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NewsImage(url: article.urlToImage, height: 240),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.person_outline, size: 18, color: Colors.grey),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          article.author,
                          style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined, size: 16, color: Colors.grey),
                      const SizedBox(width: 6),
                      Text(
                        formatNewsDate(article.publishedAt),
                        style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  if (article.description.isNotEmpty)
                    Text(
                      article.description,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, height: 1.4),
                    ),
                  if (article.content.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      article.content,
                      style: const TextStyle(fontSize: 16, height: 1.5),
                    ),
                  ],
                  if (article.url.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Text(
                      'Источник: ${article.sourceName}',
                      style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 4),
                    SelectableText(
                      article.url,
                      style: const TextStyle(fontSize: 13, color: Colors.blue),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}