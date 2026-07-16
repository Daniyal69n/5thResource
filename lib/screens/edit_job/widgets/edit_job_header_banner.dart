import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/data/dashboard_models.dart';
import '../../dashboard/widgets/status_badge.dart';
import '../data/edit_job_data.dart';

/// Information banner for edit job screen.
class EditJobHeaderBanner extends StatelessWidget {
  const EditJobHeaderBanner({
    super.key,
    required this.lastUpdated,
    required this.status,
  });

  final DateTime lastUpdated;
  final JobStatus status;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primaryDark.withValues(alpha: 0.92),
              AppColors.primary.withValues(alpha: 0.88),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.28),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      EditJobData.headerTitle,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.onPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  StatusBadge.job(status),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                EditJobData.headerSubtitle,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.onPrimary.withValues(alpha: 0.85),
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(
                    Icons.update_rounded,
                    size: 16,
                    color: AppColors.onPrimary.withValues(alpha: 0.8),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Last Updated: ${EditJobData.lastUpdatedLabel(lastUpdated)}',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.onPrimary.withValues(alpha: 0.9),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
