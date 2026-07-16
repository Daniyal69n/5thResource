import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/edit_job_data.dart';

/// App bar for edit job screen.
class EditJobAppBar extends StatelessWidget {
  const EditJobAppBar({
    super.key,
    required this.onBack,
    required this.onPreview,
    required this.onMore,
    this.isSaving = false,
  });

  final VoidCallback onBack;
  final VoidCallback onPreview;
  final VoidCallback onMore;
  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 8, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: isSaving ? null : onBack,
            icon: const Icon(Icons.arrow_back_rounded),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          Expanded(
            child: Text(
              EditJobData.screenTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          IconButton(
            onPressed: isSaving ? null : onPreview,
            icon: const Icon(Icons.visibility_outlined),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          IconButton(
            onPressed: isSaving ? null : onMore,
            icon: const Icon(Icons.more_vert_rounded),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
