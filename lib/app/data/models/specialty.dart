import 'package:flutter/material.dart';

import '../../localization/translation_keys.dart';

/// Sağlayıcıların branşları. Hem liste çiplerinde hem filtre grid'inde
/// hem de detay ekranında tek kaynaktan beslenmesi için etiketi (çeviri
/// anahtarı) ve ikonu burada tutuyorum.
enum Specialty {
  cardiology(TranslationKeys.specialtyCardiology, Icons.favorite),
  orthopedics(TranslationKeys.specialtyOrthopedics, Icons.accessibility_new),
  pediatrics(TranslationKeys.specialtyPediatrics, Icons.child_care),
  dermatology(TranslationKeys.specialtyDermatology, Icons.spa),
  dental(TranslationKeys.specialtyDental, Icons.medical_services),
  neurology(TranslationKeys.specialtyNeurology, Icons.psychology),
  optometry(TranslationKeys.specialtyOptometry, Icons.visibility);

  const Specialty(this.labelKey, this.icon);

  /// `.tr` ile çevrilecek lokalizasyon anahtarı.
  final String labelKey;

  /// UI'da gösterilecek ikon.
  final IconData icon;

  /// JSON'dan gelen string'i güvenli şekilde enum'a çevirir; eşleşme yoksa
  /// null döner ki eksik/bozuk veri uygulamayı çökertmesin.
  static Specialty? fromKey(String? key) {
    if (key == null) return null;
    for (final value in Specialty.values) {
      if (value.name == key) return value;
    }
    return null;
  }
}
