import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/job_listing_models.dart';

/// Bottom sheet for job listing actions.
abstract final class JobOptionsBottomSheet {
  static Future<JobListingAction?> show(
    BuildContext context, {
    required String jobTitle,
  }) {
    const actions = [
      JobListingAction.viewDetails,
      JobListingAction.edit,
      JobListingAction.duplicate,
      JobListingAction.close,
      JobListingAction.delete,
    ];

    return showModalBottomSheet<JobListingAction>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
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
                    jobTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Choose an action',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 20),
                  ...actions.map(
                    (action) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _SheetOption(
                        action: action,
                        onTap: () => Navigator.pop(context, action),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.pop(context, JobListingAction.cancel),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        side: const BorderSide(color: AppColors.borderLight),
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

class _SheetOption extends StatelessWidget {
  const _SheetOption({required this.action, required this.onTap});

  final JobListingAction action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color =
        action.isDestructive ? AppColors.error : AppColors.textDark;

    return Material(
      color: action.isDestructive
          ? AppColors.error.withValues(alpha: 0.06)
          : AppColors.backgroundLight,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(action.icon, color: color),
              const SizedBox(width: 14),
              Text(
                action.label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
