import '../l10n/app_localizations.dart';
import '../model/category/categories.dart';

extension CategoryTitle on Categories {
  String localizedTitle(AppLocalizations l10n) {
    switch (id) {
      case 'general':
        return l10n.general;
      case 'business':
        return l10n.business;
      case 'sports':
        return l10n.sports;
      case 'technology':
        return l10n.technology;
      case 'entertainment':
        return l10n.entertainment;
      case 'health':
        return l10n.health;
      case 'science':
        return l10n.science;
      default:
        return title;
    }
  }
}
