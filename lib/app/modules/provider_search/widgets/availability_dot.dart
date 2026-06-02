import 'package:flutter/material.dart';

import '../../../core/values/app_colors.dart';

/// Avatarın köşesindeki müsaitlik göstergesi: yeşil = müsait, gri = değil.
/// Null gelirse hiç çizmiyorum (eksik veri yönetimi).
class AvailabilityDot extends StatelessWidget {
  const AvailabilityDot({super.key, required this.isAvailable, this.size = 14});

  final bool? isAvailable;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (isAvailable == null) return const SizedBox.shrink();
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isAvailable! ? AppColors.success : AppColors.outline,
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).colorScheme.surface, width: 2),
      ),
    );
  }
}
