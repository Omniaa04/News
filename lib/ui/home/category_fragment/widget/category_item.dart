import 'package:api/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../model/category/categories.dart';
import '../../../../providers/app_config_provider.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/category_title.dart';

class CategoryItem extends StatelessWidget {
  final Categories category;
  final int index;

  const CategoryItem({super.key, required this.category, required this.index});

  @override
  Widget build(BuildContext context) {
    bool isEven = index % 2 == 0;
    bool isDark = context.watch<AppConfigProvider>().isDark;
    Color cardColor = isDark ? Colors.white : Colors.black;
    Color textColor = isDark ? Colors.black : Colors.white;

    return AspectRatio(
      aspectRatio: 1.85,
      child: LayoutBuilder(
        builder: (context, constraints) {
          var width = constraints.maxWidth;
          var height = constraints.maxHeight;

          return Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Stack(
              children: [
                CategoryImage(
                  category: category,
                  width: width,
                  height: height,
                  isEven: isEven,
                ),
                Positioned(
                  top: height * 0.14,
                  left: isEven ? width * 0.5 : width * 0.03,
                  right: isEven ? width * 0.03 : width * 0.5,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      category.localizedTitle(AppLocalizations.of(context)!),
                      textScaler: TextScaler.noScaling,
                      style: TextStyle(
                        fontSize: width * 0.085,
                        fontWeight: FontWeight.w500,
                        color: textColor,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: height * 0.08,
                  right: isEven ? width * 0.04 : null,
                  left: isEven ? null : width * 0.04,
                  child: Container(
                    width: width * 0.46,
                    height: height * 0.28,
                    decoration: BoxDecoration(
                      color: AppColors.greyColor,
                      borderRadius: BorderRadius.circular(84),
                    ),
                    child: Row(
                      textDirection:
                      isEven ? TextDirection.ltr : TextDirection.rtl,
                      children: [
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              AppLocalizations.of(context)!.viewAll,
                              textScaler: TextScaler.noScaling,
                              style: TextStyle(
                                  fontSize: width * 0.06, color: Colors.white),
                            ),
                          ),
                        ),
                        CircleAvatar(
                          radius: height * 0.14,
                          backgroundColor: textColor,
                          child: Icon(
                            isEven
                                ? Icons.arrow_forward_ios_rounded
                                : Icons.arrow_back_ios_rounded,
                            textDirection: TextDirection.ltr,
                            color: cardColor,
                            size: width * 0.055,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class CategoryImage extends StatelessWidget {
  final Categories category;
  final double width;
  final double height;
  final bool isEven;

  const CategoryImage({
    super.key,
    required this.category,
    required this.width,
    required this.height,
    required this.isEven,
  });
  @override
  Widget build(BuildContext context) {
    final (double size, double edge) = switch (category.id) {
      'general' => (0.77, -0.27),
      'business' => (0.52, 0.0),
      'sports' => (0.54, 0.0),
      'technology' => (0.55, -0.08),
      'entertainment' => (0.52, -0.04),
      'health' => (0.52, 0.0),
      'science' => (0.52, 0.0),
      _ => (0.5, 0.0),
    };
    final imageSize = width * size;

    return Positioned(
      top: (height - imageSize) / 2,
      left: isEven ? width * edge : null,
      right: isEven ? null : width * edge,
      width: imageSize,
      height: imageSize,
      child: Image.asset(category.image, fit: BoxFit.contain),
    );
  }
}