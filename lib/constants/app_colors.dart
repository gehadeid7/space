import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color black = Color(0xFF0E0E0E);
  static const Color white = Color(0xFFFFFFFF);
  static const Color red = Color(0xFFEE403D);
}

class AppTextStyles {
  static const TextStyle titleLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.white,
  );

  static const TextStyle pageTitle = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const TextStyle button = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle appBarTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );
}

class AppAssets {
  static const String exploreBackground = 'assets/images/explore_bg.png';
  static const String appBarBackground = 'assets/images/appbar_bg.png';
}
