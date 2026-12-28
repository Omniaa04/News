import 'package:api/l10n/app_localizations.dart';
import 'package:api/model/news/news.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class NewsBottomSheet extends StatelessWidget {
  final News news;
  final VoidCallback onViewArticle;

  const NewsBottomSheet(
      {super.key, required this.news, required this.onViewArticle});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: news.urlToImage ?? '',
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
              Text(
                news.content ?? news.description ?? '',
                style: const TextStyle(fontSize: 14, color: Colors.black),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: onViewArticle,
                child: Text(AppLocalizations.of(context)!.viewFullArticle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}