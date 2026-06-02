import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/location.dart';
import '../../../localization/translation_keys.dart';
import '../controllers/provider_search_controller.dart';
import '../widgets/city_filter_chip.dart';
import '../widgets/country_selector_button.dart';
import '../widgets/filter_specialty_tile.dart';

/// Ekran 2 — Filter. Ülke, şehir ve branş filtreleri. Taslak (draft) üzerinden
/// çalışıp alttaki butonla uyguluyorum; buton canlı sonuç sayısını gösteriyor.
class ProviderFilterView extends GetView<ProviderSearchController> {
  const ProviderFilterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: Get.back,
        ),
        title: Text(TranslationKeys.filters.tr),
        actions: [
          TextButton(
            onPressed: controller.resetDraft,
            child: Text(TranslationKeys.reset.tr),
          ),
        ],
      ),
      bottomNavigationBar: _ApplyBar(controller: controller),
      body: Obx(
        () => ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            _SectionTitle(TranslationKeys.country.tr),
            const SizedBox(height: 12),
            CountrySelectorButton(
              selected: controller.draftFilter.value.country,
              onChanged: controller.setDraftCountry,
            ),
            const SizedBox(height: 24),
            _CitySection(controller: controller),
            const SizedBox(height: 24),
            _SectionTitle(TranslationKeys.providerType.tr),
            const SizedBox(height: 12),
            _ProviderTypeGrid(controller: controller),
            const SizedBox(height: 24),
            _SectionTitle(TranslationKeys.specialty.tr),
            const SizedBox(height: 12),
            _SpecialtyGrid(controller: controller),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context)
          .textTheme
          .labelLarge
          ?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}

/// Şehir bölümü — seçili ülkeye göre şehir listesi değişir. Ülke seçilmemişse
/// tüm ülkelerin şehirlerini birleştirip gösteriyorum.
class _CitySection extends StatelessWidget {
  const _CitySection({required this.controller});
  final ProviderSearchController controller;

  @override
  Widget build(BuildContext context) {
    final country = controller.draftFilter.value.country;
    final cities = country != null
        ? country.cities
        : [for (final c in kCountries) ...c.cities];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(TranslationKeys.city.tr),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final city in cities)
              CityFilterChip(
                label: city,
                selected: controller.isDraftCitySelected(city),
                onTap: () => controller.toggleDraftCity(city),
              ),
          ],
        ),
      ],
    );
  }
}

/// Sağlayıcı türü grid'i (Doktor/Klinik/Hastane...). Branş grid'iyle aynı
/// hücre bileşenini kullanıyorum; tek seçim, aynı türe basınca seçim kalkar.
class _ProviderTypeGrid extends StatelessWidget {
  const _ProviderTypeGrid({required this.controller});
  final ProviderSearchController controller;

  @override
  Widget build(BuildContext context) {
    final types = controller.allProviderTypes;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: types.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.8,
      ),
      itemBuilder: (context, index) {
        final type = types[index];
        return FilterSpecialtyTile(
          icon: type.icon,
          label: type.labelKey.tr,
          selected: controller.isDraftTypeSelected(type),
          onTap: () => controller.setDraftType(type),
        );
      },
    );
  }
}

class _SpecialtyGrid extends StatelessWidget {
  const _SpecialtyGrid({required this.controller});
  final ProviderSearchController controller;

  @override
  Widget build(BuildContext context) {
    final specialties = controller.allSpecialties;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: specialties.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.8,
      ),
      itemBuilder: (context, index) {
        final specialty = specialties[index];
        return FilterSpecialtyTile(
          icon: specialty.icon,
          label: specialty.labelKey.tr,
          selected: controller.isDraftSpecialtySelected(specialty),
          onTap: () => controller.setDraftSpecialty(specialty),
        );
      },
    );
  }
}

/// Alttaki sabit "N Doktoru Göster" butonu. Sayı taslak filtreye göre canlı.
class _ApplyBar extends StatelessWidget {
  const _ApplyBar({required this.controller});
  final ProviderSearchController controller;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        border: Border(top: BorderSide(color: cs.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: Obx(
              () => FilledButton(
                onPressed: controller.applyDraft,
                style: FilledButton.styleFrom(
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  TranslationKeys.showNDoctors
                      .trParams({'count': '${controller.draftCount}'}),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
