import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/dashboard_models.dart';

/// Colored status pill for jobs and applicants.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
  });

  factory StatusBadge.job(JobStatus status) {
    return switch (status) {
      JobStatus.open => const StatusBadge(
          label: 'OPEN',
          color: AppColors.success,
        ),
      JobStatus.closed => const StatusBadge(
          label: 'CLOSED',
          color: AppColors.textGrey,
        ),
      JobStatus.draft => const StatusBadge(
          label: 'DRAFT',
          color: AppColors.warning,
        ),
    };
  }

  factory StatusBadge.applicant(ApplicantStatus status) {
    return switch (status) {
      ApplicantStatus.reviewed => const StatusBadge(
          label: 'Reviewed',
          color: AppColors.info,
        ),
      ApplicantStatus.shortlisted => const StatusBadge(
          label: 'Shortlisted',
          color: AppColors.primary,
        ),
      ApplicantStatus.interviewScheduled => const StatusBadge(
          label: 'Interview Scheduled',
          color: AppColors.accentOrange,
        ),
      ApplicantStatus.rejected => const StatusBadge(
          label: 'Rejected',
          color: AppColors.error,
        ),
      ApplicantStatus.hired => const StatusBadge(
          label: 'Hired',
          color: AppColors.success,
        ),
    };
  }

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
      ),
    );
  }
}
