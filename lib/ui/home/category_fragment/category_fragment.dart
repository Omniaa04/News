import 'package:api/l10n/app_localizations.dart';
import 'package:api/providers/app_config_provider.dart';
import 'package:api/ui/home/category_fragment/widget/category_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/category/categories.dart';
import '../../../utils/size_utils.dart';

typedef onCategory = void Function(Categories);

class CategoryFragment extends StatelessWidget {
  final onCategory onCategoryClick;

  const CategoryFragment({super.key, required this.onCategoryClick});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    var isDark = context.watch<AppConfigProvider>().isDark;
    var categoriesList = Categories.getCategoriesList(isDark);

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      itemCount: categoriesList.length + 1,
      separatorBuilder: (context, index) => SizedBox(height: height * 0.02),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Text(
            AppLocalizations.of(context)!.goodMorning,
            style: Theme.of(context).textTheme.headlineMedium,
          );
        }
        final i = index - 1;
        return InkWell(
          onTap: () => onCategoryClick(categoriesList[i]),
          child: CategoryItem(category: categoriesList[i], index: i),
        );
      },
    );
  }
}