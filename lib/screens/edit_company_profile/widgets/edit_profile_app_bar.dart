import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/edit_profile_data.dart';

/// App bar for the edit company profile screen.
class EditProfileAppBar extends StatelessWidget {
  const EditProfileAppBar({
    super.key,
    required this.onBack,
    required this.onPreview,
    required this.onSave,
    this.isSaving = false,
  });

  final VoidCallback onBack;
  final VoidCallback onPreview;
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
              EditProfileData.screenTitle,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
            ),
          ),
          TextButton(
            onPressed: isSaving ? null : onPreview,
            child: Text(EditProfileData.previewAction),
          ),
          const SizedBox(width: 2),
          FilledButton(
            onPressed: isSaving ? null : onSave,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              minimumSize: const Size(0, 40),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: isSaving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.onPrimary,
                    ),
                  )
                : Text(EditProfileData.saveAction),
          ),
        ],
      ),
    );
  }
}
