import 'package:flutter/material.dart';

/// Interview type options.
enum InterviewType {
  technical,
  hr,
  finalRound,
  panel,
  behavioral,
  onlineAssessment,
}

extension InterviewTypeLabel on InterviewType {
  String get label => switch (this) {
        InterviewType.technical => 'Technical Interview',
        InterviewType.hr => 'HR Interview',
        InterviewType.finalRound => 'Final Interview',
        InterviewType.panel => 'Panel Interview',
        InterviewType.behavioral => 'Behavioral Interview',
        InterviewType.onlineAssessment => 'Online Assessment',
      };
}

/// Interview delivery mode.
enum InterviewMode {
  online,
  onsite,
  hybrid,
}

extension InterviewModeLabel on InterviewMode {
  String get label => switch (this) {
        InterviewMode.online => 'Online',
        InterviewMode.onsite => 'Onsite',
        InterviewMode.hybrid => 'Hybrid',
      };
}

/// Online meeting platform.
enum MeetingPlatform {
  teams,
  googleMeet,
  zoom,
  skype,
  custom,
}

extension MeetingPlatformLabel on MeetingPlatform {
  String get label => switch (this) {
        MeetingPlatform.teams => 'Microsoft Teams',
        MeetingPlatform.googleMeet => 'Google Meet',
        MeetingPlatform.zoom => 'Zoom',
        MeetingPlatform.skype => 'Skype',
        MeetingPlatform.custom => 'Custom Link',
      };
}

/// Interview duration presets.
enum InterviewDuration {
  minutes30,
  minutes45,
  minutes60,
  minutes90,
  minutes120,
}

extension InterviewDurationLabel on InterviewDuration {
  String get label => switch (this) {
        InterviewDuration.minutes30 => '30 Minutes',
        InterviewDuration.minutes45 => '45 Minutes',
        InterviewDuration.minutes60 => '60 Minutes',
        InterviewDuration.minutes90 => '90 Minutes',
        InterviewDuration.minutes120 => '120 Minutes',
      };

  int get minutes => switch (this) {
        InterviewDuration.minutes30 => 30,
        InterviewDuration.minutes45 => 45,
        InterviewDuration.minutes60 => 60,
        InterviewDuration.minutes90 => 90,
        InterviewDuration.minutes120 => 120,
      };
}

/// Interviewer on the panel.
class InterviewerProfile {
  const InterviewerProfile({
    required this.id,
    required this.name,
    required this.initials,
    required this.designation,
    required this.email,
    required this.avatarColor,
  });

  final String id;
  final String name;
  final String initials;
  final String designation;
  final String email;
  final Color avatarColor;
}

/// Attachment file on schedule form.
class InterviewAttachment {
  const InterviewAttachment({
    required this.id,
    required this.name,
    required this.typeLabel,
    required this.sizeLabel,
    required this.icon,
  });

  final String id;
  final String name;
  final String typeLabel;
  final String sizeLabel;
  final IconData icon;
}

/// Pre-interview checklist item.
class ScheduleChecklistItem {
  const ScheduleChecklistItem({
    required this.id,
    required this.label,
    this.checked = false,
  });

  final String id;
  final String label;
  final bool checked;

  ScheduleChecklistItem copyWith({bool? checked}) {
    return ScheduleChecklistItem(
      id: id,
      label: label,
      checked: checked ?? this.checked,
    );
  }
}

/// Reminder configuration.
class ReminderSettings {
  const ReminderSettings({
    this.hours24 = true,
    this.hour1 = true,
    this.minutes15 = false,
    this.sms = false,
    this.email = true,
  });

  final bool hours24;
  final bool hour1;
  final bool minutes15;
  final bool sms;
  final bool email;

  ReminderSettings copyWith({
    bool? hours24,
    bool? hour1,
    bool? minutes15,
    bool? sms,
    bool? email,
  }) {
    return ReminderSettings(
      hours24: hours24 ?? this.hours24,
      hour1: hour1 ?? this.hour1,
      minutes15: minutes15 ?? this.minutes15,
      sms: sms ?? this.sms,
      email: email ?? this.email,
    );
  }
}

/// Calendar sync toggles.
class CalendarIntegrationSettings {
  const CalendarIntegrationSettings({
    this.googleCalendar = true,
    this.outlook = false,
    this.teams = true,
  });

  final bool googleCalendar;
  final bool outlook;
  final bool teams;

