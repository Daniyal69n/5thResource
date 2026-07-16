import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../registration/data/registration_validators.dart';

/// Animated strength meter: Weak / Fair / Good / Strong.
class PasswordStrengthMeter extends StatelessWidget {
  const PasswordStrengthMeter({
    super.key,
    required this.password,
  });

  final String password;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: password.isEmpty
          ? const SizedBox.shrink()
          : _StrengthContent(password: password),
    );
  }
}

class _StrengthContent extends StatelessWidget {
  const _StrengthContent({required this.password});

  final String password;

  @override
  Widget build(BuildContext context) {
    final score = RegistrationValidators.passwordStrength(password);
    final label = RegistrationValidators.strengthLabel(score);
    final color = switch (score) {
      0 => AppColors.borderLight,
      1 => AppColors.error,
      2 => AppColors.warning,
      3 => AppColors.primaryLight,
      _ => AppColors.success,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Row(
          children: List.generate(4, (index) {
            final active = index < score;
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                margin: EdgeInsets.only(right: index == 3 ? 0 : 6),
                height: 6,
                decoration: BoxDecoration(
                  color: active ? color : AppColors.borderLight,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: color.withValues(alpha: 0.35),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
        ),
      ],
    );
  }
}
