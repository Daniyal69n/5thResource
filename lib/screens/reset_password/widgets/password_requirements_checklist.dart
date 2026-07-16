import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/reset_password_data.dart';

/// Requirement checklist with animated checkmarks.
class PasswordRequirementsChecklist extends StatelessWidget {
  const PasswordRequirementsChecklist({
    super.key,
    required this.password,
  });

  final String password;

  List<bool> get _checks => [
        password.length >= 8,
        password.contains(RegExp(r'[A-Z]')),
        password.contains(RegExp(r'[a-z]')),
        password.contains(RegExp(r'[0-9]')),
        password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-\\/\[\];+=]')),
      ];

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: password.isEmpty
          ? const SizedBox.shrink()
          : _RequirementsContent(checks: _checks),
    );
  }
}

class _RequirementsContent extends StatelessWidget {
  const _RequirementsContent({required this.checks});

  final List<bool> checks;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ResetPasswordData.requirementsTitle,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textDark,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          ...List.generate(ResetPasswordData.requirements.length, (index) {
            final met = checks[index];
            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: met ? 1.0 : 0.0),
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              builder: (context, t, child) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: Color.lerp(
                            AppColors.borderLight.withValues(alpha: 0.6),
                            AppColors.success.withValues(alpha: 0.15),
                            t,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          met ? Icons.check_rounded : Icons.circle_outlined,
                          size: 14,
                          color: Color.lerp(
                            AppColors.textGrey,
                            AppColors.success,
                            t,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          ResetPasswordData.requirements[index],
                          style: textTheme.bodySmall?.copyWith(
                            color: Color.lerp(
                              AppColors.textGrey,
                              AppColors.textDark,
                              t,
                            ),
                            fontWeight:
                                met ? FontWeight.w500 : FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}
