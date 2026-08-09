import 'package:flutter/material.dart';

/// Centralized color definitions for the APTFLOW application.
/// Strictly follows Material Design 3 guidelines with APTFLOW blue branding.
abstract final class AppColors {
  // Brand Colors (APTFLOW Blue Palette)
  static const Color brandDarkBlue = Color(0xFF001E75);
  static const Color primary = brandDarkBlue;
  static const Color primaryHover = Color(0xFF0D47A1);
  static const Color primaryContainer = Color(0xFFE8F0FE);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF041E42);

  // Splash & Onboarding Dark Blue Brand Colors (matching Figma)
  static const Color brandBlueStart = brandDarkBlue;
  static const Color brandBlueEnd = brandDarkBlue;
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[brandBlueStart, brandBlueEnd],
  );

  // Secondary Accent Colors
  static const Color secondary = Color(0xFF00796B);
  static const Color secondaryContainer = Color(0xFFE0F2F1);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF00201A);

  // Neutral & Background Colors
  static const Color background = Color(0xFFF8FAFC);
  static const Color onBackground = Color(0xFF0F172A);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF0F172A);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  static const Color onSurfaceVariant = Color(0xFF475569);

  // Typography & Content Colors
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Border & Divider Colors
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderFocused = Color(0xFF0F52BA);
  static const Color divider = Color(0xFFF1F5F9);

  // Status & Feedback Colors
  static const Color error = Color(0xFFDC2626);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFEE2E2);
  static const Color onErrorContainer = Color(0xFF991B1B);

  static const Color success = Color(0xFF16A34A);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFDCFCE7);

  static const Color warning = Color(0xFFD97706);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFEF3C7);

  // Elevation & Shadow Colors
  static const Color shadow = Color(0x0A000000);
}
