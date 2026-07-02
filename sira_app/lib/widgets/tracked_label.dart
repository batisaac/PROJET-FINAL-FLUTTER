import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TrackedLabel extends StatelessWidget {
  final String label;
  final Color dotColor;
  final Color textColor;

  const TrackedLabel({
    super.key,
    required this.label,
    required this.dotColor,
    this.textColor = AppTheme.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 4, height: 4,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: textColor,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }
}
