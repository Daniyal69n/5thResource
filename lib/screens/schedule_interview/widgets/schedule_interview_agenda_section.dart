import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_data.dart';

class ScheduleInterviewAgendaSection extends StatelessWidget {
  const ScheduleInterviewAgendaSection({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      maxLines: 6,
      decoration: InputDecoration(
        hintText: ScheduleInterviewData.agendaHint,
        filled: true,
        fillColor: AppColors.backgroundLight,
        alignLabelWithHint: true,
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
      ),
    );
  }
}
