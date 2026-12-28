import 'dart:async';

import 'package:api/l10n/app_localizations.dart';
import 'package:api/ui/home/category_details/category_details.dart';
import 'package:api/utils/category_title.dart';
import 'package:flutter/material.dart';

import '../../model/category/categories.dart';
import 'category_fragment/category_fragment.dart';
import 'drawer/home_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Categories? selectedCategory;
  bool isSearching = false;
  String query = '';
  Timer? debounce;

  @override
  void dispose() {
    debounce?.cancel();
    super.dispose();
  }
  void onSearchChanged(String text) {
    debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 500), () {
      setState(() => query = text.trim());
    });
  }

  void closeSearch() {
    debounce?.cancel();
    setState(() {
      isSearching = false;
      query = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !isSearching,
        title: isSearching
            ? TextField(
          autofocus: true,
          onChanged: onSearchChanged,
          style: theme.textTheme.labelLarge,
          decoration: InputDecoration(
            hintText: l10n.search,
            hintStyle: theme.textTheme.labelMedium,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              onPressed: closeSearch,
              icon: const Icon(Icons.close),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: theme.indicatorColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: theme.indicatorColor),
            ),
          ),
        )
            : Text(
          selectedCategory?.localizedTitle(l10n) ?? l10n.home,
          style: theme.textTheme.headlineLarge,
        ),
        actions: [
          if (selectedCategory != null && !isSearching)
            IconButton(
              onPressed: () => setState(() => isSearching = true),
              icon: const Icon(Icons.search),
            ),
        ],
      ),
      drawer: Drawer(
        child: HomeDrawer(onDrawerItemClick: onDrawerItemClick),
      ),
      body: selectedCategory == null
          ? CategoryFragment(onCategoryClick: onCategoryClick)
          : CategoryDetails(category: selectedCategory!, query: query),
    );
  }

  void onCategoryClick(Categories newCategory) {
    setState(() => selectedCategory = newCategory);
  }

  void onDrawerItemClick() {
    Navigator.pop(context);
    selectedCategory = null;
    closeSearch();
  }
}