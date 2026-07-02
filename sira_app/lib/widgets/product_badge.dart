import 'package:flutter/material.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';

class ProductBadge extends StatelessWidget {
  final Product product;

  const ProductBadge({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final badge = _resolveBadge();
    if (badge == null) return const SizedBox.shrink();

    return Positioned(
      top: 8,
      left: 8,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: badge.color,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(color: badge.color.withValues(alpha: 0.35), blurRadius: 6, offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(badge.icon, size: 12, color: Colors.white),
            const SizedBox(width: 4),
            Text(badge.label, style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  _BadgeInfo? _resolveBadge() {
    if (product.stock < 20) {
      return _BadgeInfo(
        label: 'Stock limité',
        color: AppTheme.error,
        icon: Icons.warning_amber_rounded,
      );
    }
    if (product.note >= 4.5) {
      return _BadgeInfo(
        label: 'Populaire',
        color: AppTheme.royalBlue,
        icon: Icons.trending_up,
      );
    }
    if (product.bio) {
      return _BadgeInfo(
        label: 'Bio',
        color: AppTheme.gold,
        icon: Icons.eco,
      );
    }
    return null;
  }
}

class _BadgeInfo {
  final String label;
  final Color color;
  final IconData icon;
  const _BadgeInfo({required this.label, required this.color, required this.icon});
}
