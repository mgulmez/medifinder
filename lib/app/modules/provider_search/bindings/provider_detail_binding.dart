import 'package:get/get.dart';

import '../controllers/provider_detail_controller.dart';

/// Detay ekranı için bağımlılık. Her açılışta taze bir controller yeterli.
class ProviderDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProviderDetailController>(() => ProviderDetailController());
  }
}
