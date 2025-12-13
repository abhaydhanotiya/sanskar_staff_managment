import 'package:flutter/material.dart';

class AppIconStyles {
  // For very small icons, e.g., in captions or tiny buttons
  static double sizeExtraSmall(bool isDesktop) => isDesktop ? 18.0 : 16.0;

  // For standard inline text icons or small buttons
  static double sizeSmall(bool isDesktop) => isDesktop ? 20.0 : 18.0;

  // Default size for most UI elements (e.g., AppBar icons, list item icons)
  static double sizeMedium(bool isDesktop) => isDesktop ? 24.0 : 20.0;

  // For larger display icons or main call-to-action buttons
  static double sizeLarge(bool isDesktop) => isDesktop ? 28.0 : 24.0;

  // For splash screens or hero section icons
  static double sizeExtraLarge(bool isDesktop) => isDesktop ? 36.0 : 32.0;

  static IconThemeData getIconThemeData({
    required bool isDesktop,
    required Color onSurfaceIconColor,
    Color? primaryIconColor,
  }) {
    final double defaultSize = sizeMedium(isDesktop);

    return IconThemeData(
      size: defaultSize,
      color: onSurfaceIconColor,
      opacity: 1.0,
    );
  }
}
