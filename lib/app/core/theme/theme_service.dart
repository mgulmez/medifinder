import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Uygulamanın açık/koyu tema yönetimini üstlenen servis.
///
/// [LocalizationService] ile aynı stili izler: statik bir sınıf üzerinden
/// modu okuyup değiştiririm. Mod reaktiftir; böylece toggle ikonu gibi UI
/// parçaları [Obx] içinde otomatik güncellenir.
class ThemeService {
  ThemeService._();

  /// Açılıştaki tema modu — cihaz ayarını takip eder.
  static const ThemeMode initialMode = ThemeMode.system;

  /// Aktif tema modu. UI'ın tepki verebilmesi için reaktif tutuyorum.
  static final Rx<ThemeMode> mode = initialMode.obs;

  /// Şu an koyu tema mı aktif? `system` modunda cihaz parlaklığına bakar.
  static bool get isDark {
    switch (mode.value) {
      case ThemeMode.light:
        return false;
      case ThemeMode.dark:
        return true;
      case ThemeMode.system:
        return Get.isPlatformDarkMode;
    }
  }

  /// Tema modunu değiştirir ve tüm `GetMaterialApp`'i günceller.
  static void setMode(ThemeMode value) {
    mode.value = value;
    Get.changeThemeMode(value);
  }
}
