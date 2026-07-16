import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/company_profile_models.dart';

/// Single profile information row with icon, label, and value.
class ProfileInfoRow extends StatelessWidget {
  const ProfileInfoRow({
    super.key,
    required this.item,
    this.onTap,
    this.showDivider = true,
  });

  final ProfileInfoItem item;
  final VoidCallback? onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: item.showChevron ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      item.icon,
                      size: 20,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.label,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textGrey,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.value,
                          style: textTheme.bodyMedium?.copyWith(
                            color: item.valueColor ?? AppColors.textDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (item.showChevron)
                    Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.textGrey.withValues(alpha: 0.7),
                    ),
                ],
              ),
              if (showDivider)
                Padding(
                  padding: const EdgeInsets.only(top: 12, left: 54),
                  child: Divider(
                    height: 1,
                    color: AppColors.borderLight.withValues(alpha: 0.8),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
