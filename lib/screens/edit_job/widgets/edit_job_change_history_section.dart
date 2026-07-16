import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/edit_job_models.dart';

/// Change history timeline for edit job screen.
class EditJobChangeHistorySection extends StatelessWidget {
  const EditJobChangeHistorySection({super.key, required this.entries});

  final List<ChangeHistoryEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(entries.length, (index) {
        final entry = entries[index];
        final isLast = index == entries.length - 1;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: entry.color.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(entry.icon, size: 16, color: entry.color),
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: 36,
                    color: AppColors.borderLight,
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.change,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${entry.when} • ${entry.actor}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
