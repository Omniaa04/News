import 'package:api/l10n/app_localizations.dart';
import 'package:api/providers/app_config_provider.dart';
import 'package:api/utils/app_constants.dart';
import 'package:api/utils/assets_manager.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatelessWidget {
  final VoidCallback onDrawerItemClick;

  const HomeDrawer({super.key, required this.onDrawerItemClick});

  @override
  Widget build(BuildContext context) {
    var config = context.watch<AppConfigProvider>();
    var l10n = AppLocalizations.of(context)!;

    return Container(
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 180,
            color: Colors.white,
            alignment: Alignment.center,
            child: Text(l10n.newsApp,
                style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                InkWell(
                  onTap: onDrawerItemClick,
                  child: DrawerTitle(
                      icon: AssetsManager.homeIcon, text: l10n.goToHome),
                ),
                const Divider(color: Colors.white, height: 32),
                DrawerTitle(
                    icon: AssetsManager.themeIcon, text: l10n.theme),
                DrawerDropdown<ThemeMode>(
                  value: config.themeMode,
                  items: {ThemeMode.dark: l10n.dark, ThemeMode.light: l10n.light},
                  onChanged: config.changeTheme,
                ),
                const Divider(color: Colors.white, height: 32),
                DrawerTitle(
                    icon: AssetsManager.languageIcon, text: l10n.language),
                DrawerDropdown<String>(
                  value: config.language,
                  items: const {
                    AppConstants.english: AppConstants.englishName,
                    AppConstants.arabic: AppConstants.arabicName,
                  },
                  onChanged: config.changeLanguage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DrawerTitle extends StatelessWidget {
  final String icon;
  final String text;

  const DrawerTitle({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Image.asset(icon, width: 24, color: Colors.white),
        Text(text,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
      ],
    );
  }
}

class DrawerDropdown<T> extends StatelessWidget {
  final T value;
  final Map<T, String> items;
  final void Function(T) onChanged;

  const DrawerDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(16),
      ),
      child: DropdownButton<T>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: Colors.black,
        iconEnabledColor: Colors.white,
        style: const TextStyle(fontSize: 18, color: Colors.white),
        items: items.entries
            .map((e) => DropdownMenuItem<T>(value: e.key, child: Text(e.value)))
            .toList(),
        onChanged: (newValue) {
          if (newValue != null) onChanged(newValue);
        },
      ),
    );
  }
}