  CalendarIntegrationSettings copyWith({
    bool? googleCalendar,
    bool? outlook,
    bool? teams,
  }) {
    return CalendarIntegrationSettings(
      googleCalendar: googleCalendar ?? this.googleCalendar,
      outlook: outlook ?? this.outlook,
      teams: teams ?? this.teams,
    );
  }
}

/// Complete schedule interview form state.
class ScheduleInterviewFormState {
  const ScheduleInterviewFormState({
    this.title = '',
    this.type = InterviewType.technical,
    this.mode = InterviewMode.online,
    this.date,
    this.time,
    this.duration = InterviewDuration.minutes60,
    this.platform = MeetingPlatform.teams,
    this.meetingLink = '',
    this.officeName = '5TH Resource HQ',
    this.roomNumber = 'Conference Room A',
    this.building = 'Tower 2, 4th Floor',
    this.address = 'Blue Area, Islamabad, Pakistan',
    this.selectedInterviewerIds = const {'int-1', 'int-2'},
    this.agenda = '',
    this.checklist = const [],
    this.attachments = const [],
    this.sendInvitation = true,
    this.emailSubject = '',
    this.emailMessage = '',
    this.calendar = const CalendarIntegrationSettings(),
    this.reminders = const ReminderSettings(),
  });

  final String title;
  final InterviewType type;
  final InterviewMode mode;
  final DateTime? date;
  final TimeOfDay? time;
  final InterviewDuration duration;
  final MeetingPlatform platform;
  final String meetingLink;
  final String officeName;
  final String roomNumber;
  final String building;
  final String address;
  final Set<String> selectedInterviewerIds;
  final String agenda;
  final List<ScheduleChecklistItem> checklist;
  final List<InterviewAttachment> attachments;
  final bool sendInvitation;
  final String emailSubject;
  final String emailMessage;
  final CalendarIntegrationSettings calendar;
  final ReminderSettings reminders;

  bool get isOnlineMode =>
      mode == InterviewMode.online || mode == InterviewMode.hybrid;

  bool get isOnsiteMode =>
      mode == InterviewMode.onsite || mode == InterviewMode.hybrid;

  ScheduleInterviewFormState copyWith({
    String? title,
    InterviewType? type,
    InterviewMode? mode,
    DateTime? date,
    TimeOfDay? time,
    InterviewDuration? duration,
    MeetingPlatform? platform,
    String? meetingLink,
    String? officeName,
    String? roomNumber,
    String? building,
    String? address,
    Set<String>? selectedInterviewerIds,
    String? agenda,
    List<ScheduleChecklistItem>? checklist,
    List<InterviewAttachment>? attachments,
    bool? sendInvitation,
    String? emailSubject,
    String? emailMessage,
    CalendarIntegrationSettings? calendar,
    ReminderSettings? reminders,
    bool clearDate = false,
    bool clearTime = false,
  }) {
    return ScheduleInterviewFormState(
      title: title ?? this.title,
      type: type ?? this.type,
      mode: mode ?? this.mode,
      date: clearDate ? null : (date ?? this.date),
      time: clearTime ? null : (time ?? this.time),
      duration: duration ?? this.duration,
      platform: platform ?? this.platform,
      meetingLink: meetingLink ?? this.meetingLink,
      officeName: officeName ?? this.officeName,
      roomNumber: roomNumber ?? this.roomNumber,
      building: building ?? this.building,
      address: address ?? this.address,
      selectedInterviewerIds:
          selectedInterviewerIds ?? this.selectedInterviewerIds,
      agenda: agenda ?? this.agenda,
      checklist: checklist ?? this.checklist,
      attachments: attachments ?? this.attachments,
      sendInvitation: sendInvitation ?? this.sendInvitation,
      emailSubject: emailSubject ?? this.emailSubject,
      emailMessage: emailMessage ?? this.emailMessage,
      calendar: calendar ?? this.calendar,
      reminders: reminders ?? this.reminders,
    );
  }
}

/// Result when leaving schedule screen.
enum ScheduleInterviewResult {
  scheduled,
  draftSaved,
  cancelled,
}

/// More menu actions.
enum ScheduleInterviewMenuAction {
  duplicate,
  reschedule,
  cancelInterview,
  share,
  print,
  dismiss,
}

/// Bottom action type.
enum ScheduleInterviewAction {
  schedule,
  saveDraft,
  cancel,
}
