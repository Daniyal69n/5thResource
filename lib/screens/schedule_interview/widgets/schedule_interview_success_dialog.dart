import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/gradient_button.dart';
import '../data/schedule_interview_data.dart';

class ScheduleInterviewSuccessDialog extends StatelessWidget {
  const ScheduleInterviewSuccessDialog({
    super.key,
    required this.onViewInterview,
    required this.onBackToApplicants,
  });

  final VoidCallback onViewInterview;
  final VoidCallback onBackToApplicants;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surfaceLight,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 700),
              curve: Curves.elasticOut,
              builder: (context, value, child) =>
                  Transform.scale(scale: value, child: child),
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: 48,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              ScheduleInterviewData.successTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              ScheduleInterviewData.successMessage,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textGrey,
                  ),
            ),
            const SizedBox(height: 28),
            GradientButton(
              label: ScheduleInterviewData.viewInterviewLabel,
              onPressed: onViewInterview,
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: onBackToApplicants,
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  side: const BorderSide(color: AppColors.borderLight),
                ),
                child: const Text(ScheduleInterviewData.backToApplicantsLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
