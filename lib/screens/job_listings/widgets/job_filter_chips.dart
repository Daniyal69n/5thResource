import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/job_listing_data.dart';
import '../data/job_listing_models.dart';

/// Horizontally scrollable filter chips for job listings.
class JobFilterChips extends StatelessWidget {
  const JobFilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final JobListFilter selected;
  final ValueChanged<JobListFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        itemCount: JobListingData.filterOptions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = JobListingData.filterOptions[index];
          final isSelected = selected == filter;

          return FilterChip(
            label: Text(filter.label),
            selected: isSelected,
            showCheckmark: false,
            onSelected: (_) => onSelected(filter),
            selectedColor: AppColors.primary.withValues(alpha: 0.14),
            backgroundColor: AppColors.surfaceLight,
            side: BorderSide(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.4)
                  : AppColors.borderLight,
            ),
            labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected ? AppColors.primary : AppColors.textDark,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4),
          );
        },
      ),
    );
  }
}
