import 'package:get/get.dart';

import '../../provider_search/bindings/provider_search_binding.dart';
import '../controllers/home_controller.dart';

/// Ana kabuğun bağımlılıkları. Liste sekmesi kabuğun içine gömülü geldiğinden
/// [ProviderSearchBinding]'i de burada kuruyorum.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    ProviderSearchBinding().dependencies();
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
