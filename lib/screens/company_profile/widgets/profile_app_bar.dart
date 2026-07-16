import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/company_profile_data.dart';

/// Company profile app bar with back, edit, and notifications.
class ProfileAppBar extends StatelessWidget {
  const ProfileAppBar({
    super.key,
    this.onBack,
    this.onEdit,
    this.onNotifications,
  });

  final VoidCallback? onBack;
  final VoidCallback? onEdit;
  final VoidCallback? onNotifications;

  @override
  Widget build(BuildContext context) {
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
            child: Text(
              CompanyProfileData.screenTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
            ),
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit_outlined),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: onNotifications,
            icon: Badge(
              smallSize: 8,
              backgroundColor: AppColors.error,
              child: const Icon(Icons.notifications_outlined),
            ),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
