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
///
/// The app uses a single dark "night-blue" look (see the call screens):
/// deep navy surfaces, translucent glass cards with a hairline border and a
/// cyan → purple accent gradient.
/// {@endtemplate}
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Surfaces
  // ---------------------------------------------------------------------------

  /// Scaffold background. Color: #0A0E27
  static const Color background = Color(0xFF0A0E27);

  /// Darkest tone, bottom of [backgroundGradient]. Color: #060918
  static const Color backgroundDeep = Color(0xFF060918);

  /// Bars / sheets sitting directly on the background. Color: #0F1533
  static const Color surface = Color(0xFF0F1533);

  /// Default card fill. Color: #141B36
  static const Color card = Color(0xFF141B36);

  /// Raised card / input fill / pressed state. Color: #1A2244
  static const Color cardElevated = Color(0xFF1A2244);

  /// Hairline card border. Color: #232B4D
  static const Color cardBorder = Color(0xFF232B4D);

  /// Stronger border (inputs, dividers that must be visible). Color: #333C66
  static const Color borderStrong = Color(0xFF333C66);

  // ---------------------------------------------------------------------------
  // Text
  // ---------------------------------------------------------------------------

  /// Color: #FFFFFF
  static const Color textPrimary = Color(0xFFFFFFFF);

  /// Color: #C3C8E4
  static const Color textSecondary = Color(0xFFC3C8E4);

  /// Captions, hints, inactive icons. Color: #8B93B8
  static const Color textMuted = Color(0xFF8B93B8);

  // ---------------------------------------------------------------------------
  // Accents
  // ---------------------------------------------------------------------------

  /// Color: #4FC3F7
  static const Color accentCyan = Color(0xFF4FC3F7);

  /// Color: #7C4DFF
  static const Color accentPurple = Color(0xFF7C4DFF);

  /// Solid brand accent - between [accentCyan] and [accentPurple] so white
  /// text on it stays readable. Color: #4F7DFF
  static const Color primaryColor = Color(0xFF4F7DFF);

  /// Color: #34C759
  static const Color accept = Color(0xFF34C759);

  /// Color: #FF3B5C
  static const Color reject = Color(0xFFFF3B5C);

  static const LinearGradient accentGradient = LinearGradient(
    begin: AlignmentDirectional.centerStart,
    end: AlignmentDirectional.centerEnd,
    colors: [accentCyan, accentPurple],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0E1436), background, backgroundDeep],
    stops: [0, 0.45, 1],
  );

  /// Subtle top-lit fill for glass cards.
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF182042), Color(0xFF111834)],
  );

  // ---------------------------------------------------------------------------
  // Legacy palette - remapped onto the dark theme so older call sites keep
  // rendering correctly. Prefer the semantic tokens above in new code.
  // ---------------------------------------------------------------------------

  /// Primary
  static const Map<int, Color> _primarySwatch = {
    50: Color(0xFFFFFFFF),
    100: cardElevated,
    200: cardBorder,
    250: card,
    300: textMuted,
    400: textMuted,
    500: textSecondary,
    700: cardElevated,
    900: background,
  };

  /// White, used for content placed on an accent/colored fill.
  static const primaryWhite = MaterialColor(0xFFFFFFFF, _primarySwatch);

  ///Secondary
  static const Map<int, Color> _secondarySwatch = {
    50: Color(0xFF2A2415),
    200: Color(0xFFEEDE9A),
    400: Color(0xFFFFC857),
    500: Color(0xFFFFB547),
  };

  static const secondaryGold = MaterialColor(0xFFFFB547, _secondarySwatch);

  ///Accent
  static const Map<int, Color> _accentSwatch = {
    100: Color(0xFF15332A),
    300: accept,
    700: Color(0xFF2BB04E),
    800: Color(0xFF239443),
    900: Color(0xFF1B7535),
  };

  static const accentGreen = MaterialColor(0xFF34C759, _accentSwatch);

  /// Other
  /// Color: #FFFFFF
  static const Color onPrimary = Color(0xFFFFFFFF);

  static const Color dotColor = borderStrong;

  static const Color onPrimaryVariant = cardBorder;

  static const Color hintColor = borderStrong;

  static const Color onPrimarySubtitle = textSecondary;

  /// Default text color.
  static const Color onPrimaryDark = textPrimary;

  static const Color greyColor = textMuted;

  static const Color onSecondary = Color(0xFFFFB547);

  static const Color infoColor = accentCyan;

  static const Color successColor = accept;

  static const Color warningColor = Color(0xFFFFB547);

  static const Color errorColor = reject;

  static const Color errorContainerColor = Color(0xFF3A1628);

  static const Color outlineColor = cardBorder;

  /// Neutral scale, inverted for the dark theme: low shades are surfaces and
  /// borders, mid shades are muted text, high shades approach white.
  static const Map<int, Color> _greySwatch = {
    50: card,
    100: cardElevated,
    200: cardBorder,
    300: borderStrong,
    400: textMuted,
    500: Color(0xFFA3AACB),
    600: textSecondary,
    700: Color(0xFFDDE1F3),
    800: textPrimary,
    900: textPrimary,
  };

  static const MaterialColor grey = MaterialColor(0xFF8B93B8, _greySwatch);
}
