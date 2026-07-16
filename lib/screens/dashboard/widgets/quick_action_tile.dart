import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/dashboard_models.dart';
import 'dashboard_card.dart';

/// Single quick action tile with ripple.
class QuickActionTile extends StatelessWidget {
  const QuickActionTile({
    super.key,
    required this.action,
    this.onTap,
  });

  final QuickAction action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DashboardCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: action.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(action.icon, color: action.color, size: 24),
          ),
          const SizedBox(height: 10),
          Text(
            action.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textDark,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
