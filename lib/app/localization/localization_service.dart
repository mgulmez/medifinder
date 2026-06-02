import 'dart:ui';

import 'package:get/get.dart';

/// Uygulamanın dil yönetimini üstlenen servis.
/// Desteklenen diller [locales] içinde tanımlıdır; cihaz dili bunlardan
/// biri değilse [fallbackLocale] kullanılır.
class LocalizationService {
  LocalizationService._();

  /// Uygulamanın desteklediği diller.
  static const List<Locale> locales = [
    Locale('tr', 'TR'),
    Locale('en', 'US'),
  ];

  /// Cihaz dili desteklenmiyorsa kullanılacak varsayılan dil.
  static const Locale fallbackLocale = Locale('en', 'US');

  /// Uygulama açılışındaki başlangıç dili. Cihaz dili destekleniyorsa onu,
  /// aksi halde [fallbackLocale]'i döndürür.
  static Locale get initialLocale {
    final deviceLocale = Get.deviceLocale;
    if (deviceLocale != null) {
      final match = locales.firstWhereOrNull(
        (l) => l.languageCode == deviceLocale.languageCode,
      );
      if (match != null) return match;
    }
    return fallbackLocale;
  }

  /// Aktif dil. UI'ın (örn. profil ekranındaki seçim) tepki verebilmesi için
  /// reaktif tutuyorum; [changeLocale] ile birlikte güncellenir.
  static final Rx<Locale> current = initialLocale.obs;

  /// Aktif dili değiştirir ve tüm `GetX` widget'larını günceller.
  static void changeLocale(Locale locale) {
    current.value = locale;
    Get.updateLocale(locale);
  }
}
