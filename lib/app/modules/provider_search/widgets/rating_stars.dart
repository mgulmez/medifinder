import 'package:flutter/material.dart';

import '../../../core/extensions/format_extensions.dart';
import '../../../core/values/app_colors.dart';

/// Altın yıldız + puan değeri. Hem liste kartında hem detay bento'sunda
/// kullanıldığı için ayrı bir widget yaptım. Puan null ise "—" gösterir.
class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.rating,
    this.reviewCount,
    this.size = 18,
  });

  final double? rating;
  final int? reviewCount;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reviewsText = reviewCount.reviewsText;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, color: AppColors.ratingGold, size: size + 2),
        const SizedBox(width: 4),
        Text(
          rating.ratingText,
          style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        if (reviewsText.isNotEmpty) ...[
          const SizedBox(width: 4),
          Text(
            reviewsText,
            style: theme.textTheme.bodySmall
                ?.copyWith(color: theme.colorScheme.outline),
          ),
        ],
      ],
    );
  }
}
