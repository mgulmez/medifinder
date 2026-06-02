import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import 'app/core/theme/app_theme.dart';
import 'app/core/theme/theme_service.dart';
import 'app/localization/app_translations.dart';
import 'app/localization/localization_service.dart';
import 'app/localization/translation_keys.dart';
import 'app/routes/app_pages.dart';

void main() {
  runApp(const MediFinderApp());
}

class MediFinderApp extends StatelessWidget {
  const MediFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: TranslationKeys.appName.tr,
      debugShowCheckedModeBanner: false,

      // Tema
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeService.initialMode,

      // Lokalizasyon
      translations: AppTranslations(),
      locale: LocalizationService.initialLocale,
      fallbackLocale: LocalizationService.fallbackLocale,
      supportedLocales: LocalizationService.locales,
      // Material/Cupertino widget'ları TR locale'de de çeviri bulabilsin diye.
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Yönlendirme
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
