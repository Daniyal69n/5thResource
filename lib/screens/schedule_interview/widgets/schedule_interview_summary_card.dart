import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../applicants/data/applicants_models.dart';
import '../data/schedule_interview_data.dart';
import '../data/schedule_interview_models.dart';

class ScheduleInterviewSummaryCard extends StatelessWidget {
  const ScheduleInterviewSummaryCard({
    super.key,
    required this.candidate,
    required this.state,
  });

  final ApplicantRecord candidate;
  final ScheduleInterviewFormState state;

  @override
  Widget build(BuildContext context) {
    final interviewers = ScheduleInterviewData.selectedInterviewers(
      state.selectedInterviewerIds,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary.withValues(alpha: 0.08),
              AppColors.primaryLight.withValues(alpha: 0.12),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ScheduleInterviewData.summaryTitle,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryDark,
                    ),
              ),
              const SizedBox(height: 14),
              _row('Candidate', candidate.name),
              _row('Interview Type', state.type.label),
              _row('Date', ScheduleInterviewData.formatDate(state.date)),
              _row('Time', ScheduleInterviewData.formatTime(state.time)),
              _row('Duration', state.duration.label),
              _row(
                'Interviewers',
                interviewers.isEmpty
                    ? 'Not assigned'
                    : interviewers.map((i) => i.name).join(', '),
              ),
              _row('Mode', state.mode.label),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textGrey,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
