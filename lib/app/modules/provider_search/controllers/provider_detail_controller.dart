import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/provider_model.dart';
import '../../../localization/translation_keys.dart';

/// Detay ekranının controller'ı. Sağlayıcı modelini `Get.arguments` ile
/// alıyorum; liste zaten veriyi yüklediği için detayda tekrar fetch'e gerek yok.
/// Yer imi (bookmark) durumu ve görsel CTA'lar burada.
class ProviderDetailController extends GetxController {
  late final ProviderModel provider;

  final RxBool bookmarked = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Argüman beklendiği tipte gelmezse boş bir model ile çökmeden devam et.
    final arg = Get.arguments;
    provider = arg is ProviderModel ? arg : const ProviderModel(id: '');
  }

  void toggleBookmark() => bookmarked.toggle();

  /// Randevu/sohbet bu demoda görsel; kullanıcıya kısa bir bilgi veriyorum.
  void onBookAppointment() {
    Get.snackbar(
      TranslationKeys.bookAppointment.tr,
      TranslationKeys.bookingComingSoon.tr,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  void onShare() {
    Get.snackbar(
      TranslationKeys.providerDetail.tr,
      TranslationKeys.bookingComingSoon.tr,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }
}
