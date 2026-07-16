import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/company_profile_data.dart';
import '../data/company_profile_models.dart';
import '../../dashboard/widgets/section_header.dart';

/// Quick actions grid on profile screen.
class ProfileQuickActionsSection extends StatelessWidget {
  const ProfileQuickActionsSection({
    super.key,
    required this.onQuickAction,
  });

  final void Function(String title) onQuickAction;

  int _columns(double width) {
    if (width >= 700) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    const spacing = 12.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: CompanyProfileData.quickActionsTitle),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = _columns(constraints.maxWidth);
              final itemWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: CompanyProfileData.quickActions.map((action) {
                  return SizedBox(
                    width: itemWidth,
                    child: _ProfileActionTile(
                      action: action,
                      onTap: () => onQuickAction(action.title),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileActionTile extends StatelessWidget {
  const _ProfileActionTile({
    required this.action,
    required this.onTap,
  });

  final ProfileQuickAction action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: AppColors.surfaceLight,
      elevation: 0,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: AppColors.primary.withValues(alpha: 0.1),
        highlightColor: AppColors.primary.withValues(alpha: 0.05),
        mouseCursor: SystemMouseCursors.click,
        child: Ink(
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.borderLight.withValues(alpha: 0.7),
            ),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 20,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: action.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(action.icon, color: action.color, size: 24),
                ),
                const SizedBox(height: 10),
                Text(
                  action.title,
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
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
