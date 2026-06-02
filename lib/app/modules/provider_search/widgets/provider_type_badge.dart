import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/provider_type.dart';

/// Sağlayıcının türünü (Doktor/Klinik/Hastane/Eczane/Laboratuvar) gösteren
/// küçük, nötr tonlu bir rozet (ikon + etiket). Branş çipini birincil renkte
/// bırakıp türü daha sakin bir tonla göstererek ikisini görsel olarak
/// ayırıyorum. Hem liste kartında hem detay başlığında kullanılıyor.
class ProviderTypeBadge extends StatelessWidget {
  const ProviderTypeBadge({super.key, required this.type});

  final ProviderType type;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(type.icon, size: 14, color: cs.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            type.labelKey.tr,
            style: theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
