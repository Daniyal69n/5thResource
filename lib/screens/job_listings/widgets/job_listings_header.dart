import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/job_listing_data.dart';

/// Page header with title and subtitle.
class JobListingsHeader extends StatelessWidget {
  const JobListingsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            JobListingData.headerTitle,
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            JobListingData.headerSubtitle,
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
