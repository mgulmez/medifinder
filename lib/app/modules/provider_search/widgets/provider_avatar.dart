import 'package:flutter/material.dart';

import '../../../core/extensions/string_extensions.dart';
import 'availability_dot.dart';

/// Sağlayıcı görseli. Network görseli yüklenmezse ya da URL eksikse
/// isim baş harfine düşen bir fallback gösteriyorum; kırık görsel ikonu
/// görmek istemiyorum. Müsaitlik noktasını da opsiyonel olarak bindiriyorum.
class ProviderAvatar extends StatelessWidget {
  const ProviderAvatar({
    super.key,
    required this.imageUrl,
    required this.name,
    this.size = 72,
    this.radius = 999, // varsayılan: tam yuvarlak
    this.isAvailable,
    this.fallbackIcon,
  });

  final String? imageUrl;
  final String? name;
  final double size;
  final double radius;
  final bool? isAvailable;

  /// Görsel yoksa/yüklenemezse isim baş harfi yerine bu ikon gösterilir.
  /// Kurumsal sağlayıcılarda (klinik/hastane...) tür ikonu daha anlamlı.
  final IconData? fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: borderRadius,
          child: SizedBox(
            width: size,
            height: size,
            child: _buildImage(context),
          ),
        ),
        if (isAvailable != null)
          Positioned(
            right: 0,
            bottom: 0,
            child: AvailabilityDot(isAvailable: isAvailable, size: size * 0.22),
          ),
      ],
    );
  }

  Widget _buildImage(BuildContext context) {
    final url = imageUrl;
    if (url == null || url.isEmpty) return _fallback(context);
  
    return Image.network(
      url,
      fit: BoxFit.fitHeight,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return _placeholder(context);
      },
      errorBuilder: (context, _, _) => _fallback(context),
    );
  }

  Widget _placeholder(BuildContext context) => ColoredBox(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      );

  /// İsim baş harfini (ya da kurumlar için tür ikonunu) gösteren yedek avatar.
  Widget _fallback(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    if (fallbackIcon != null) {
      return Container(
        color: cs.primaryContainer,
        alignment: Alignment.center,
        child: Icon(fallbackIcon, color: cs.onPrimaryContainer, size: size * 0.42),
      );
    }
    final initial = name.isNullOrBlank
        ? '?'
        : name!.trim().characters.first.toUpperCase();
    return Container(
      color: cs.primaryContainer,
      alignment: Alignment.center,
      child: Text(
        initial,
        style: theme.textTheme.titleLarge?.copyWith(
          color: cs.onPrimaryContainer,
          fontSize: size * 0.4,
        ),
      ),
    );
  }
}
