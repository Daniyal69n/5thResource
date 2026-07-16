import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/create_job_data.dart';

/// Page header for create job screen.
class CreateJobHeader extends StatelessWidget {
  const CreateJobHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            CreateJobData.headerTitle,
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            CreateJobData.headerSubtitle,
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
