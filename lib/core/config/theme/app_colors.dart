import 'dart:ui';

import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

abstract class AppColors {
  /// Common Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color icon = Color(0xFFB9B9B9);

  /// Light Theme Colors
  static const Color primary = Color(0xFF0E3A99);
  static const Color scaffoldBackground = Color(0xFFF4F7FF);
  static const Color mainText = Color(0xFF1C1C1C);
  static const Color secondaryText = Color(0xFF686868);
  static const Color disabled = Color(0xFFCCCACA);
  static const Color stroke = Color(0xFFF0F0F0);
  static const Color inputBackground = white;
  static const Color borderColor = Color(0xFFF0F0F0);

  /// Dark Theme Colors
  static const Color primaryDark = Color(0xFF457AED);
  static const Color scaffoldBackgroundDark = Color(0xFF000F30);
  static const Color mainTextDark = white;
  static const Color secondaryTextDark = Color(0xFFD6D6D6);
  static const Color disabledDark = Color(0xFF457AED);
  static const Color strokeDark = Color(0xFF002D8F);
  static const Color inputBackgroundDark = Color(0xFF001440);
  static const Color borderDarkColor = Color(0xFF002D8F);

  /// Theme Helper
  static bool _isDark(BuildContext context) =>
      Provider.of<SettingsProvider>(context).isDark();

  /// Get Theme Colors
  static Color getPrimaryColor(BuildContext context) =>
      _isDark(context) ? primaryDark : primary;

  static Color getScaffoldBackground(BuildContext context) =>
      _isDark(context) ? scaffoldBackgroundDark : scaffoldBackground;

  static Color getMainTextColor(BuildContext context) =>
      _isDark(context) ? mainTextDark : mainText;

  static Color getSecondaryTextColor(BuildContext context) =>
      _isDark(context) ? secondaryTextDark : secondaryText;

  static Color getDisabledColor(BuildContext context) =>
      _isDark(context) ? disabledDark : disabled;

  static Color getStrokeColor(BuildContext context) =>
      _isDark(context) ? strokeDark : stroke;

  static Color getInputBackground(BuildContext context) =>
      _isDark(context) ? inputBackgroundDark : inputBackground;

  static Color getIconColor(BuildContext context) =>
      _isDark(context) ? secondaryTextDark : icon;

  static Color getSkipColor(BuildContext context) =>
      _isDark(context) ? secondaryTextDark : primary;

  static Color getTitleTextColor(BuildContext context) =>
      _isDark(context) ? mainTextDark : primary;

  static Color getBorderColor(BuildContext context) =>
      _isDark(context) ? borderDarkColor : borderColor;
}
