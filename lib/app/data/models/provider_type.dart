import 'package:flutter/material.dart';

import '../../localization/translation_keys.dart';

/// Bir sağlayıcının türü: tek bir hekim mi yoksa bir kurum mu (klinik, hastane,
/// eczane, laboratuvar). Branş (`Specialty`) ile aynı tek-kaynak yaklaşımını
/// izliyorum: etiket (çeviri anahtarı) ve ikon burada tutuluyor ki kart, filtre
/// grid'i ve detay ekranı hep aynı yerden beslensin.
enum ProviderType {
  doctor(TranslationKeys.providerTypeDoctor, Icons.person_outline_rounded),
  clinic(TranslationKeys.providerTypeClinic, Icons.healing_outlined),
  hospital(TranslationKeys.providerTypeHospital, Icons.local_hospital_outlined),
  pharmacy(TranslationKeys.providerTypePharmacy, Icons.local_pharmacy_outlined),
  laboratory(TranslationKeys.providerTypeLaboratory, Icons.biotech_outlined);

  const ProviderType(this.labelKey, this.icon);

  /// `.tr` ile çevrilecek lokalizasyon anahtarı.
  final String labelKey;

  /// UI'da gösterilecek ikon.
  final IconData icon;

  /// JSON'dan gelen string'i güvenli şekilde enum'a çevirir; eşleşme yoksa
  /// null döner. Tür her sağlayıcıda olması gereken bir sınıflandırma olduğu
  /// için model katmanı bunu `doctor`'a düşürüyor (bkz. [ProviderModel.fromJson]).
  static ProviderType? fromKey(String? key) {
    if (key == null) return null;
    for (final value in ProviderType.values) {
      if (value.name == key) return value;
    }
    return null;
  }
}
