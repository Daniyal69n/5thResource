import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/brand_logo.dart';
import '../data/edit_profile_data.dart';
import 'image_picker_bottom_sheet.dart';

/// Editable cover image and logo header for edit profile.
class EditProfileHeader extends StatelessWidget {
  const EditProfileHeader({
    super.key,
    required this.companyName,
    this.coverFileName,
    this.logoFileName,
    this.onCoverChanged,
    this.onLogoChanged,
  });

  final String companyName;
  final String? coverFileName;
  final String? logoFileName;
  final ValueChanged<String?>? onCoverChanged;
  final ValueChanged<String?>? onLogoChanged;

  Future<void> _pickImage(
    BuildContext context, {
    required ImagePickerTarget target,
  }) async {
    final result = await ImagePickerBottomSheet.show(context, target: target);
    if (result == null) return;

    switch (result) {
      case ImagePickerResult.takePhoto:
      case ImagePickerResult.chooseGallery:
        final fileName = target == ImagePickerTarget.logo
            ? 'logo_${DateTime.now().millisecondsSinceEpoch}.png'
            : 'cover_${DateTime.now().millisecondsSinceEpoch}.png';
        if (target == ImagePickerTarget.logo) {
          onLogoChanged?.call(fileName);
        } else {
          onCoverChanged?.call(fileName);
        }
      case ImagePickerResult.remove:
        if (target == ImagePickerTarget.logo) {
          onLogoChanged?.call(null);
        } else {
          onCoverChanged?.call(null);
        }
      case ImagePickerResult.cancel:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final hasCustomLogo = logoFileName != null && logoFileName != 'logo.png';

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
            child: SizedBox(
              height: 180,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppColors.profileBannerGradient,
                    ),
                  ),
                  if (coverFileName != null)
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primaryDark.withValues(alpha: 0.55),
                            AppColors.primary.withValues(alpha: 0.45),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.landscape_rounded,
                          size: 64,
                          color: AppColors.onPrimary.withValues(alpha: 0.35),
                        ),
                      ),
                    ),
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: _CameraButton(
                      onTap: () => _pickImage(
                        context,
                        target: ImagePickerTarget.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -44),
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Hero(
                      tag: 'company-profile-logo',
                      child: Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceLight,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryDark
                                  .withValues(alpha: 0.22),
                              blurRadius: 22,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(14),
                        child: hasCustomLogo
                            ? Icon(
                                Icons.business_rounded,
                                size: 48,
                                color: AppColors.primary.withValues(alpha: 0.7),
                              )
                            : const BrandLogo(size: 68, borderRadius: 16),
                      ),
                    ),
                    Positioned(
                      right: -2,
                      bottom: 2,
                      child: GestureDetector(
                        onTap: () => _pickImage(
                          context,
                          target: ImagePickerTarget.logo,
                        ),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.surfaceLight,
                              width: 2.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.camera_alt_rounded,
                            size: 16,
                            color: AppColors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  companyName.isEmpty
                      ? EditProfileData.defaultCompanyName
                      : companyName,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.success.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.verified_rounded,
                        size: 16,
                        color: AppColors.success,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Verified Company',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _CameraButton extends StatelessWidget {
  const _CameraButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceLight,
      shape: const CircleBorder(),
      elevation: 4,
      shadowColor: AppColors.shadow,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: const Padding(
          padding: EdgeInsets.all(10),
          child: Icon(
            Icons.camera_alt_rounded,
            size: 20,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
