import 'package:infodesk/core/theme/colors/static_colors.dart';
import 'package:flutter/material.dart';

abstract class ThemeColors {
  Color get background;
  
  Color get primary => StaticColors.primary;
  Color get inactive => StaticColors.inactive;
  Color get error => StaticColors.error;
  Color get white => StaticColors.white;
}

class LightThemeColors extends ThemeColors {
  @override
  Color get background => StaticColors.backgroundColor;
}

class DarkThemeColors extends LightThemeColors {
  @override
  Color get background => StaticColors.black;
}
