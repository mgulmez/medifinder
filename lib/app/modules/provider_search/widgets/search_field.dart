import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../localization/translation_keys.dart';

/// Arama kutusu. Sağ tarafa opsiyonel bir "filtre" (tune) butonu koyuyorum;
/// liste ekranında bu buton filtre sayfasını açıyor. Yeniden kullanılabilir
/// olsun diye text değişimini ve filtre aksiyonunu callback ile dışarı veriyorum.
class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    required this.onChanged,
    this.onFilterTap,
    this.hintText,
  });

  final ValueChanged<String> onChanged;
  final VoidCallback? onFilterTap;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: onChanged,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: hintText ?? TranslationKeys.searchHint.tr,
              prefixIcon: const Icon(Icons.search_rounded),
            ),
          ),
        ),
        if (onFilterTap != null) ...[
          const SizedBox(width: 12),
          _FilterButton(onTap: onFilterTap!),
        ],
      ],
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: cs.outlineVariant),
          ),
          child: Icon(Icons.tune_rounded, color: cs.onSurfaceVariant),
        ),
      ),
    );
  }
}
