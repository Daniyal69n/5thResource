import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/dashboard_models.dart';
import 'dashboard_card.dart';
import 'status_badge.dart';

/// Horizontal applicant preview card.
class ApplicantCard extends StatelessWidget {
  const ApplicantCard({
    super.key,
    required this.applicant,
    this.onViewProfile,
  });

  final ApplicantPreview applicant;
  final VoidCallback? onViewProfile;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DashboardCard(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: 260,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: applicant.avatarColor.withValues(alpha: 0.15),
                  child: Text(
                    applicant.initials,
                    style: textTheme.bodyMedium?.copyWith(
                      color: applicant.avatarColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        applicant.name,
                        style: textTheme.titleMedium?.copyWith(fontSize: 15),
                      ),
                      Text(
                        applicant.position,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _info(Icons.work_history_outlined, applicant.experience),
                const SizedBox(width: 12),
                _info(
                  Icons.auto_awesome_outlined,
                  '${applicant.matchScore}% Match',
                  color: AppColors.success,
                ),
              ],
            ),
            const SizedBox(height: 12),
            StatusBadge.applicant(applicant.status),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: onViewProfile,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
                child: const Text('View Profile'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _info(IconData icon, String label, {Color? color}) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 14, color: color ?? AppColors.textGrey),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: color ?? AppColors.textGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
