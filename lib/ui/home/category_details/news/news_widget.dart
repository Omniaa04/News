import 'package:api/api/api_manager.dart';
import 'package:api/l10n/app_localizations.dart';
import 'package:api/model/news/news.dart';
import 'package:api/ui/home/category_details/article/article_web_view.dart';
import 'package:api/ui/home/category_details/news/news_bottom_sheet.dart';
import 'package:api/ui/home/category_details/news/news_item.dart';
import 'package:api/ui/widget/main_error_widget.dart';
import 'package:api/ui/widget/main_loading_widget.dart';
import 'package:flutter/material.dart';

import '../../../../model/source/source.dart';

class NewsWidget extends StatefulWidget {
  final Source source;
  final String query;

  const NewsWidget({super.key, required this.source, this.query = ''});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  static const int pageSize = 10;
  final scrollController = ScrollController();

  List<News> newsList = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  String? errorMessage;
  int requestId = 0;

  @override
  void initState() {
    super.initState();
    scrollController.addListener(onScroll);
    reload();
  }

  @override
  void didUpdateWidget(NewsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source.id != widget.source.id ||
        oldWidget.query != widget.query) {
      reload();
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void onScroll() {
    if (scrollController.position.extentAfter < 200) loadPage();
  }

  void reload() {
    requestId++;
    newsList = [];
    page = 1;
    hasMore = true;
    isLoading = false;
    errorMessage = null;
    loadPage();
  }

  Future<void> loadPage() async {
    if (isLoading || !hasMore) return;
    final currentRequest = requestId;
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await ApiManager.getNewsBySourceId(
        sourcesId: widget.source.id ?? '',
        query: widget.query,
        page: page,
        pageSize: pageSize,
      );
      if (!mounted || currentRequest != requestId) return;

      setState(() {
        isLoading = false;
        if (response.status != 'ok') {
          hasMore = false;
          errorMessage = response.message ?? '';
          return;
        }
        final articles = response.articles ?? [];
        newsList.addAll(articles);
        hasMore = articles.length == pageSize;
        page++;
      });
    } catch (e) {
      if (!mounted || currentRequest != requestId) return;
      setState(() {
        isLoading = false;
        errorMessage = '';
      });
    }
  }

  void showNews(News news) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => NewsBottomSheet(
        news: news,
        onViewArticle: () {
          Navigator.pop(sheetContext);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ArticleWebView(url: news.url ?? ''),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (newsList.isEmpty) {
      if (isLoading) return const MainLoadingWidget();
      if (errorMessage != null) {
        return MainErrorWidget(
          errorMessage: errorMessage!.isEmpty
              ? l10n.somethingWentWrong
              : errorMessage!,
          onTryAgain: reload,
        );
      }
      return Center(
        child: Text(l10n.noNews,
            style: Theme.of(context).textTheme.labelLarge),
      );
    }

    return ListView.builder(
      controller: scrollController,
      itemCount: newsList.length + (isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == newsList.length) return const MainLoadingWidget();
        return InkWell(
          onTap: () => showNews(newsList[index]),
          child: NewsItem(news: newsList[index]),
        );
      },
    );
  }
}