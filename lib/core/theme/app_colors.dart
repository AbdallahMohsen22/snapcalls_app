import 'package:flutter/material.dart';

/*
Color converter: https://www.w3schools.com/colors/colors_converter.asp
Transparency list
100% FF
95%	F2
90%	E6
85%	D9
80%	CC
75%	BF
70%	B3
65%	A6
60%	99
55%	8C
50%	80
45%	73
40%	66
35%	59
30%	4D
25%	40
20%	33
15%	26
10%	1A
5% 0D
0% (transparent) 00
*/

/// {@template app_colors}
/// Colors class for colors which provides direct access with static fields.
/// {@endtemplate}
class AppColors {
  AppColors._();

  /// Primary
  static const Map<int, Color> _primarySwatch = {
    50: Color(0xFFFFFFFF), // Color: #FFFFFF
    100: Color(0xFFF5F4F8), // Color: #F5F4F8
    200: Color(0xFFEBEBF5), // Color: #EBEBF5
    250: Color(0xFFFCFCFC), // Color: #FCFCFC
    300: Color(0xFFA1A5C1), // Color: #A1A5C1
    400: Color(0xFF9397BD), // Color: #9397BD
    500: Color(0xFF53587A), // Color: #9397BD
    900: Color(0xFF000000), // Color: #000000
  };

  /// Color: #FFFFFF Shade50
  static const primaryWhite = MaterialColor(0xFFFFFFFF, _primarySwatch);

  ///Secondary
  static const Map<int, Color> _secondarySwatch = {
    50: Color(0xFFFBF9EB), // Color: #FBF9EB
    200: Color(0xFFEEDE9A), // Color: #EEDE9A
    400: Color(0xFFDBAD34), // Color: #DBAD34
    500: Color(0xFFD09B28), // Color: #D09B28
  };

  /// Color: #D09B28 Shade900
  static const secondaryGold = MaterialColor(0xFF006B2B, _secondarySwatch);

  ///Accent
  static const Map<int, Color> _accentSwatch = {
    100: Color(0xFFD5FFE7), // Color: #D5FFE7
    300: Color(0xFF34C759), // Color: #34C759
    700: Color(0xFF00973D), // Color: #00973D
    800: Color(0xFF057634), // Color: #057634
    900: Color(0xFF054C24), // Color: #054C24
  };

  /// Color: #D09B28 Shade900
  static const accentGreen = MaterialColor(0xFF057634, _accentSwatch);

  ///Black
  static const Map<int, Color> _blackSwatch = {
    50: Color(0xFFF6F6F6), // Color: #F6F6F6
    100: Color(0xFFE7E7E7), // Color: #E7E7E7
    200: Color(0xFFD1D1D1), // Color: #D1D1D1
    300: Color(0xFFB0B0B0), // Color: #B0B0B0
    400: Color(0xFF888888), // Color: #888888
    500: Color(0xFF6D6D6D), // Color: #6D6D6D
    950: Color(0xFF000000), // Color: #000000
  };

  /// Color: #000000 Shade950
  static const black = MaterialColor(0xFF000000, _blackSwatch);

  /// Other
  /// Color: #FFFFFF
  static const Color onPrimary = Color(0xFFFFFFFF);

  static const Color dotColor = Color(0xFFB0B0B0);

  static const Color primaryColor = Color(0xFF1572AC);

  /// Color: #EBEBF5
  static const Color onPrimaryVariant = Color(0xFFEBEBF5);



  static const Color hintColor = Color(0xFFE6E6E6);

  /// Color: #EBEBF5
  static const Color onPrimarySubtitle = Color(0xFF000000);

  /// Color: #00000
  static const Color onPrimaryDark = Color(0xFF000000);

  /// Color: #00000
  static const Color greyColor = Color(0xFFB0B0B0);

  /// Color: #D09B28
  static const Color onSecondary = Color(0xFFD09B28);

  /// Color: #2962FF
  static const Color infoColor = Color(0xFF2962FF);

  /// Color: #82DD55
  static const Color successColor = Color(0xFF82DD55);

  /// Color: #EDB95E
  static const Color warningColor = Color(0xFFEDB95E);

  /// Color: #BA1A1A
  static const Color errorColor = Color(0xFFE40000);

  /// Color: #FFDAD6
  static const Color errorContainerColor = Color(0xFFFFDAD6);

  /// Color: #F5F4F8
  static const Color outlineColor = Color(0xFFF5F4F8);
  static const Map<int, Color> _greySwatch = {
    50: Color(0xFFF8F9FA),
    100: Color(0xFFE6E6E6),
    200: Color(0xFFD1D1D1),
    300: Color(0xFFB0B0B0),
    400: Color(0xFF8A8A8A),
    500: Color(0xFF6D6D6D),
    600: Color(0xFF545454),
    700: Color(0xFF333333),
    800: Color(0xFF000000),
    900: Color(0xFF000000),
  };

  /// Color: #6D6D6D shade500
  static const MaterialColor grey = MaterialColor(0xFF6D6D6D, _greySwatch);
}
