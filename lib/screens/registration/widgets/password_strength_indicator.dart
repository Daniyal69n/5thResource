import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/registration_validators.dart';

/// Animated password strength meter (0–4).
class PasswordStrengthIndicator extends StatelessWidget {
  const PasswordStrengthIndicator({
    super.key,
    required this.password,
  });

  final String password;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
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
        const SizedBox(height: 10),
        Row(
          children: List.generate(4, (index) {
            final active = index < score;
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                margin: EdgeInsets.only(right: index == 3 ? 0 : 6),
                height: 5,
                decoration: BoxDecoration(
                  color: active ? color : AppColors.borderLight,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 6),
        Text(
          'Password strength: $label',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }
}
