import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/gradient_button.dart';
import '../data/job_listing_data.dart';

/// Empty state when no job postings exist or match filters.
class JobEmptyState extends StatelessWidget {
  const JobEmptyState({
    super.key,
    required this.onCreateJob,
    this.isFiltered = false,
  });

  final VoidCallback onCreateJob;
  final bool isFiltered;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isFiltered
                  ? Icons.search_off_rounded
                  : Icons.work_off_outlined,
              size: 56,
              color: AppColors.primary.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            isFiltered
                ? JobListingData.noResultsTitle
                : JobListingData.emptyTitle,
            textAlign: TextAlign.center,
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isFiltered
                ? JobListingData.noResultsSubtitle
                : JobListingData.emptySubtitle,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium,
          ),
          if (!isFiltered) ...[
            const SizedBox(height: 28),
            GradientButton(
              label: JobListingData.createJobLabel,
              onPressed: onCreateJob,
            ),
          ],
        ],
      ),
    );
  }
}
