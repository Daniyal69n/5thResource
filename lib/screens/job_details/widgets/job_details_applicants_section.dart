import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/gradient_button.dart';
import '../data/job_details_data.dart';
import '../data/job_details_models.dart';

/// Horizontal scroll of top applicant preview cards.
class JobDetailsApplicantsSection extends StatelessWidget {
  const JobDetailsApplicantsSection({
    super.key,
    required this.applicants,
    required this.onViewProfile,
    required this.onShareJob,
  });

  final List<TopApplicantDetail> applicants;
  final void Function(TopApplicantDetail applicant) onViewProfile;
  final VoidCallback onShareJob;

  @override
  Widget build(BuildContext context) {
    if (applicants.isEmpty) {
      return _EmptyApplicants(onShareJob: onShareJob);
    }

    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: applicants.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final a = applicants[i];
          return _ApplicantCard(
            applicant: a,
            onViewProfile: () => onViewProfile(a),
          );
        },
      ),
    );
  }
}

class _ApplicantCard extends StatelessWidget {
  const _ApplicantCard({
    required this.applicant,
    required this.onViewProfile,
  });

  final TopApplicantDetail applicant;
  final VoidCallback onViewProfile;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: applicant.avatarColor.withValues(alpha: 0.15),
                child: Text(
                  applicant.initials,
                  style: TextStyle(
                    color: applicant.avatarColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${applicant.matchScore}% Match',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            applicant.name,
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(applicant.experience, style: textTheme.bodySmall),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              applicant.status,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 11,
              ),
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onViewProfile,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(36),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: const BorderSide(color: AppColors.primary),
              ),
              child: const Text('View Profile'),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyApplicants extends StatelessWidget {
  const _EmptyApplicants({required this.onShareJob});

  final VoidCallback onShareJob;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.people_outline_rounded,
                size: 40,
                color: AppColors.primary.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              JobDetailsData.emptyApplicantsTitle,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              JobDetailsData.emptyApplicantsSubtitle,
              textAlign: TextAlign.center,
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 20),
            GradientButton(
              label: JobDetailsData.shareJobLabel,
              height: 48,
              onPressed: onShareJob,
            ),
          ],
        ),
      ),
    );
  }
}
