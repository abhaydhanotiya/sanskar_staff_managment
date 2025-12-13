import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_font_styles.dart';
import 'app_icon_styles.dart';

class AppTheme {
  static OutlineInputBorder getBorder({
    required Color color,
    required double width,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  static InputDecorationTheme getInputDecorationTheme({
    required bool isDark,
    required TextStyle Function({Color? color}) bodyTextStyle,
  }) {
    final Color fillColor = isDark ? AppColors.textHeading : AppColors.white;
    final Color enabledBorderColor = isDark
        ? AppColors.textBody
        : AppColors.bgMedium;
    final Color textStyleColor = isDark
        ? AppColors.bgMedium
        : AppColors.textBody;

    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
      hintStyle: bodyTextStyle(color: textStyleColor.withValues(alpha: 0.6)),
      labelStyle: bodyTextStyle(color: textStyleColor),
      floatingLabelStyle: bodyTextStyle(color: AppColors.peachDark),
      enabledBorder: getBorder(color: enabledBorderColor, width: 1.0),
      focusedBorder: getBorder(color: AppColors.peachDark, width: 2.0),
      errorBorder: getBorder(color: AppColors.error, width: 1.0),
      focusedErrorBorder: getBorder(color: AppColors.error, width: 2.0),
      disabledBorder: getBorder(color: enabledBorderColor, width: 1.0),
    );
  }

  static DropdownMenuThemeData getDropdownMenuTheme({
    required bool isDark,
    required TextStyle textStyle,
  }) {
    final Color menuBackgroundColor = isDark
        ? AppColors.textHeading
        : AppColors.white;
    final Color borderColor = isDark ? AppColors.textBody : AppColors.bgMedium;

    return DropdownMenuThemeData(
      textStyle: textStyle,
      menuStyle: MenuStyle(
        backgroundColor: WidgetStateProperty.all(menuBackgroundColor),
        elevation: WidgetStateProperty.all(4),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(color: borderColor, width: 1.0),
          ),
        ),
      ),
    );
  }

  static ThemeData getLightTheme(bool isDesktop) {
    final Color headingColor = AppColors.textHeading;
    final Color bodyColor = AppColors.textBody;

    return ThemeData(
      fontFamily: AppFontStyles.fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.peachDark,
        primary: AppColors.peachDark,
        secondary: AppColors.brown,
        error: AppColors.error,
        surface: AppColors.white,
        onPrimary: AppColors.white,
        onSecondary: AppColors.textHeading,
        onSurface: AppColors.textBody,
        onError: AppColors.white,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.bgLight,
      cardColor: AppColors.white,
      textTheme: TextTheme(
        displayLarge: AppFontStyles.h1(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        displayMedium: AppFontStyles.h2(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        displaySmall: AppFontStyles.h3(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        headlineLarge: AppFontStyles.h1(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        headlineMedium: AppFontStyles.question(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        headlineSmall: AppFontStyles.h3(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        titleLarge: AppFontStyles.h2(isDesktop: isDesktop, color: headingColor),
        titleMedium: AppFontStyles.h3(
          isDesktop: isDesktop,
          color: headingColor,
          fontWeight: AppFontStyles.semiBold,
        ),
        titleSmall: AppFontStyles.body(
          isDesktop: isDesktop,
          color: headingColor,
          fontWeight: AppFontStyles.medium,
        ),
        bodyLarge: AppFontStyles.body(isDesktop: isDesktop, color: bodyColor),
        bodyMedium: AppFontStyles.body(isDesktop: isDesktop, color: bodyColor),
        bodySmall: AppFontStyles.caption(
          isDesktop: isDesktop,
          color: bodyColor,
        ),
        labelLarge: AppFontStyles.button(
          isDesktop: isDesktop,
          color: AppColors.white,
        ),
        labelMedium: AppFontStyles.caption(
          isDesktop: isDesktop,
          color: bodyColor,
          fontWeight: AppFontStyles.medium,
        ),
        labelSmall: AppFontStyles.caption(
          isDesktop: isDesktop,
          color: bodyColor,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textHeading,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: AppColors.bgMedium,
        titleTextStyle: AppFontStyles.h2(
          isDesktop: isDesktop,
          color: AppColors.textHeading,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.bgMedium),
        ),
      ),
      inputDecorationTheme: getInputDecorationTheme(
        isDark: false,
        bodyTextStyle: ({color}) =>
            AppFontStyles.body(color: color, isDesktop: isDesktop),
      ),
      dropdownMenuTheme: getDropdownMenuTheme(
        isDark: false,
        textStyle: AppFontStyles.body(
          color: AppColors.textBody,
          isDesktop: isDesktop,
        ),
      ),
      iconTheme: AppIconStyles.getIconThemeData(
        isDesktop: isDesktop,
        onSurfaceIconColor: AppColors.textBody,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(year2023: false),
      chipTheme: ChipThemeData(
        elevation: 2,
        backgroundColor: AppColors.peachLight,
        side: BorderSide(width: 1, color: AppColors.peachDark),
      ),
      useMaterial3: true,
    );
  }

  static ThemeData getDarkTheme(bool isDesktop) {
    final Color headingColor = AppColors.bgLight;
    final Color bodyColor = AppColors.bgMedium;

    return ThemeData(
      fontFamily: AppFontStyles.fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.peachDark,
        primary: AppColors.peachDark,
        secondary: AppColors.brown,
        error: AppColors.error,
        surface: AppColors.textHeading,
        onPrimary: AppColors.white,
        onSecondary: AppColors.white,
        onSurface: AppColors.bgMedium,
        onError: AppColors.white,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: AppColors.bgDark,
      cardColor: AppColors.textHeading,
      textTheme: TextTheme(
        displayLarge: AppFontStyles.h1(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        displayMedium: AppFontStyles.h2(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        displaySmall: AppFontStyles.h3(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        headlineLarge: AppFontStyles.h1(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        headlineMedium: AppFontStyles.question(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        headlineSmall: AppFontStyles.h3(
          isDesktop: isDesktop,
          color: headingColor,
        ),
        titleLarge: AppFontStyles.h2(isDesktop: isDesktop, color: headingColor),
        titleMedium: AppFontStyles.h3(
          isDesktop: isDesktop,
          color: headingColor,
          fontWeight: AppFontStyles.semiBold,
        ),
        titleSmall: AppFontStyles.body(
          isDesktop: isDesktop,
          color: headingColor,
          fontWeight: AppFontStyles.medium,
        ),
        bodyLarge: AppFontStyles.body(isDesktop: isDesktop, color: bodyColor),
        bodyMedium: AppFontStyles.body(isDesktop: isDesktop, color: bodyColor),
        bodySmall: AppFontStyles.caption(
          isDesktop: isDesktop,
          color: bodyColor,
        ),
        labelLarge: AppFontStyles.button(
          isDesktop: isDesktop,
          color: AppColors.white,
        ),
        labelMedium: AppFontStyles.caption(
          isDesktop: isDesktop,
          color: bodyColor,
          fontWeight: AppFontStyles.medium,
        ),
        labelSmall: AppFontStyles.caption(
          isDesktop: isDesktop,
          color: bodyColor,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.textHeading,
        foregroundColor: AppColors.bgLight,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: Colors.black.withValues(alpha: 0.3),
        titleTextStyle: AppFontStyles.h2(
          isDesktop: isDesktop,
          color: AppColors.bgLight,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.textHeading,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: AppColors.textBody),
        ),
      ),
      inputDecorationTheme: getInputDecorationTheme(
        isDark: true,
        bodyTextStyle: ({color}) =>
            AppFontStyles.body(isDesktop: isDesktop, color: color),
      ),
      dropdownMenuTheme: getDropdownMenuTheme(
        isDark: true,
        textStyle: AppFontStyles.body(
          color: AppColors.bgMedium,
          isDesktop: isDesktop,
        ),
      ),
      iconTheme: AppIconStyles.getIconThemeData(
        isDesktop: isDesktop,
        onSurfaceIconColor: AppColors.bgMedium,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(year2023: false),
      chipTheme: ChipThemeData(
        elevation: 2,
        backgroundColor: AppColors.peachLight,
        side: BorderSide(width: 1, color: AppColors.peachDark),
      ),
      useMaterial3: true,
    );
  }
}
