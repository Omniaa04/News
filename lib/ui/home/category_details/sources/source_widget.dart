import 'package:api/ui/home/category_details/news/news_widget.dart';
import 'package:api/ui/home/category_details/sources/source_name.dart';
import 'package:api/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../../model/source/source.dart';

class SourceWidget extends StatefulWidget {
  final List<Source> sourcesList;
  final String query;

  const SourceWidget({super.key, required this.sourcesList, this.query = ''});

  @override
  State<SourceWidget> createState() => _SourceWidgetState();
}

class _SourceWidgetState extends State<SourceWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourcesList.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            onTap: (index) => setState(() => selectedIndex = index),
            dividerColor: AppColors.transparentColor,
            indicatorColor: Theme.of(context).splashColor,
            tabs: widget.sourcesList.map((source) {
              return SourceName(
                source: source,
                isSelected:
                selectedIndex == widget.sourcesList.indexOf(source),
              );
            }).toList(),
          ),
          Expanded(
            child: NewsWidget(
              source: widget.sourcesList[selectedIndex],
              query: widget.query,
            ),
          ),
        ],
      ),
    );
  }
}