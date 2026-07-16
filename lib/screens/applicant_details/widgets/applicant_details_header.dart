import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/widgets/status_badge.dart';
import '../data/applicant_details_models.dart';

class ApplicantDetailsHeader extends StatelessWidget {
  const ApplicantDetailsHeader({super.key, required this.applicant});

  final ApplicantDetailsViewModel applicant;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppColors.profileBannerGradient,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 22,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Hero(
                tag: 'applicant-avatar-${applicant.id}',
                child: CircleAvatar(
                  radius: 44,
                  backgroundColor: AppColors.onPrimary.withValues(alpha: 0.2),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: AppColors.onPrimary,
                    child: Text(
                      applicant.initials,
                      style: TextStyle(
                        color: applicant.avatarColor,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                applicant.name,
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.onPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                applicant.position,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.onPrimary.withValues(alpha: 0.9),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _metaRow(Icons.business_outlined, applicant.company),
              _metaRow(Icons.location_on_outlined, applicant.location),
              _metaRow(Icons.schedule_outlined, applicant.experience),
              _metaRow(Icons.payments_outlined, applicant.expectedSalary),
              _metaRow(Icons.event_available_outlined, applicant.availability),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.onPrimary.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Overall Match ${applicant.matchScore}%',
                      style: const TextStyle(
                        color: AppColors.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  StatusBadge.applicant(applicant.status),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _metaRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: AppColors.onPrimary.withValues(alpha: 0.8)),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: AppColors.onPrimary.withValues(alpha: 0.9),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
