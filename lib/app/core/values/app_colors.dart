import 'package:flutter/material.dart';

/// Uygulama genelinde kullanılan renk paleti.
///
/// Stitch'teki "Clinical Clarity" tasarım sistemini baz aldım; Material 3
/// rollerine birebir oturmayan iki tonu (success ve rating) ayrıca tuttum.
abstract class AppColors {
  // Ana marka tonları
  static const Color primary = Color(0xFF0041A2);
  static const Color primaryContainer = Color(0xFF0B57D0);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFFCED9FF);

  // Yüzeyler
  static const Color background = Color(0xFFFAF9FD);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF4F3F7);
  static const Color surfaceContainerHigh = Color(0xFFE9E7EB);

  // Metin / kenarlık
  static const Color onSurface = Color(0xFF1A1B1E);
  static const Color onSurfaceVariant = Color(0xFF424654);
  static const Color outline = Color(0xFF737785);
  static const Color outlineVariant = Color(0xFFC3C6D6);

  // Durum renkleri
  static const Color error = Color(0xFFBA1A1A);

  // Material 3 rolü olmayan, tasarıma özel tonlar
  static const Color success = Color(0xFF01875F); // "müsait" göstergesi
  static const Color ratingGold = Color(0xFFFABB05); // puan yıldızı
}
