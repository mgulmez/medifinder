import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../localization/translation_keys.dart';

/// Sonuç bulunamadığında gösterilen ortak boş durum görünümü.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    this.icon = Icons.search_off_rounded,
    this.title,
    this.message,
  });

  final IconData icon;
  final String? title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: theme.colorScheme.outline),
            const SizedBox(height: 16),
            Text(
              title ?? TranslationKeys.noProvidersFound.tr,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message ?? TranslationKeys.noProvidersHint.tr,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
