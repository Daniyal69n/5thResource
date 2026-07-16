import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

enum ImagePickerTarget { logo, cover }

enum ImagePickerResult { takePhoto, chooseGallery, remove, cancel }

/// Modern bottom sheet for logo/cover image upload options.
abstract final class ImagePickerBottomSheet {
  static Future<ImagePickerResult?> show(
    BuildContext context, {
    required ImagePickerTarget target,
    bool hasCurrentImage = true,
  }) {
    final title = target == ImagePickerTarget.logo
        ? 'Update Company Logo'
        : 'Update Cover Image';

    return showModalBottomSheet<ImagePickerResult>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return DecoratedBox(
          decoration: const BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.borderLight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                  ),
                  const SizedBox(height: 20),
                  _SheetOption(
                    icon: Icons.photo_camera_outlined,
                    label: 'Take Photo',
                    onTap: () => Navigator.pop(
                      context,
                      ImagePickerResult.takePhoto,
                    ),
                  ),
                  _SheetOption(
                    icon: Icons.photo_library_outlined,
                    label: 'Choose from Gallery',
                    onTap: () => Navigator.pop(
                      context,
                      ImagePickerResult.chooseGallery,
                    ),
                  ),
                  if (hasCurrentImage)
                    _SheetOption(
                      icon: Icons.delete_outline_rounded,
                      label: 'Remove Current Image',
                      isDestructive: true,
                      onTap: () => Navigator.pop(
                        context,
                        ImagePickerResult.remove,
                      ),
                    ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(
                        context,
                        ImagePickerResult.cancel,
                      ),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SheetOption extends StatelessWidget {
  const _SheetOption({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.error : AppColors.textDark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: isDestructive
            ? AppColors.error.withValues(alpha: 0.06)
            : AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 14),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
