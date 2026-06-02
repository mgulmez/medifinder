import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../localization/translation_keys.dart';

/// Hata/offline durumunda gösterilen ortak görünüm. [onRetry] verildiğinde
/// "Tekrar Dene" butonu çıkar; bu sayede liste ve detay ekranı aynı widget'ı
/// kullanabiliyor.
class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    this.title,
    this.message,
    this.onRetry,
  });

  final String? title;
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off_rounded, size: 64, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text(
              title ?? TranslationKeys.somethingWentWrong.tr,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message ?? TranslationKeys.offlineMessage.tr,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(TranslationKeys.retry.tr),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
