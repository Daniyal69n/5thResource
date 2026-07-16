import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/applicants_data.dart';

class ApplicantsExportFab extends StatelessWidget {
  const ApplicantsExportFab({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: FloatingActionButton.extended(
        onPressed: onPressed,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        elevation: 6,
        icon: const Icon(Icons.download_rounded),
        label: Text(
          ApplicantsData.exportLabel,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
