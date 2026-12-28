// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get goodMorning => 'Good Morning\nHere is Some News For You';

  @override
  String get viewAll => 'View All';

  @override
  String get search => 'Search';

  @override
  String get newsApp => 'News App';

  @override
  String get goToHome => 'Go To Home';

  @override
  String get theme => 'Theme';

  @override
  String get dark => 'Dark';

  @override
  String get light => 'Light';

  @override
  String get language => 'Language';

  @override
  String get general => 'General';

  @override
  String get business => 'Business';

  @override
  String get sports => 'Sports';

  @override
  String get technology => 'Technology';

  @override
  String get entertainment => 'Entertainment';

  @override
  String get health => 'Health';

  @override
  String get science => 'Science';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get noNews => 'No News List Found';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get viewFullArticle => 'View Full Article';

  @override
  String byAuthor(String author) {
    return 'By: $author';
  }

  @override
  String get unknownAuthor => 'Unknown';
}
