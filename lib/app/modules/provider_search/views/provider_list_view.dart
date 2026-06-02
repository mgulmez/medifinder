import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../localization/translation_keys.dart';
import '../../../routes/app_pages.dart';
import '../../../states/empty_state.dart';
import '../../../states/error_state.dart';
import '../../../states/loading_skeleton.dart';
import '../controllers/provider_search_controller.dart';
import '../widgets/provider_card.dart';
import '../widgets/search_field.dart';
import '../widgets/specialty_chip.dart';

/// Ekran 1 — Provider List. Arama, hızlı branş çipleri ve duruma göre
/// (loading/empty/error/loaded) değişen sağlayıcı listesi.
class ProviderListView extends GetView<ProviderSearchController> {
  const ProviderListView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(TranslationKeys.appName.tr),
        leading: const Icon(Icons.menu_rounded),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    TranslationKeys.findYourSpecialist.tr,
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  SearchField(
                    onChanged: controller.onSearchChanged,
                    onFilterTap: _openFilter,
                  ),
                  const SizedBox(height: 12),
                  _SpecialtyChipsRow(controller: controller),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  /// Filtre ekranını açmadan önce mevcut filtreyi taslağa kopyalıyorum.
  void _openFilter() {
    controller.openFilterDraft();
    Get.toNamed(Routes.providerFilter);
  }

  Widget _buildBody() {
    return Obx(() {
      switch (controller.state.value) {
        case ViewState.loading:
          return const LoadingSkeleton();
        case ViewState.error:
          return ErrorState(onRetry: controller.retry);
        case ViewState.empty:
          return const EmptyState();
        case ViewState.loaded:
          return _buildList();
      }
    });
  }

  Widget _buildList() {
    // state=loaded olsa bile arama/filtre sonucu boş olabilir; onu da yakalıyorum.
    final items = controller.filteredProviders;
    if (items.isEmpty) return const EmptyState();

    // Çekilecek başka kayıt varsa listenin sonuna "Daha Fazla Göster" ekliyorum.
    final showLoadMore = controller.hasMore.value;

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: items.length + (showLoadMore ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        if (showLoadMore && index == items.length) {
          return const _LoadMoreButton();
        }
        final provider = items[index];
        return ProviderCard(
          provider: provider,
          onTap: () => Get.toNamed(Routes.providerDetail, arguments: provider),
        );
      },
    );
  }
}

/// Yatay kaydırılabilen branş çipleri. İlk çip "Tüm Branşlar" (filtre = yok).
class _SpecialtyChipsRow extends StatelessWidget {
  const _SpecialtyChipsRow({required this.controller});

  final ProviderSearchController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Obx(
        () => ListView(
          scrollDirection: Axis.horizontal,
          children: [
            SpecialtyChip(
              label: TranslationKeys.allSpecialties.tr,
              selected: controller.isQuickSpecialtySelected(null),
              showCheck: true,
              onTap: () => controller.selectQuickSpecialty(null),
            ),
            const SizedBox(width: 8),
            for (final specialty in controller.allSpecialties) ...[
              SpecialtyChip(
                label: specialty.labelKey.tr,
                selected: controller.isQuickSpecialtySelected(specialty),
                onTap: () => controller.selectQuickSpecialty(specialty),
              ),
              const SizedBox(width: 8),
            ],
          ],
        ),
      ),
    );
  }
}

/// "Daha Fazla Göster" — basınca controller sonraki sayfayı çeker. Yükleme
/// sırasında buton kilitlenip spinner gösterir; kayıt kalmadığında bu widget
/// zaten listeye eklenmez (bkz. `_buildList`).
class _LoadMoreButton extends GetView<ProviderSearchController> {
  const _LoadMoreButton();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Obx(() {
          final loading = controller.isLoadingMore.value;
          return OutlinedButton.icon(
            onPressed: loading ? null : controller.loadMore,
            icon: loading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.expand_more_rounded, size: 18),
            label: Text(TranslationKeys.loadMoreProviders.tr),
            style: OutlinedButton.styleFrom(
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          );
        }),
      ),
    );
  }
}