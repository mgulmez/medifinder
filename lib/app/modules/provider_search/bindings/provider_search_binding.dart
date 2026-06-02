import 'package:get/get.dart';

import '../../../data/providers/provider_remote_provider.dart';
import '../../../data/repositories/provider_repository.dart';
import '../../../data/repositories/provider_repository_impl.dart';
import '../controllers/provider_search_controller.dart';

/// Liste ve Filtre ekranları için bağımlılıklar.
///
/// `fenix: true` veriyorum ki controller route stack'ten düşse de aynı
/// instance geri gelsin; Liste→Filtre→Liste geçişinde filtre/arama durumu
/// korunsun istiyorum.
class ProviderSearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProviderRepository>(
      () => ProviderRepositoryImpl(ProviderRemoteProvider()),
      fenix: true,
    );
    Get.lazyPut<ProviderSearchController>(
      () => ProviderSearchController(Get.find<ProviderRepository>()),
      fenix: true,
    );
  }
}
