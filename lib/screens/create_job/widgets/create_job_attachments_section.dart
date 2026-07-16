import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/create_job_models.dart';

/// Attachment upload section for create job.
class CreateJobAttachmentsSection extends StatelessWidget {
  const CreateJobAttachmentsSection({
    super.key,
    required this.attachments,
    required this.onUpload,
    required this.onReplace,
    required this.onDelete,
  });

  final List<JobAttachmentState> attachments;
  final void Function(int index) onUpload;
  final void Function(int index) onReplace;
  final void Function(int index) onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(attachments.length, (index) {
        final doc = attachments[index];
        return Padding(
          padding:
              EdgeInsets.only(bottom: index < attachments.length - 1 ? 12 : 0),
          child: _AttachmentCard(
            attachment: doc,
            onUpload: () => onUpload(index),
            onReplace: () => onReplace(index),
            onDelete: () => onDelete(index),
          ),
        );
      }),
    );
  }
}

class _AttachmentCard extends StatelessWidget {
  const _AttachmentCard({
    required this.attachment,
    required this.onUpload,
    required this.onReplace,
    required this.onDelete,
  });

  final JobAttachmentState attachment;
  final VoidCallback onUpload;
  final VoidCallback onReplace;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(attachment.icon, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        attachment.label,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        attachment.hasFile
                            ? attachment.fileName!
                            : 'No file uploaded',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: attachment.hasFile
                                  ? AppColors.primary
                                  : AppColors.textGrey,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                if (!attachment.hasFile)
                  Expanded(
                    child: _btn('Upload', Icons.upload_file_outlined, onUpload,
                        primary: true),
                  )
                else ...[
                  Expanded(
                    child: _btn(
                        'Replace', Icons.swap_horiz_rounded, onReplace),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _btn(
                      'Delete',
                      Icons.delete_outline_rounded,
                      onDelete,
                      destructive: true,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _btn(String label, IconData icon, VoidCallback onTap,
      {bool primary = false, bool destructive = false}) {
    final color = destructive ? AppColors.error : AppColors.primary;
    return Material(
      color: primary
          ? AppColors.primary.withValues(alpha: 0.1)
          : AppColors.surfaceLight,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: destructive ? AppColors.error : AppColors.textDark,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
