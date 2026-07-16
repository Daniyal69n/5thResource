import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_data.dart';
import '../data/schedule_interview_models.dart';

class ScheduleInterviewEmailSection extends StatelessWidget {
  const ScheduleInterviewEmailSection({
    super.key,
    required this.state,
    required this.subjectController,
    required this.messageController,
    required this.onChanged,
    required this.onPreview,
  });

  final ScheduleInterviewFormState state;
  final TextEditingController subjectController;
  final TextEditingController messageController;
  final ValueChanged<ScheduleInterviewFormState> onChanged;
  final VoidCallback onPreview;

  InputDecoration _decoration(String hint) => InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: AppColors.backgroundLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: state.sendInvitation,
          onChanged: (v) => onChanged(state.copyWith(sendInvitation: v)),
          title: Text(
            ScheduleInterviewData.emailSubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          activeThumbColor: AppColors.primary,
        ),
        if (state.sendInvitation) ...[
          const SizedBox(height: 8),
          TextField(
            controller: subjectController,
            onChanged: (v) => onChanged(state.copyWith(emailSubject: v)),
            decoration: _decoration(ScheduleInterviewData.emailSubjectHint),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: messageController,
            onChanged: (v) => onChanged(state.copyWith(emailMessage: v)),
            maxLines: 5,
            decoration: _decoration(ScheduleInterviewData.emailMessageHint),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: OutlinedButton.icon(
              onPressed: onPreview,
              icon: const Icon(Icons.visibility_outlined, size: 18),
              label: const Text(ScheduleInterviewData.previewEmailLabel),
            ),
          ),
        ],
      ],
    );
  }
}
