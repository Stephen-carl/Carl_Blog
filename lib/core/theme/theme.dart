import 'package:carl_blog/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

// here, i set up my light and dark theme which i can choose to change to anytime
class AppTheme {
  // to format the borders
  // i can pass the colour i want incase i have different colours in the app later, but set a default
  static OutlineInputBorder _borderInput([
    Color color = AppPallete.borderColor,
  ]) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: color, // bcus color is of the type Color
        width: 3,
      ),
      borderRadius: BorderRadius.circular(12),
    );
  }

  // the themes
  static final dartThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPallete.backgroundColor,
    // i can add other widget theme here
    inputDecorationTheme: InputDecorationTheme(
      // this is to padd the content in the field
      contentPadding: EdgeInsets.all(27),
      enabledBorder: _borderInput(),
      // pass in the different color i want
      focusedBorder: _borderInput(AppPallete.gradient2),
      errorBorder: _borderInput(AppPallete.errorColor),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppPallete.backgroundColor,
      side: BorderSide.none,
    ),
  );

  static final lightThemeMode = ThemeData.light().copyWith();
}
