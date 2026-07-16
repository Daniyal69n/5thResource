import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/edit_profile_data.dart';

/// Selectable expertise chips for edit profile.
class EditExpertiseSection extends StatelessWidget {
  const EditExpertiseSection({
    super.key,
    required this.selected,
    required this.onToggle,
  });

  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: EditProfileData.expertiseOptions.map((area) {
        final isSelected = selected.contains(area);
        return FilterChip(
          label: Text(area),
          selected: isSelected,
          showCheckmark: true,
          onSelected: (_) => onToggle(area),
          selectedColor: AppColors.primary.withValues(alpha: 0.14),
          checkmarkColor: AppColors.primary,
          labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isSelected ? AppColors.primary : AppColors.textDark,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
          side: BorderSide(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.4)
                : AppColors.borderLight,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        );
      }).toList(),
    );
  }
}
