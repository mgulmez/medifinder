import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/extensions/model_extensions.dart';
import '../../../core/extensions/string_extensions.dart';
import '../../../data/models/provider_model.dart';
import '../../../data/models/provider_type.dart';
import '../../../localization/translation_keys.dart';
import 'provider_avatar.dart';
import 'provider_type_badge.dart';
import 'rating_stars.dart';

/// Liste ekranındaki sağlayıcı kartı. Tasarımdaki yerleşimi birebir taşıyorum:
/// avatar + müsaitlik noktası, isim, branş, şehir, yer imi, puan satırı ve
/// "Randevu Al" / "Sonraki: Salı" butonu. Eksik alanlar zarifçe gizleniyor.
class ProviderCard extends StatelessWidget {
  const ProviderCard({super.key, required this.provider, this.onTap});

  final ProviderModel provider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProviderAvatar(
                    imageUrl: provider.avatarUrl,
                    name: provider.name,
                    isAvailable: provider.isAvailable,
                    size: 72,
                    // Hekim dışı kurumlarda baş harf yerine tür ikonu daha anlaşılır.
                    fallbackIcon: provider.type == ProviderType.doctor
                        ? null
                        : provider.type.icon,
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: _info(theme, cs)),
                  // Yer imi: bu demoda görsel.
                  Icon(Icons.bookmark_border_rounded, color: cs.outline),
                ],
              ),
              const SizedBox(height: 16),
              Divider(height: 1, color: cs.outlineVariant),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RatingStars(
                    rating: provider.rating,
                    reviewCount: provider.reviewCount,
                  ),
                  _actionButton(context),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _info(ThemeData theme, ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProviderTypeBadge(type: provider.type),
        const SizedBox(height: 6),
        Text(
          provider.displayName,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 2),
        if (provider.specialty != null)
          Text(
            provider.specialtyLabel,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: cs.primary, fontWeight: FontWeight.w500),
          ),
        // Şehir yoksa bu satırı hiç göstermiyorum.
        if (provider.city.isNotBlank) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 16, color: cs.onSurfaceVariant),
              const SizedBox(width: 2),
              Flexible(
                child: Text(
                  provider.city!,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: cs.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  /// Müsaitse "Randevu Al", değilse ve gün biliniyorsa "Sonraki: gün".
  Widget _actionButton(BuildContext context) {
    final available = provider.isAvailable ?? true;
    if (!available && provider.nextAvailableDay != null) {
      return OutlinedButton(
        onPressed: onTap,
        child: Text(
          TranslationKeys.nextAvail.trParams({'day': provider.nextAvailableDay!}),
        ),
      );
    }
    return FilledButton(
      onPressed: onTap,
      child: Text(TranslationKeys.bookNow.tr),
    );
  }
}
