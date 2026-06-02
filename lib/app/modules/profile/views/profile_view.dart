import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/theme_service.dart';
import '../../../localization/localization_service.dart';
import '../../../localization/translation_keys.dart';

/// Profil / Ayarlar ekranı. Görünüm (açık/koyu/sistem teması) ve dil
/// tercihleri buradan yönetilir.
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Sekme olarak gösterildiği için geri tuşu yok.
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(TranslationKeys.profile.tr),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            _SettingsSection(
              title: TranslationKeys.appearance.tr,
              child: Obx(() {
                final mode = ThemeService.mode.value;
                return Column(
                  children: [
                    _SettingsTile(
                      icon: Icons.brightness_auto_rounded,
                      label: TranslationKeys.themeSystem.tr,
                      selected: mode == ThemeMode.system,
                      onTap: () => ThemeService.setMode(ThemeMode.system),
                    ),
                    _SettingsTile(
                      icon: Icons.light_mode_rounded,
                      label: TranslationKeys.themeLight.tr,
                      selected: mode == ThemeMode.light,
                      onTap: () => ThemeService.setMode(ThemeMode.light),
                    ),
                    _SettingsTile(
                      icon: Icons.dark_mode_rounded,
                      label: TranslationKeys.themeDark.tr,
                      selected: mode == ThemeMode.dark,
                      onTap: () => ThemeService.setMode(ThemeMode.dark),
                      isLast: true,
                    ),
                  ],
                );
              }),
            ),
            const SizedBox(height: 24),
            _SettingsSection(
              title: TranslationKeys.language.tr,
              child: Obx(() {
                final current = LocalizationService.current.value;
                final locales = LocalizationService.locales;
                return Column(
                  children: [
                    for (var i = 0; i < locales.length; i++)
                      _SettingsTile(
                        icon: Icons.translate_rounded,
                        label: _languageName(locales[i]),
                        selected:
                            current.languageCode == locales[i].languageCode,
                        onTap: () =>
                            LocalizationService.changeLocale(locales[i]),
                        isLast: i == locales.length - 1,
                      ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  /// Dilleri kendi adlarıyla gösteriyorum (çeviriye bağlı kalmasın diye).
  String _languageName(Locale locale) {
    switch (locale.languageCode) {
      case 'tr':
        return 'Türkçe';
      case 'en':
        return 'English';
      default:
        return locale.languageCode.toUpperCase();
    }
  }
}

/// Başlıklı ayar bölümü; içeriğini kenarlıklı bir kart içinde toplar.
class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.colorScheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: child,
        ),
      ],
    );
  }
}

/// Seçilebilir tek bir ayar satırı; seçiliyse sağında onay işareti gösterir.
class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.isLast = false,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        ListTile(
          leading: Icon(
            icon,
            color: selected
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurfaceVariant,
          ),
          title: Text(label),
          trailing: selected
              ? Icon(Icons.check_rounded, color: theme.colorScheme.primary)
              : null,
          onTap: onTap,
        ),
        if (!isLast)
          Divider(height: 1, color: theme.colorScheme.outlineVariant),
      ],
    );
  }
}
