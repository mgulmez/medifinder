import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/extensions/format_extensions.dart';
import '../../../core/extensions/model_extensions.dart';
import '../../../core/extensions/string_extensions.dart';
import '../../../core/values/app_colors.dart';
import '../../../data/models/provider_model.dart';
import '../../../data/models/provider_type.dart';
import '../../../localization/translation_keys.dart';
import '../controllers/provider_detail_controller.dart';
import '../widgets/info_card.dart';
import '../widgets/provider_avatar.dart';
import '../widgets/provider_type_badge.dart';
import '../widgets/stat_tile.dart';

/// Ekran 3 — Provider Detail. Temel profil, istatistikler, biyografi ve
/// iletişim bilgileri. Eksik alanlar gizlenir ya da "—" ile gösterilir.
class ProviderDetailView extends GetView<ProviderDetailController> {
  const ProviderDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = controller.provider;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: Get.back,
        ),
        title: Text(TranslationKeys.providerDetail.tr),
        actions: [
          Obx(
            () => IconButton(
              icon: Icon(
                controller.bookmarked.value
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
              ),
              onPressed: controller.toggleBookmark,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: controller.onShare,
          ),
        ],
      ),
      bottomNavigationBar: _BookingBar(controller: controller),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          _Hero(provider: provider),
          const SizedBox(height: 24),
          _StatsRow(provider: provider),
          const SizedBox(height: 24),
          // Biyografi yoksa kartı hiç göstermiyorum.
          if (provider.bio.isNotBlank) ...[
            InfoCard(
              title: TranslationKeys.aboutTheProvider.tr,
              child: Text(
                provider.bio!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      height: 1.6,
                    ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          _ContactCard(provider: provider),
        ],
      ),
    );
  }
}

/// Üst kısım: görsel + onaylı rozeti, branş çipi, isim, hastane/konum.
class _Hero extends StatelessWidget {
  const _Hero({required this.provider});
  final ProviderModel provider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            ProviderAvatar(
              imageUrl: provider.avatarUrl,
              name: provider.name,
              size: 110,
              radius: 16,
              fallbackIcon: provider.type == ProviderType.doctor
                  ? null
                  : provider.type.icon,
            ),
            // "Müsait" sağlayıcılarda onaylı/müsait rozetini gösteriyorum.
            if (provider.isAvailable == true)
              Positioned(
                right: -4,
                bottom: -4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                    border: Border.all(color: cs.surface, width: 2),
                  ),
                  child: const Icon(Icons.verified, size: 16, color: Colors.white),
                ),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tür rozeti her zaman; branş çipi varsa yanında. Kurumlarda
              // (klinik/hastane...) çoğu zaman branş olmadığı için tür öne çıkar.
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ProviderTypeBadge(type: provider.type),
                  if (provider.specialty != null)
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: cs.primaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        provider.specialtyLabel,
                        style: theme.textTheme.labelSmall
                            ?.copyWith(color: cs.onPrimaryContainer),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                provider.displayName,
                style: theme.textTheme.headlineSmall,
              ),
              // Kurumun bağlı olduğu hastane varsa onu, yoksa şehri gösteriyorum.
              if (provider.hospital != null || provider.city != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 18, color: cs.primary),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        provider.hospital ?? provider.city!,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// 3'lü istatistik satırı. Eksik değerler "—" olur.
class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.provider});
  final ProviderModel provider;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      height: 80,
      child: Row(
        children: [
          Expanded(
            child: StatTile(
              value: provider.rating.ratingText,
              valueColor: cs.primary,
              trailingIcon: const Icon(Icons.star_rounded,
                  size: 16, color: AppColors.ratingGold),
              label: provider.reviewCount != null
                  ? TranslationKeys.reviewsShort
                      .trParams({'count': '${provider.reviewCount}'})
                  : TranslationKeys.reviewsShort.trParams({'count': '0'}),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatTile(
              value: provider.yearsExperience?.toString() ?? kPlaceholder,
              label: TranslationKeys.yearsExp.tr,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatTile(
              value: _patients(provider.patientsCount),
              label: TranslationKeys.patients.tr,
            ),
          ),
        ],
      ),
    );
  }

  /// 2100 -> "2k+" gibi kısa gösterim.
  String _patients(int? count) {
    if (count == null) return kPlaceholder;
    if (count >= 1000) return '${(count / 1000).floor()}k+';
    return '$count';
  }
}

/// İletişim & konum kartı. Harita görseli (placeholder) + null-safe satırlar.
class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.provider});
  final ProviderModel provider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final hasAddress = provider.address != null || provider.addressLine2 != null;

    return InfoCard(
      title: TranslationKeys.clinicLocationContact.tr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Basit harita yer tutucu.
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 120,
              width: double.infinity,
              color: cs.surfaceContainerHigh,
              child: Icon(Icons.map_outlined, size: 40, color: cs.primary),
            ),
          ),
          const SizedBox(height: 16),
          if (hasAddress)
            _ContactRow(
              icon: Icons.place_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (provider.address != null)
                    Text(provider.address!, style: theme.textTheme.bodyMedium),
                  if (provider.addressLine2 != null)
                    Text(
                      provider.addressLine2!,
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: cs.onSurfaceVariant),
                    ),
                ],
              ),
            ),
          if (provider.phone != null)
            _ContactRow(
              icon: Icons.call_outlined,
              child: Text(provider.phone!, style: theme.textTheme.bodyMedium),
            ),
          if (provider.website != null)
            _ContactRow(
              icon: Icons.language_outlined,
              child: Text(
                provider.website!,
                style: theme.textTheme.bodyMedium?.copyWith(color: cs.primary),
              ),
            ),
          // Hiç iletişim bilgisi yoksa kullanıcıyı boş bırakmıyorum.
          if (!hasAddress && provider.phone == null && provider.website == null)
            Text(
              kPlaceholder,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: cs.onSurfaceVariant),
            ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.icon, required this.child});
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(child: child),
        ],
      ),
    );
  }
}

/// Alttaki sabit "Randevu Al" + sohbet butonu (görsel).
class _BookingBar extends StatelessWidget {
  const _BookingBar({required this.controller});
  final ProviderDetailController controller;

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
          child: Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: controller.onBookAppointment,
                  style: FilledButton.styleFrom(
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(TranslationKeys.bookAppointment.tr),
                ),
              ),
              const SizedBox(width: 12),
              IconButton.filledTonal(
                onPressed: controller.onBookAppointment,
                iconSize: 24,
                style: IconButton.styleFrom(
                  minimumSize: const Size(56, 56),
                ),
                icon: const Icon(Icons.chat_bubble_outline_rounded),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
