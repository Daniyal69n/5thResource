import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/create_job_data.dart';

/// App bar for the create job screen.
class CreateJobAppBar extends StatelessWidget {
  const CreateJobAppBar({
    super.key,
    required this.onBack,
    required this.onSaveDraft,
    required this.onSave,
    this.isSaving = false,
  });

  final VoidCallback onBack;
  final VoidCallback onSaveDraft;
  final VoidCallback onSave;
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
              CreateJobData.screenTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
            ),
          ),
          TextButton(
            onPressed: isSaving ? null : onSaveDraft,
            child: Text(CreateJobData.draftAction),
          ),
          IconButton(
            onPressed: isSaving ? null : onSave,
            icon: isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.save_outlined),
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
