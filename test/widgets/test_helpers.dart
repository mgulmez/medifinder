import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medifinder/app/localization/app_translations.dart';

/// Widget testlerinde `.tr` çevirilerinin çalışması için widget'ı çeviri
/// kaynağı tanımlı bir [GetMaterialApp] içine sarıyorum. Tema vermiyorum;
/// böylece google_fonts testte ağdan font çekmeye çalışmıyor.
Widget wrapForTest(Widget child) {
  return GetMaterialApp(
    translations: AppTranslations(),
    locale: const Locale('en', 'US'),
    fallbackLocale: const Locale('en', 'US'),
    home: Scaffold(body: child),
  );
}
