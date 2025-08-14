import 'package:flutter/material.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_fonts.dart';
import 'package:marketi_app/core/theme/app_styles.dart';

class AppThemeData {
  static final lightTheme = ThemeData(
    // pageTransitionsTheme: const PageTransitionsTheme(
    //   builders: {
    //     TargetPlatform.android: GoTransitions.fadeUpwards,
    //     TargetPlatform.iOS: GoTransitions.cupertino,
    //     TargetPlatform.macOS: GoTransitions.cupertino,
    //   },
    // ),
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.whiteColor,
    fontFamily: AppFonts.mainFonts,
    textTheme: TextTheme(titleLarge: AppStyles.primaryheadlineTitle),
    //buttonTheme: ActionDispatcher()
  );
}
