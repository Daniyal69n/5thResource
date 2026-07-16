import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/change_password_data.dart';
import '../data/change_password_validators.dart';

class ChangePasswordRequirements extends StatelessWidget {
  const ChangePasswordRequirements({
    super.key,
    required this.newPassword,
    required this.currentPassword,
  });

  final String newPassword;
  final String currentPassword;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final checks = ChangePasswordValidators.requirementChecks(
      newPassword: newPassword,
      currentPassword: currentPassword,
    );

    return AnimatedOpacity(
      opacity: newPassword.isEmpty && currentPassword.isEmpty ? 0.65 : 1,
      duration: const Duration(milliseconds: 220),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ChangePasswordData.requirementsTitle,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 12),
          ...List.generate(ChangePasswordData.requirements.length, (index) {
            final met = checks[index];
            return _RequirementRow(
              label: ChangePasswordData.requirements[index],
              met: met,
            );
          }),
        ],
      ),
    );
  }
}

class _RequirementRow extends StatelessWidget {
  const _RequirementRow({required this.label, required this.met});

  final String label;
  final bool met;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: met ? 1 : 0),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      builder: (context, t, _) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: Color.lerp(
                    AppColors.borderLight.withValues(alpha: 0.5),
                    AppColors.success.withValues(alpha: 0.14),
                    t,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  met ? Icons.check_rounded : Icons.circle_outlined,
                  size: 15,
                  color: Color.lerp(AppColors.textGrey, AppColors.success, t),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: Color.lerp(AppColors.textGrey, AppColors.textDark, t),
                    fontWeight: met ? FontWeight.w600 : FontWeight.w400,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ChangePasswordStrengthMeter extends StatelessWidget {
  const ChangePasswordStrengthMeter({super.key, required this.password});

  final String password;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: password.isEmpty
          ? const SizedBox.shrink()
          : _ChangePasswordStrengthContent(password: password),
    );
  }
}

class _ChangePasswordStrengthContent extends StatelessWidget {
  const _ChangePasswordStrengthContent({required this.password});

  final String password;

  Color _colorForScore(int score) {
    return switch (score) {
      0 => AppColors.borderLight,
      1 => AppColors.error,
      2 => AppColors.warning,
      3 => AppColors.primaryLight,
      4 => AppColors.primary,
      _ => AppColors.success,
    };
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final strength = ChangePasswordValidators.strength(password);
    final color = _colorForScore(strength.score);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              ChangePasswordData.strengthTitle,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Text(
              '${strength.percentage}%',
              style: textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: strength.percentage / 100),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return LinearProgressIndicator(
                value: value,
                minHeight: 8,
                backgroundColor: AppColors.borderLight,
                color: color,
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          strength.label,
          style: textTheme.bodySmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class ChangePasswordSecurityTips extends StatelessWidget {
  const ChangePasswordSecurityTips({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.info.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.tips_and_updates_outlined,
                color: AppColors.info,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              ChangePasswordData.securityTipsTitle,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ...ChangePasswordData.securityTips.map((tip) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.check_circle_outline_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    tip,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textGrey,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class ChangePasswordActiveSessions extends StatelessWidget {
  const ChangePasswordActiveSessions({
    super.key,
    required this.logoutOthers,
    required this.onLogoutOthersChanged,
  });

  final bool logoutOthers;
  final ValueChanged<bool> onLogoutOthersChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ChangePasswordData.activeSessionsTitle,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 14),
        Container(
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
                'Current Device',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              _SessionRow(
                icon: Icons.computer_outlined,
                label: ChangePasswordData.deviceName,
              ),
              _SessionRow(
                icon: Icons.language_outlined,
                label: ChangePasswordData.browserName,
              ),
              _SessionRow(
                icon: Icons.location_on_outlined,
                label: ChangePasswordData.location,
              ),
              _SessionRow(
                icon: Icons.schedule_outlined,
                label: 'Last Login: ${ChangePasswordData.lastLogin}',
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onLogoutOthersChanged(!logoutOthers),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Checkbox(
                    value: logoutOthers,
                    onChanged: (v) => onLogoutOthersChanged(v ?? false),
                    activeColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      ChangePasswordData.logoutOthersLabel,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textGrey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
