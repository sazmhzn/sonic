import 'dart:ui';

/// Design tokens from the "Sonic Editorial" design system.
/// Surface hierarchy follows the "Deep Space" philosophy –
/// content floats in a limitless dark void with electric accent pulses.
class AppColors {
  AppColors._();

  // ── Surface hierarchy ──────────────────────────────────────────
  static const Color background = Color(0xFF131313);
  static const Color surface = Color(0xFF131313);
  static const Color surfaceDim = Color(0xFF131313);
  static const Color surfaceBright = Color(0xFF393939);
  static const Color surfaceContainerLowest = Color(0xFF0E0E0E);
  static const Color surfaceContainerLow = Color(0xFF1C1B1B);
  static const Color surfaceContainer = Color(0xFF201F1F);
  static const Color surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color surfaceContainerHighest = Color(0xFF353534);
  static const Color surfaceVariant = Color(0xFF353534);

  // ── Primary ────────────────────────────────────────────────────
  static const Color primary = Color(0xFF53E076);
  static const Color primaryContainer = Color(0xFF1DB954);
  static const Color primaryFixed = Color(0xFF72FE8F);
  static const Color primaryFixedDim = Color(0xFF53E076);
  static const Color onPrimary = Color(0xFF003914);
  static const Color onPrimaryContainer = Color(0xFF004118);
  static const Color onPrimaryFixed = Color(0xFF002108);
  static const Color onPrimaryFixedVariant = Color(0xFF005320);
  static const Color inversePrimary = Color(0xFF006E2D);
  static const Color surfaceTint = Color(0xFF53E076);

  // ── Secondary ──────────────────────────────────────────────────
  static const Color secondary = Color(0xFFC6C6C7);
  static const Color secondaryContainer = Color(0xFF454747);
  static const Color secondaryFixed = Color(0xFFE2E2E2);
  static const Color secondaryFixedDim = Color(0xFFC6C6C7);
  static const Color onSecondary = Color(0xFF2F3131);
  static const Color onSecondaryContainer = Color(0xFFB4B5B5);
  static const Color onSecondaryFixed = Color(0xFF1A1C1C);
  static const Color onSecondaryFixedVariant = Color(0xFF454747);

  // ── Tertiary ───────────────────────────────────────────────────
  static const Color tertiary = Color(0xFFC7C6C6);
  static const Color tertiaryContainer = Color(0xFFA1A1A1);
  static const Color tertiaryFixed = Color(0xFFE3E2E2);
  static const Color tertiaryFixedDim = Color(0xFFC7C6C6);
  static const Color onTertiary = Color(0xFF2F3131);
  static const Color onTertiaryContainer = Color(0xFF373838);
  static const Color onTertiaryFixed = Color(0xFF1A1C1C);
  static const Color onTertiaryFixedVariant = Color(0xFF464747);

  // ── Error ──────────────────────────────────────────────────────
  static const Color error = Color(0xFFFFB4AB);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onError = Color(0xFF690005);
  static const Color onErrorContainer = Color(0xFFFFDAD6);

  // ── On surface / text ──────────────────────────────────────────
  static const Color onSurface = Color(0xFFE5E2E1);
  static const Color onSurfaceVariant = Color(0xFFBCCBB9);
  static const Color onBackground = Color(0xFFE5E2E1);
  static const Color inverseSurface = Color(0xFFE5E2E1);
  static const Color inverseOnSurface = Color(0xFF313030);

  // ── Outline ────────────────────────────────────────────────────
  static const Color outline = Color(0xFF869585);
  static const Color outlineVariant = Color(0xFF3D4A3D);
}
