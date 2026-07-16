import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/applicants_data.dart';

class ApplicantsAppBar extends StatelessWidget {
  const ApplicantsAppBar({
    super.key,
    required this.jobTitle,
    this.onBack,
    this.onNotifications,
    this.onProfile,
  });

  final String jobTitle;
  final VoidCallback? onBack;
  final VoidCallback? onNotifications;
  final VoidCallback? onProfile;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 12, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_rounded),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  ApplicantsData.screenTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  jobTitle,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onNotifications,
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Badge(
              smallSize: 8,
              backgroundColor: AppColors.error,
              child: Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onProfile,
            child: const CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primary,
              child: Text(
                '5R',
                style: TextStyle(
                  color: AppColors.onPrimary,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
