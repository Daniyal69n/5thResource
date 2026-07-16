import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/gradient_button.dart';
import '../data/recruitment_status_data.dart';

class RecruitmentStatusEmptyState extends StatelessWidget {
  const RecruitmentStatusEmptyState({super.key, required this.onViewJob});

  final VoidCallback onViewJob;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.people_outline_rounded,
              size: 56,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            RecruitmentStatusData.emptyTitle,
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            RecruitmentStatusData.emptySubtitle,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.textGrey),
          ),
          const SizedBox(height: 24),
          GradientButton(
            label: RecruitmentStatusData.viewJobLabel,
            onPressed: onViewJob,
          ),
        ],
      ),
    );
  }
}

class RecruitmentStatusSkeleton extends StatelessWidget {
  const RecruitmentStatusSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _bone(height: 140),
        const SizedBox(height: 16),
        _bone(height: 48),
        const SizedBox(height: 16),
        _bone(height: 118),
        const SizedBox(height: 16),
        _bone(height: 440),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _bone(height: 100)),
            const SizedBox(width: 10),
            Expanded(child: _bone(height: 100)),
          ],
        ),
      ],
    );
  }

  Widget _bone({required double height}) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.borderLight.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18),
      ),
    );
  }
}

class RecruitmentStatusScheduleFab extends StatelessWidget {
  const RecruitmentStatusScheduleFab({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(16),
      shadowColor: AppColors.shadow,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.event_outlined, color: AppColors.onPrimary, size: 20),
              SizedBox(width: 8),
              Text(
                RecruitmentStatusData.scheduleFabLabel,
                style: TextStyle(
                  color: AppColors.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
