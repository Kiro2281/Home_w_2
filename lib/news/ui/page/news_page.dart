import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/di/service_locator.dart';
import 'package:news_app/news/ui/bloc/news_bloc.dart';
import 'package:news_app/news/ui/bloc/news_event.dart';
import 'package:news_app/news/ui/bloc/news_state.dart';
import 'package:news_app/news/ui/widgets/news_tile.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _search(BuildContext context) {
    final query = _controller.text.trim();
    if (query.isEmpty) {
      _focus.requestFocus();
      return;
    }
    _focus.unfocus();
    context.read<NewsBloc>().add(GetNewsEvent(query));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<NewsBloc>(),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Builder(
                  builder: (context) => TextField(
                    controller: _controller,
                    focusNode: _focus,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _search(context),
                    decoration: InputDecoration(
                      hintText: 'Поиск новостей',
                      filled: true,
                      fillColor: Theme.of(context)
                          .colorScheme
                          .surfaceContainerLow,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ValueListenableBuilder<TextEditingValue>(
                            valueListenable: _controller,
                            builder: (_, value, child) => value.text.isEmpty
                                ? const SizedBox.shrink()
                                : child!,
                            child: IconButton(
                              tooltip: 'Очистить',
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                _controller.clear();
                                _focus.requestFocus();
                              },
                            ),
                          ),
                          IconButton(
                            tooltip: 'Найти',
                            icon: const Icon(Icons.search),
                            onPressed: () => _search(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: BlocBuilder<NewsBloc, NewsState>(
                  builder: (context, state) {
                    if (state is NewsLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is NewsFailure) {
                      return Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                      );
                    }
                    if (state is NewsSuccess) {
                      final list = state.news;
                      if (list.isEmpty) {
                        return const Center(child: Text('Новостей не найдено'));
                      }
                      return ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        itemCount: list.length,
                        itemBuilder: (context, pos) =>
                            NewsTile(article: list[pos]),
                      );
                    }
                    return const Center(
                      child: Text('Введите тему и нажмите на лупу'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
