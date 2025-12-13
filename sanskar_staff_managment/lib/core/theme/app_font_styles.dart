import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppFontStyles {
  static const String fontFamily = 'Inter';

  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;

  static TextStyle h1({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: isDesktop ? 24.0 : 22.0,
    fontWeight: fontWeight ?? bold,
    color: color ?? AppColors.textHeading,
    fontStyle: fontStyle,
  );

  static TextStyle h2({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: isDesktop ? 20.0 : 18.0,
    fontWeight: fontWeight ?? semiBold,
    color: color ?? AppColors.textHeading,
    fontStyle: fontStyle,
  );

  static TextStyle h3({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: isDesktop ? 18.0 : 16.0,
    fontWeight: fontWeight ?? FontWeight.normal,
    color: color ?? AppColors.textBody,
    fontStyle: fontStyle,
  );

  static TextStyle question({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: isDesktop ? 24.0 : 20.0,
    fontWeight: fontWeight ?? semiBold,
    color: color ?? AppColors.textHeading,
    fontStyle: fontStyle,
  );

  static TextStyle body({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: 16.0,
    fontWeight: fontWeight ?? FontWeight.normal,
    color: color ?? AppColors.textBody,
    fontStyle: fontStyle,
  );

  static TextStyle caption({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: isDesktop ? 14.0 : 12.0,
    fontWeight: fontWeight ?? FontWeight.normal,
    color: color ?? AppColors.textBody,
    fontStyle: fontStyle,
  );

  static TextStyle link({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: isDesktop ? 16.0 : 14.0,
    fontWeight: fontWeight ?? semiBold,
    color: color ?? AppColors.peachDark, // Updated
    fontStyle: fontStyle,
  );

  static TextStyle button({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: 16.0,
    fontWeight: fontWeight ?? semiBold,
    color: color ?? AppColors.white,
    fontStyle: fontStyle,
  );

  static TextStyle buttonAlt({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: 16.0,
    fontWeight: fontWeight ?? medium,
    color: color ?? AppColors.brownDark, // Updated
    fontStyle: fontStyle,
  );

  static TextStyle statBlue({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: isDesktop ? 18.0 : 16.0,
    fontWeight: fontWeight ?? bold,
    color: color ?? AppColors.peachDark, // Updated (peach highlight)
    fontStyle: fontStyle,
  );

  static TextStyle statGreen({
    String? customFontFamily,
    required bool isDesktop,
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) => TextStyle(
    fontFamily: customFontFamily ?? fontFamily,
    fontSize: isDesktop ? 18.0 : 16.0,
    fontWeight: fontWeight ?? bold,
    color: color ?? AppColors.success,
    fontStyle: fontStyle,
  );
}
