import 'package:infodesk/core/theme/colors/static_colors.dart';
import 'package:infodesk/core/theme/colors/theme_colors.dart';
import 'package:flutter/material.dart';

extension ColorExtension on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    fontFamily: 'SplineSans',
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      background: StaticColors.backgroundColor,
      seedColor: StaticColors.primary,
      brightness: Brightness.dark, //
    ), //
  );

  ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    fontFamily: 'SplineSans',
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      background: StaticColors.backgroundColor,
      seedColor: StaticColors.primary,
      brightness: Brightness.light, //
    ),
  );

  ThemeColors get colors {
    return isDarkMode ? DarkThemeColors() : LightThemeColors();
  }
}
