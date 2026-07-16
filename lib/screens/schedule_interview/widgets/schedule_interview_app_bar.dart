import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_data.dart';

class ScheduleInterviewAppBar extends StatelessWidget {
  const ScheduleInterviewAppBar({
    super.key,
    required this.onBack,
    required this.onNotifications,
    required this.onMore,
  });

  final VoidCallback onBack;
  final VoidCallback onNotifications;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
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
            child: Text(
              ScheduleInterviewData.screenTitle,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
            ),
          ),
          IconButton(
            onPressed: onNotifications,
            icon: const Badge(
              smallSize: 8,
              child: Icon(Icons.notifications_outlined),
            ),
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
