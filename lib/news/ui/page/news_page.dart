import 'package:news_app/core/di/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/news/ui/bloc/news_bloc.dart';
import 'package:news_app/news/ui/page/news_details_page.dart';
import 'package:news_app/news/ui/widgets/news_tile.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<NewsBloc>()..add(LoadNewsEvent()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F5F7),
        appBar: AppBar(
          title: const Text('Новости'),
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
        ),
        body: BlocBuilder<NewsBloc, NewsState>(
          builder: (context, state) {
            if (state is NewsLoading) {
              return const Center(child: CircularProgressIndicator.adaptive());
            }
            if (state is NewsError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16, color: Colors.red),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          context.read<NewsBloc>().add(LoadNewsEvent());
                        },
                        child: const Text('Повторить'),
                      ),
                    ],
                  ),
                ),
              );
            }
            if (state is NewsLoaded) {
              if (state.articles.isEmpty) {
                return const Center(child: Text('Новостей не найдено'));
              }
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<NewsBloc>().add(LoadNewsEvent());
                },
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.articles.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final article = state.articles[index];
                    return NewsTile(
                      article: article,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                NewsDetailsPage(article: article),
                          ),
                        );
                      },
                    );
                  },
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
