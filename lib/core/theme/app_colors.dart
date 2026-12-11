import 'package:flutter/material.dart';

/// ODS brand palette.
///
/// All colors in the app should come from here. Do NOT hardcode hex values
/// in widgets. If a new color is needed, add it here with a clear name.
///
/// Reference: Phase 0 branding decision — primary #0F9D58, accent #22C55E,
/// surface #ECFDF5. Chosen for good contrast on both light green and white,
/// and for a modern, friendly feel rather than a corporate dark green.
class AppColors {
  AppColors._();

  // AppTheme updates this before rebuilding the routed widget tree so legacy
  // semantic color tokens respond alongside Theme.of(context).
  static Brightness _brightness = Brightness.light;

  static Brightness get brightness => _brightness;

  static void setBrightness(Brightness brightness) {
    _brightness = brightness;
  }

  // ─── Brand ─────────────────────────────────────────────────────────
  /// Primary brand green — buttons, app bar, key accents.
  static const Color primary = Color(0xFF0F9D58);

  /// Darker green for pressed states, headers, and emphasis.
  static const Color primaryDark = Color(0xFF0B7A43);

  /// Lighter green for tints, highlights, and quiet backgrounds.
  static const Color primaryLight = Color(0xFF48C78E);

  /// Accent green — secondary CTAs, success highlights, "add" actions.
  static const Color accent = Color(0xFF22C55E);

  // ─── Surfaces ──────────────────────────────────────────────────────
  /// Theme-aware semantic surfaces used by existing screens and widgets.
  static Color get surface => _brightness == Brightness.dark
      ? const Color(0xFF101A14)
      : const Color(0xFFECFDF5);

  static Color get surfaceVariant => _brightness == Brightness.dark
      ? const Color(0xFF17241C)
      : const Color(0xFFF7FBF9);

  static Color get card => _brightness == Brightness.dark
      ? const Color(0xFF1D2B22)
      : const Color(0xFFFFFFFF);

  // ─── Text & icons ──────────────────────────────────────────────────
  /// High-, medium-, and low-emphasis text.
  static Color get onSurface => _brightness == Brightness.dark
      ? const Color(0xFFE6F2E9)
      : const Color(0xFF0F1F17);

  static Color get onSurfaceMuted => _brightness == Brightness.dark
      ? const Color(0xFFB4C6B9)
      : const Color(0xFF4B5F55);

  static Color get onSurfaceSubtle => _brightness == Brightness.dark
      ? const Color(0xFF91A598)
      : const Color(0xFF7A8C82);

  /// Text/icons rendered on top of [primary] or [primaryDark].
  static const Color onPrimary = Color(0xFFFFFFFF);

  // ─── Borders & dividers ────────────────────────────────────────────
  /// Theme-aware borders for inputs, cards, and dividers.
  static Color get border => _brightness == Brightness.dark
      ? const Color(0xFF34483B)
      : const Color(0xFFD6E7DE);

  static Color get borderSubtle => _brightness == Brightness.dark
      ? const Color(0xFF293A30)
      : const Color(0xFFE5EEEA);

  // ─── Status ────────────────────────────────────────────────────────
  static const Color error = Color(0xFFDC2626);
  static Color get errorSurface => _brightness == Brightness.dark
      ? const Color(0xFF482427)
      : const Color(0xFFFEE2E2);

  static const Color warning = Color(0xFFF59E0B);
  static Color get warningSurface => _brightness == Brightness.dark
      ? const Color(0xFF483919)
      : const Color(0xFFFEF3C7);

  static const Color success = Color(0xFF16A34A);
  static Color get successSurface => _brightness == Brightness.dark
      ? const Color(0xFF1D432B)
      : const Color(0xFFDCFCE7);

  static const Color info = Color(0xFF0EA5E9);
  static Color get infoSurface => _brightness == Brightness.dark
      ? const Color(0xFF163D4F)
      : const Color(0xFFE0F2FE);

  // ─── Feedback states ───────────────────────────────────────────────
  static const Color disabled = Color(0xFFB8C7BF);
  static Color get disabledSurface => _brightness == Brightness.dark
      ? const Color(0xFF26352B)
      : const Color(0xFFEDF3EF);
}
