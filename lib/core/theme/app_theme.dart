import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static _border([borderColor = AppPallete.borderColor]) => OutlineInputBorder(
    borderSide: BorderSide(color: borderColor, width: 3),
    borderRadius: BorderRadius.circular(10),
  );

  static final darkModeTheme = ThemeData.dark(useMaterial3: true).copyWith(
    scaffoldBackgroundColor: AppPallete.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(27),
      enabledBorder: _border(),
      focusedBorder: _border(AppPallete.gradient2),
      errorBorder: _border(AppPallete.errorColor),
      border: _border(),
    ),
    chipTheme: ChipThemeData(
      side: BorderSide.none,
      color: WidgetStatePropertyAll(AppPallete.borderColor),
    ),
  );
}
