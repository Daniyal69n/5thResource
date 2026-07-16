import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_data.dart';
import '../data/schedule_interview_models.dart';

class ScheduleInterviewDetailsSection extends StatelessWidget {
  const ScheduleInterviewDetailsSection({
    super.key,
    required this.state,
    required this.titleController,
    required this.onChanged,
    required this.onPickDate,
    required this.onPickTime,
  });

  final ScheduleInterviewFormState state;
  final TextEditingController titleController;
  final ValueChanged<ScheduleInterviewFormState> onChanged;
  final VoidCallback onPickDate;
  final VoidCallback onPickTime;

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
        TextField(
          controller: titleController,
          onChanged: (v) => onChanged(state.copyWith(title: v)),
          decoration: _decoration(ScheduleInterviewData.titleHint),
        ),
        const SizedBox(height: 14),
        DropdownMenu<InterviewType>(
          width: double.infinity,
          label: const Text('Interview Type'),
          initialSelection: state.type,
          dropdownMenuEntries: InterviewType.values
              .map((t) => DropdownMenuEntry(value: t, label: t.label))
              .toList(),
          onSelected: (v) {
            if (v != null) onChanged(state.copyWith(type: v));
          },
        ),
        const SizedBox(height: 14),
        DropdownMenu<InterviewMode>(
          width: double.infinity,
          label: const Text('Interview Mode'),
          initialSelection: state.mode,
          dropdownMenuEntries: InterviewMode.values
              .map((m) => DropdownMenuEntry(value: m, label: m.label))
              .toList(),
          onSelected: (v) {
            if (v != null) onChanged(state.copyWith(mode: v));
          },
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onPickDate,
                icon: const Icon(Icons.calendar_today_outlined, size: 18),
                label: Text(ScheduleInterviewData.formatDate(state.date)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onPickTime,
                icon: const Icon(Icons.access_time_rounded, size: 18),
                label: Text(ScheduleInterviewData.formatTime(state.time)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        DropdownMenu<InterviewDuration>(
          width: double.infinity,
          label: const Text('Duration'),
          initialSelection: state.duration,
          dropdownMenuEntries: InterviewDuration.values
              .map((d) => DropdownMenuEntry(value: d, label: d.label))
              .toList(),
          onSelected: (v) {
            if (v != null) onChanged(state.copyWith(duration: v));
          },
        ),
      ],
    );
  }
}
