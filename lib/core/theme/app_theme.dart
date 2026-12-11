import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Composes the full ODS `ThemeData`.
///
/// This is the ONLY place that builds the app theme. Screens read colors,
/// text styles, and component themes implicitly via `Theme.of(context)` —
/// they should never construct their own theme objects.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    AppColors.setBrightness(Brightness.light);
    return _buildTheme();
  }

  static ThemeData get dark {
    AppColors.setBrightness(Brightness.dark);
    return _buildTheme();
  }

  // ──────────────────────────────────────────────────────────────────
  // Color scheme
  // ──────────────────────────────────────────────────────────────────
  static ColorScheme _buildColorScheme() => ColorScheme(
        brightness: AppColors.brightness,

        // Primary — brand green
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        primaryContainer: AppColors.brightness == Brightness.dark
            ? const Color(0xFF17472E)
            : const Color(0xFFD6F5E3),
        onPrimaryContainer: AppColors.brightness == Brightness.dark
            ? const Color(0xFFD6F5E3)
            : const Color(0xFF0B3D26),

        // Secondary — accent green
        secondary: AppColors.accent,
        onSecondary: Colors.white,
        secondaryContainer: AppColors.brightness == Brightness.dark
            ? const Color(0xFF1B3B29)
            : const Color(0xFFDCFCE7),
        onSecondaryContainer: AppColors.brightness == Brightness.dark
            ? const Color(0xFFD7F5E0)
            : const Color(0xFF14532D),

        // Tertiary — info blue (used sparingly for "info" states)
        tertiary: AppColors.info,
        onTertiary: Colors.white,
        tertiaryContainer: AppColors.infoSurface,
        onTertiaryContainer: AppColors.brightness == Brightness.dark
            ? const Color(0xFFBDEBFF)
            : const Color(0xFF075985),

        // Error
        error: AppColors.error,
        onError: Colors.white,
        errorContainer: AppColors.errorSurface,
        onErrorContainer: AppColors.brightness == Brightness.dark
            ? const Color(0xFFFFC2C2)
            : const Color(0xFF7F1D1D),

        // Surfaces
        surface: AppColors.card,
        onSurface: AppColors.onSurface,
        surfaceContainerLowest: AppColors.card,
        surfaceContainerLow: AppColors.surfaceVariant,
        surfaceContainer: AppColors.surfaceVariant,
        surfaceContainerHigh: AppColors.surface,
        surfaceContainerHighest: AppColors.border,
        onSurfaceVariant: AppColors.onSurfaceMuted,

        // Outlines
        outline: AppColors.border,
        outlineVariant: AppColors.borderSubtle,

        // Misc
        shadow: const Color(0xFF000000),
        scrim: const Color(0xFF000000),
        inverseSurface: AppColors.onSurface,
        onInverseSurface: AppColors.surface,
        inversePrimary: AppColors.primaryLight,
      );

  // ──────────────────────────────────────────────────────────────────
  // Theme builder
  // ──────────────────────────────────────────────────────────────────
  static ThemeData _buildTheme() {
    final textTheme = AppTypography.textTheme.apply(
      bodyColor: AppColors.onSurface,
      displayColor: AppColors.onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: _buildColorScheme(),
      textTheme: textTheme,
      scaffoldBackgroundColor: AppColors.surface,
      canvasColor: AppColors.surface,
      dividerColor: AppColors.borderSubtle,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,

      // ─── App bar ────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 2,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: AppColors.onPrimary,
          fontWeight: FontWeight.w700,
        ),
        iconTheme: const IconThemeData(color: AppColors.onPrimary),
      ),

      // ─── Buttons ────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          disabledBackgroundColor: AppColors.disabled,
          disabledForegroundColor: Colors.white70,
          minimumSize: const Size.fromHeight(52),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          minimumSize: const Size.fromHeight(52),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          side: const BorderSide(color: AppColors.primary, width: 1.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
        ),
      ),

      // ─── Inputs ─────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.onSurfaceSubtle,
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.onSurfaceMuted,
        ),
        floatingLabelStyle: textTheme.bodySmall?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
        errorStyle: textTheme.bodySmall?.copyWith(color: AppColors.error),
        border: _inputBorder(AppColors.border, 1.2),
        enabledBorder: _inputBorder(AppColors.border, 1.2),
        focusedBorder: _inputBorder(AppColors.primary, 1.6),
        errorBorder: _inputBorder(AppColors.error, 1.4),
        focusedErrorBorder: _inputBorder(AppColors.error, 1.6),
        disabledBorder: _inputBorder(AppColors.borderSubtle, 1.2),
      ),

      // ─── Chips ──────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.primary,
        disabledColor: AppColors.disabledSurface,
        labelStyle: textTheme.labelMedium?.copyWith(
          color: AppColors.onSurface,
        ),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(
          color: AppColors.onPrimary,
        ),
        side: BorderSide(color: AppColors.border),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        ),
      ),

      // ─── Divider ────────────────────────────────────────────────
      dividerTheme: DividerThemeData(
        color: AppColors.borderSubtle,
        thickness: 1,
        space: 1,
      ),

      // ─── Snack bar ──────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.brightness == Brightness.dark
            ? AppColors.surfaceVariant
            : AppColors.onSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.brightness == Brightness.dark
              ? AppColors.onSurface
              : Colors.white,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        insetPadding: const EdgeInsets.all(AppSpacing.md),
        actionTextColor: AppColors.primaryLight,
      ),

      // ─── List tiles ─────────────────────────────────────────────
      listTileTheme: ListTileThemeData(
        iconColor: AppColors.onSurfaceMuted,
        textColor: AppColors.onSurface,
        titleTextStyle: textTheme.titleMedium,
        subtitleTextStyle: textTheme.bodySmall?.copyWith(
          color: AppColors.onSurfaceMuted,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      ),

      // ─── Navigation ─────────────────────────────────────────────
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.card,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppColors.primaryLight.withValues(alpha: 0.18),
        elevation: 2,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return textTheme.labelMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            );
          }
          return textTheme.labelMedium?.copyWith(
            color: AppColors.onSurfaceMuted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.primary);
          }
          return IconThemeData(color: AppColors.onSurfaceMuted);
        }),
      ),

      // ─── Progress ───────────────────────────────────────────────
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.borderSubtle,
        circularTrackColor: AppColors.borderSubtle,
      ),

      // ─── Switch / checkbox / radio ──────────────────────────────
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return Colors.white;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.primary;
          return AppColors.border;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.transparent;
          }
          return AppColors.border;
        }),
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.primary;
          return Colors.transparent;
        }),
        checkColor: const WidgetStatePropertyAll(Colors.white),
        side: BorderSide(color: AppColors.border, width: 1.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXs),
        ),
      ),

      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.primary;
          return AppColors.border;
        }),
      ),

      // ─── Floating action button ─────────────────────────────────
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        elevation: 2,
        focusElevation: 2,
        hoverElevation: 2,
        highlightElevation: 4,
      ),
    );
  }

  static OutlineInputBorder _inputBorder(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
