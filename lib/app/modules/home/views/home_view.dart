import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../localization/translation_keys.dart';
import '../../profile/views/profile_view.dart';
import '../../provider_search/views/provider_list_view.dart';
import '../controllers/home_controller.dart';

/// Uygulamanın ana kabuğu: alttaki [NavigationBar] sabit kalır, içerik
/// seçili sekmeye göre değişir. Sekmeler arası geçişte ekran durumu
/// (arama/scroll) korunsun diye [IndexedStack] kullanıyorum.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.tabIndex.value,
          children: const [
            ProviderListView(),
            SizedBox.shrink(), // Randevular (görsel)
            SizedBox.shrink(), // Kayıtlar (görsel)
            ProfileView(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex: controller.tabIndex.value,
          onDestinationSelected: controller.onTabSelected,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.search_rounded),
              label: TranslationKeys.navFindDoctors.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.calendar_today_outlined),
              label: TranslationKeys.navAppointments.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.medical_services_outlined),
              label: TranslationKeys.navRecords.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline_rounded),
              label: TranslationKeys.navProfile.tr,
            ),
          ],
        ),
      ),
    );
  }
}
