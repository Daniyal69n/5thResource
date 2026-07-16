import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_models.dart';

class ScheduleInterviewCalendarSection extends StatelessWidget {
  const ScheduleInterviewCalendarSection({
    super.key,
    required this.settings,
    required this.onChanged,
  });

  final CalendarIntegrationSettings settings;
  final ValueChanged<CalendarIntegrationSettings> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _toggle(
          context,
          label: 'Google Calendar',
          icon: Icons.calendar_month_outlined,
          value: settings.googleCalendar,
          onChanged: (v) => onChanged(settings.copyWith(googleCalendar: v)),
        ),
        _toggle(
          context,
          label: 'Microsoft Outlook',
          icon: Icons.mail_outline_rounded,
          value: settings.outlook,
          onChanged: (v) => onChanged(settings.copyWith(outlook: v)),
        ),
        _toggle(
          context,
          label: 'Microsoft Teams',
          icon: Icons.groups_outlined,
          value: settings.teams,
          onChanged: (v) => onChanged(settings.copyWith(teams: v)),
        ),
      ],
    );
  }

  Widget _toggle(
    BuildContext context, {
    required String label,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: SwitchListTile(
          secondary: Icon(icon, color: AppColors.primary, size: 22),
          title: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.primary,
        ),
      ),
    );
  }
}

class ScheduleInterviewRemindersSection extends StatelessWidget {
  const ScheduleInterviewRemindersSection({
    super.key,
    required this.settings,
    required this.onChanged,
  });

  final ReminderSettings settings;
  final ValueChanged<ReminderSettings> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _item('24 Hours Before', settings.hours24,
            (v) => onChanged(settings.copyWith(hours24: v))),
        _item('1 Hour Before', settings.hour1,
            (v) => onChanged(settings.copyWith(hour1: v))),
        _item('15 Minutes Before', settings.minutes15,
            (v) => onChanged(settings.copyWith(minutes15: v))),
        _item('SMS Reminder', settings.sms,
            (v) => onChanged(settings.copyWith(sms: v))),
        _item('Email Reminder', settings.email,
            (v) => onChanged(settings.copyWith(email: v))),
      ],
    );
  }

  Widget _item(String label, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: CheckboxListTile(
          value: value,
          onChanged: (v) => onChanged(v ?? false),
          title: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          activeColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        ),
      ),
    );
  }
}
