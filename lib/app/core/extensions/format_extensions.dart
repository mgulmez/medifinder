import 'package:get/get.dart';

import '../../localization/translation_keys.dart';

/// Boş/null alanlar için kısa yer tutucu. Model üzerinden türetilen alanlar
/// için `model_extensions.dart`'a bakılmalı.
const String kPlaceholder = '—';

/// Puan (rating) değerini görüntüye çevirir.
extension RatingDisplay on double? {
  /// Puanı tek ondalıkla gösterir; yoksa "—".
  String get ratingText {
    final value = this;
    if (value == null) return kPlaceholder;
    return value.toStringAsFixed(1);
  }
}

/// Değerlendirme sayısını görüntüye çevirir.
extension ReviewCountDisplay on int? {
  /// "(124 değerlendirme)" metni; sayı yoksa boş döner ki satır gizlenebilsin.
  String get reviewsText {
    final count = this;
    if (count == null) return '';
    return TranslationKeys.reviews.trParams({'count': '$count'});
  }
}
