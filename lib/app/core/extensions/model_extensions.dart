import 'package:get/get.dart';

import '../../data/models/provider_model.dart';
import '../../localization/translation_keys.dart';
import 'format_extensions.dart';
import 'string_extensions.dart';

/// Model üzerinden türetilen görüntü değerlerini modele yakın tutuyorum;
/// view'lar `formatX(provider)` yerine `provider.x` diyebilsin.
extension ProviderModelDisplay on ProviderModel {
  /// Sağlayıcı adı; yoksa lokalize "Bilinmeyen Sağlayıcı".
  String get displayName {
    if (name.isNullOrBlank) return TranslationKeys.unknownProvider.tr;
    return name!.trim();
  }

  /// Branş etiketi; yoksa "—".
  String get specialtyLabel {
    final s = specialty;
    if (s == null) return kPlaceholder;
    return s.labelKey.tr;
  }

  /// Sağlayıcı türü etiketi (Doktor/Klinik/Hastane...). Tür her zaman dolu.
  String get typeLabel => type.labelKey.tr;
}
