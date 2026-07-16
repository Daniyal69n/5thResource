import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/gradient_button.dart';
import '../data/schedule_interview_data.dart';

class ScheduleInterviewBottomActions extends StatelessWidget {
  const ScheduleInterviewBottomActions({
    super.key,
    required this.isLoading,
    required this.onSchedule,
    required this.onSaveDraft,
    required this.onCancel,
  });

  final bool isLoading;
  final VoidCallback onSchedule;
  final VoidCallback onSaveDraft;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Column(
        children: [
          GradientButton(
            label: ScheduleInterviewData.scheduleButtonLabel,
            onPressed: isLoading ? null : onSchedule,
            isLoading: isLoading,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: isLoading ? null : onSaveDraft,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(ScheduleInterviewData.saveDraftLabel),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: isLoading ? null : onCancel,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textGrey,
                side: const BorderSide(color: AppColors.borderLight),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(ScheduleInterviewData.cancelLabel),
            ),
          ),
        ],
      ),
    );
  }
}
