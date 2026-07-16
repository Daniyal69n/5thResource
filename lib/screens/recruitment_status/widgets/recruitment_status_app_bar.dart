import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/recruitment_status_data.dart';

class RecruitmentStatusAppBar extends StatelessWidget {
  const RecruitmentStatusAppBar({
    super.key,
    required this.subtitle,
    required this.onBack,
    required this.onNotifications,
    required this.onSearch,
    required this.onMore,
  });

  final String subtitle;
  final VoidCallback onBack;
  final VoidCallback onNotifications;
  final VoidCallback onSearch;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 12, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_rounded),
            color: AppColors.textDark,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  RecruitmentStatusData.screenTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  subtitle,
                  style: textTheme.bodySmall?.copyWith(color: AppColors.textGrey),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onNotifications,
            icon: Badge(
              smallSize: 8,
              child: const Icon(Icons.notifications_outlined),
            ),
            color: AppColors.textDark,
          ),
          IconButton(
            onPressed: onSearch,
            icon: const Icon(Icons.search_rounded),
            color: AppColors.textDark,
          ),
          IconButton(
            onPressed: onMore,
            icon: const Icon(Icons.more_vert_rounded),
            color: AppColors.textDark,
          ),
        ],
      ),
    );
  }
}
