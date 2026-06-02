import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/provider_search/bindings/provider_detail_binding.dart';
import '../modules/provider_search/bindings/provider_search_binding.dart';
import '../modules/provider_search/views/provider_detail_view.dart';
import '../modules/provider_search/views/provider_filter_view.dart';

part 'app_routes.dart';

/// GetX route tablosu. Her ekran burada bir [GetPage] olarak tanımlanır.
abstract class AppPages {
  AppPages._();

  static const initial = Routes.home;

  static final routes = <GetPage>[
    // Ana kabuk: alt navigasyon + sekmeler (Liste/Profil gömülü gelir).
    GetPage(
      name: Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    // Filtre, Liste sekmesiyle aynı binding'i (controller'ı) paylaşır.
    GetPage(
      name: Paths.providerFilter,
      page: () => const ProviderFilterView(),
      binding: ProviderSearchBinding(),
    ),
    GetPage(
      name: Paths.providerDetail,
      page: () => const ProviderDetailView(),
      binding: ProviderDetailBinding(),
    ),
  ];
}
