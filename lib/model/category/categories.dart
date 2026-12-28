import '../../utils/assets_manager.dart';

class Categories {
  String id;

  String title;

  String image;

  Categories({required this.id, required this.title, required this.image});

  static List<Categories> getCategoriesList(bool isDark) {
    return [
      Categories(
          id: 'general',
          title: 'General',
          image: isDark
              ? AssetsManager.generalLightImage
              : AssetsManager.generalDarkImage),
      Categories(
          id: 'business',
          title: 'Business',
          image: isDark
              ? AssetsManager.businessLightImage
              : AssetsManager.businessDarkImage),
      Categories(
          id: 'sports',
          title: 'Sports',
          image: isDark
              ? AssetsManager.sportsLightImage
              : AssetsManager.sportsDarkImage),
      Categories(
          id: 'technology',
          title: 'Technology',
          image: isDark
              ? AssetsManager.technologyLightImage
              : AssetsManager.technologyDarkImage),
      Categories(
          id: 'entertainment',
          title: 'Entertainment',
          image: isDark
              ? AssetsManager.entertainmentLightImage
              : AssetsManager.entertainmentDarkImage),
      Categories(
          id: 'health',
          title: 'Health',
          image: isDark
              ? AssetsManager.healthLightImage
              : AssetsManager.healthDarkImage),
      Categories(
          id: 'science',
          title: 'Science',
          image: isDark
              ? AssetsManager.scienceLightImage
              : AssetsManager.scienceDarkImage),
    ];
  }
}