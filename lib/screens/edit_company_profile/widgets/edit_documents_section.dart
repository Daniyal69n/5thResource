import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/edit_profile_models.dart';

/// Document upload cards with upload, replace, and delete actions.
class EditDocumentsSection extends StatelessWidget {
  const EditDocumentsSection({
    super.key,
    required this.documents,
    required this.onUpload,
    required this.onReplace,
    required this.onDelete,
  });

  final List<DocumentUploadState> documents;
  final void Function(int index) onUpload;
  final void Function(int index) onReplace;
  final void Function(int index) onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(documents.length, (index) {
        final doc = documents[index];
        return Padding(
          padding: EdgeInsets.only(bottom: index < documents.length - 1 ? 12 : 0),
          child: _DocumentCard(
            document: doc,
            onUpload: () => onUpload(index),
            onReplace: () => onReplace(index),
            onDelete: () => onDelete(index),
          ),
        );
      }),
    );
  }
}

class _DocumentCard extends StatelessWidget {
  const _DocumentCard({
    required this.document,
    required this.onUpload,
    required this.onReplace,
    required this.onDelete,
  });

  final DocumentUploadState document;
  final VoidCallback onUpload;
  final VoidCallback onReplace;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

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
                  child: Icon(
                    document.icon,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        document.label,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        document.hasFile
                            ? document.fileName!
                            : 'No file uploaded',
                        style: textTheme.bodySmall?.copyWith(
                          color: document.hasFile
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
                if (!document.hasFile)
                  Expanded(
                    child: _ActionButton(
                      label: 'Upload',
                      icon: Icons.upload_file_outlined,
                      onTap: onUpload,
                      isPrimary: true,
                    ),
                  )
                else ...[
                  Expanded(
                    child: _ActionButton(
                      label: 'Replace',
                      icon: Icons.swap_horiz_rounded,
                      onTap: onReplace,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _ActionButton(
                      label: 'Delete',
                      icon: Icons.delete_outline_rounded,
                      onTap: onDelete,
                      isDestructive: true,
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
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.isPrimary = false,
    this.isDestructive = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool isPrimary;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive
        ? AppColors.error
        : isPrimary
            ? AppColors.primary
            : AppColors.textDark;

    return Material(
      color: isPrimary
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
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
