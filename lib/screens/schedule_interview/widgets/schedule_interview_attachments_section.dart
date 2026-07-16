import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_models.dart';

class ScheduleInterviewAttachmentsSection extends StatelessWidget {
  const ScheduleInterviewAttachmentsSection({
    super.key,
    required this.attachments,
    required this.onUpload,
    required this.onPreview,
    required this.onReplace,
    required this.onDelete,
  });

  final List<InterviewAttachment> attachments;
  final VoidCallback onUpload;
  final ValueChanged<InterviewAttachment> onPreview;
  final ValueChanged<InterviewAttachment> onReplace;
  final ValueChanged<InterviewAttachment> onDelete;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        OutlinedButton.icon(
          onPressed: onUpload,
          icon: const Icon(Icons.upload_file_outlined, size: 18),
          label: const Text('Upload Documents'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ...attachments.map((file) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(file.icon, color: AppColors.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            file.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${file.typeLabel} • ${file.sizeLabel}',
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () => onPreview(file),
                      child: const Text('Preview'),
                    ),
                    IconButton(
                      onPressed: () => onReplace(file),
                      icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                      tooltip: 'Replace',
                    ),
                    IconButton(
                      onPressed: () => onDelete(file),
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      color: AppColors.error,
                      tooltip: 'Delete',
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
