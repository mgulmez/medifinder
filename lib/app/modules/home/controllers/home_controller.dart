import 'package:get/get.dart';

/// Ana kabuktaki alt navigasyonun aktif sekmesini tutar.
class HomeController extends GetxController {
  /// Seçili sekme indeksi. Yalnızca gerçek sayfası olan sekmeler
  /// (0: Doktor Bul, 3: Profil) bu değeri değiştirir; diğerleri görseldir.
  final RxInt tabIndex = 0.obs;

  void onTabSelected(int index) {
    if (index == 0 || index == 3) tabIndex.value = index;
  }
}
