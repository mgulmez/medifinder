import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/location.dart';
import '../../../localization/translation_keys.dart';

/// Ülke seçici buton. Basınca alttan bir seçim sayfası (bottom sheet) açıyorum.
/// Seçilen ülkeyi callback ile dışarı veriyorum; "Tümü" seçeneği null gönderir.
class CountrySelectorButton extends StatelessWidget {
  const CountrySelectorButton({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final Country? selected;
  final ValueChanged<Country?> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Material(
      color: cs.surface,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: () => _openPicker(context),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: cs.outlineVariant),
          ),
          child: Row(
            children: [
              if (selected != null) ...[
                Text(selected!.flag, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  selected?.name ?? _allLabel(),
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              Icon(Icons.expand_more_rounded, color: cs.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }

  String _allLabel() => '${TranslationKeys.country.tr} · ${TranslationKeys.viewAll.tr}';

  void _openPicker(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // "Tümü" — ülke filtresini kaldırır.
              ListTile(
                leading: const Icon(Icons.public_rounded),
                title: Text(_allLabel()),
                trailing: selected == null ? const Icon(Icons.check_rounded) : null,
                onTap: () {
                  onChanged(null);
                  Navigator.of(sheetContext).pop();
                },
              ),
              const Divider(height: 1),
              for (final country in kCountries)
                ListTile(
                  leading: Text(country.flag, style: const TextStyle(fontSize: 22)),
                  title: Text(country.name),
                  trailing: selected?.code == country.code
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () {
                    onChanged(country);
                    Navigator.of(sheetContext).pop();
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
