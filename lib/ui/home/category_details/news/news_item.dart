import 'package:api/l10n/app_localizations.dart';
import 'package:api/model/news/news.dart';
import 'package:api/ui/widget/main_loading_widget.dart';
import 'package:api/utils/app_constants.dart';
import 'package:api/utils/app_styles.dart';
import 'package:api/utils/size_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

class NewsItem extends StatelessWidget {
  final News news;

  const NewsItem({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    var theme = Theme.of(context);
    var l10n = AppLocalizations.of(context)!;
    var date = DateTime.tryParse(news.publishedAt ?? '');

    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: width * 0.02, vertical: height * 0.01),
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.02, vertical: height * 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.indicatorColor, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: height * 0.01,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: news.urlToImage ?? '',
              placeholder: (context, url) => const MainLoadingWidget(),
              errorWidget: (context, url, error) =>
              const Center(child: Icon(Icons.error)),
            ),
          ),
          Text(news.title ?? '', style: theme.textTheme.labelLarge),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.byAuthor(news.author ?? l10n.unknownAuthor),
                  style: AppStyles.medium12Gray,
                ),
              ),
              if (date != null)
                Text(
                  DateFormat(AppConstants.dateFormat).format(date),
                  style: AppStyles.medium12Gray,
                ),
            ],
          ),
        ],
      ),
    );
  }
}