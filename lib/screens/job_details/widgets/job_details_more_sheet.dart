import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/job_details_models.dart';

/// More menu bottom sheet for job details screen.
abstract final class JobDetailsMoreSheet {
  static Future<JobDetailsMenuAction?> show(BuildContext context) {
    const actions = [
      JobDetailsMenuAction.edit,
      JobDetailsMenuAction.duplicate,
      JobDetailsMenuAction.share,
      JobDetailsMenuAction.close,
      JobDetailsMenuAction.archive,
      JobDetailsMenuAction.delete,
    ];

    return showModalBottomSheet<JobDetailsMenuAction>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DecoratedBox(
          decoration: const BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.borderLight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Job Actions',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 16),
                  ...actions.map(
                    (action) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Material(
                        color: action.isDestructive
                            ? AppColors.error.withValues(alpha: 0.06)
                            : AppColors.backgroundLight,
                        borderRadius: BorderRadius.circular(14),
                        child: ListTile(
                          leading: Icon(
                            action.icon,
                            color: action.isDestructive
                                ? AppColors.error
                                : AppColors.textDark,
                          ),
                          title: Text(
                            action.label,
                            style: TextStyle(
                              color: action.isDestructive
                                  ? AppColors.error
                                  : AppColors.textDark,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          onTap: () => Navigator.pop(context, action),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.pop(context, JobDetailsMenuAction.cancel),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
