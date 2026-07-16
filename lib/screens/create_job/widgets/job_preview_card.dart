import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/widgets/status_badge.dart';
import '../../dashboard/data/dashboard_models.dart';

/// Live preview card for the job being created.
class JobPreviewCard extends StatelessWidget {
  const JobPreviewCard({
    super.key,
    required this.jobTitle,
    required this.location,
    required this.employmentType,
    required this.salary,
    required this.experience,
    required this.deadline,
    required this.skills,
    this.isDraft = false,
  });

  final String jobTitle;
  final String location;
  final String employmentType;
  final String salary;
  final String experience;
  final String deadline;
  final Set<String> skills;
  final bool isDraft;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryDark.withValues(alpha: 0.04),
            AppColors.primary.withValues(alpha: 0.06),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    jobTitle.isEmpty ? 'Job Title Preview' : jobTitle,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                StatusBadge.job(isDraft ? JobStatus.draft : JobStatus.open),
              ],
            ),
            const SizedBox(height: 14),
            _row(Icons.location_on_outlined, location.isEmpty ? 'Location' : location),
            const SizedBox(height: 6),
            _row(Icons.schedule_outlined, employmentType.isEmpty ? 'Employment Type' : employmentType),
            const SizedBox(height: 6),
            _row(Icons.payments_outlined, salary.isEmpty ? 'Salary range' : salary),
            const SizedBox(height: 6),
            _row(Icons.badge_outlined, experience.isEmpty ? 'Experience' : experience),
            const SizedBox(height: 6),
            _row(Icons.event_outlined, deadline.isEmpty ? 'Deadline' : deadline),
            if (skills.isNotEmpty) ...[
              const SizedBox(height: 14),
              Text(
                'Required Skills',
                style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: skills.take(6).map((skill) {
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      skill,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _row(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textGrey),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textDark,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
