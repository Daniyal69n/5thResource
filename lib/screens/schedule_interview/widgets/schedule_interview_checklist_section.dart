import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_models.dart';

class ScheduleInterviewChecklistSection extends StatelessWidget {
  const ScheduleInterviewChecklistSection({
    super.key,
    required this.items,
    required this.onToggle,
  });

  final List<ScheduleChecklistItem> items;
  final void Function(String id, bool checked) onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Material(
            color: AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(14),
            child: CheckboxListTile(
              value: item.checked,
              onChanged: (v) => onToggle(item.id, v ?? false),
              title: Text(
                item.label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              activeColor: AppColors.primary,
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            ),
          ),
        );
      }).toList(),
    );
  }
}
