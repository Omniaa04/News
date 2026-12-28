import 'package:api/api/api_manager.dart';
import 'package:api/l10n/app_localizations.dart';
import 'package:api/model/category/categories.dart';
import 'package:api/ui/home/category_details/sources/source_widget.dart';
import 'package:api/ui/widget/main_error_widget.dart';
import 'package:api/ui/widget/main_loading_widget.dart';
import 'package:flutter/material.dart';

class CategoryDetails extends StatefulWidget {
  final Categories category;
  final String query;

  const CategoryDetails({super.key, required this.category, this.query = ''});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  late var sourcesFuture =
  ApiManager.getSources(categoryId: widget.category.id);

  void tryAgain() {
    setState(() {
      sourcesFuture = ApiManager.getSources(categoryId: widget.category.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: sourcesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MainLoadingWidget();
        } else if (snapshot.hasError || snapshot.data?.status != 'ok') {
          return MainErrorWidget(
            errorMessage: snapshot.data?.message ??
                AppLocalizations.of(context)!.somethingWentWrong,
            onTryAgain: tryAgain,
          );
        }
        return SourceWidget(
          sourcesList: snapshot.data?.sources ?? [],
          query: widget.query,
        );
      },
    );
  }
}