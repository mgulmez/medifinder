import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../values/app_colors.dart';

/// Açık ve koyu tema tanımları.
///
/// Başlıklar için Plus Jakarta Sans, gövde/etiket için Inter kullanıyorum;
/// renkleri seed'den türetip kritik rolleri tasarım tokenlarıyla eziyorum.
abstract class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      onPrimaryContainer: AppColors.onPrimaryContainer,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      onSurfaceVariant: AppColors.onSurfaceVariant,
      outline: AppColors.outline,
      outlineVariant: AppColors.outlineVariant,
      error: AppColors.error,
    );

    return _base(scheme).copyWith(
      scaffoldBackgroundColor: AppColors.background,
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    );
    return _base(scheme);
  }

  /// İki tema da aynı tipografi/şekil dilini paylaşsın diye ortak gövde.
  static ThemeData _base(ColorScheme scheme) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
    );

    // Inter'i gövde metni temeli yapıp başlıkları Plus Jakarta Sans ile eziyorum.
    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displayLarge: GoogleFonts.plusJakartaSans(textStyle: base.textTheme.displayLarge),
      displayMedium: GoogleFonts.plusJakartaSans(textStyle: base.textTheme.displayMedium),
      displaySmall: GoogleFonts.plusJakartaSans(textStyle: base.textTheme.displaySmall),
      headlineLarge: GoogleFonts.plusJakartaSans(textStyle: base.textTheme.headlineLarge, fontWeight: FontWeight.w700),
      headlineMedium: GoogleFonts.plusJakartaSans(textStyle: base.textTheme.headlineMedium, fontWeight: FontWeight.w700),
      headlineSmall: GoogleFonts.plusJakartaSans(textStyle: base.textTheme.headlineSmall, fontWeight: FontWeight.w600),
      titleLarge: GoogleFonts.plusJakartaSans(textStyle: base.textTheme.titleLarge, fontWeight: FontWeight.w600),
    );

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: scheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: const StadiumBorder(),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    );
  }
}
