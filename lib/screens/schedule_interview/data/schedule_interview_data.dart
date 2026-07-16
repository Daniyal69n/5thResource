import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../applicants/data/applicants_data.dart';
import '../../applicants/data/applicants_models.dart';
import '../../dashboard/data/dashboard_models.dart';
import 'schedule_interview_models.dart';

/// Static copy, defaults, and mock data for schedule interview.
abstract final class ScheduleInterviewData {
  static const String screenTitle = 'Schedule Interview';
  static const String candidateCardTitle = 'Candidate';
  static const String detailsTitle = 'Interview Details';
  static const String locationTitle = 'Interview Location';
  static const String panelTitle = 'Interview Panel';
  static const String panelSubtitle = 'Assign interviewers to this session';
  static const String agendaTitle = 'Agenda';
  static const String agendaHint =
      'Add interview agenda, discussion topics, coding assessment details, '
      'evaluation criteria, or special instructions.';
  static const String checklistTitle = 'Checklist';
  static const String attachmentsTitle = 'Attachments';
  static const String emailTitle = 'Email Invitation';
  static const String emailSubtitle =
      'Automatically send interview invitation';
  static const String calendarTitle = 'Calendar Integration';
  static const String remindersTitle = 'Reminders';
  static const String summaryTitle = 'Interview Summary';
  static const String scheduleButtonLabel = 'Schedule Interview';
  static const String saveDraftLabel = 'Save Draft';
  static const String cancelLabel = 'Cancel';
  static const String previewEmailLabel = 'Preview Email';
  static const String uploadLabel = 'Upload Documents';

  static const String successTitle = 'Interview Scheduled Successfully';
  static const String successMessage =
      'The interview has been scheduled and invitations have been sent to '
      'the candidate and interview panel.';
  static const String viewInterviewLabel = 'View Interview';
  static const String backToApplicantsLabel = 'Back to Applicants';

  static const String titleHint = 'Interview Title';
  static const String meetingLinkHint = 'Meeting Link';
  static const String officeNameHint = 'Office Name';
  static const String roomHint = 'Room Number';
  static const String buildingHint = 'Building';
  static const String addressHint = 'Address';
  static const String emailSubjectHint = 'Email Subject';
  static const String emailMessageHint = 'Email Message';

  static ApplicantRecord defaultCandidate() {
    final list = ApplicantsData.applicantsForJob('job-1');
    return list.firstWhere((a) => a.name == 'Ali Hassan', orElse: () => list.first);
  }

  static const interviewers = [
    InterviewerProfile(
      id: 'int-1',
      name: 'Sarah Ahmed',
      initials: 'SA',
      designation: 'Technical Lead',
      email: 'sarah.ahmed@5thresource.com',
      avatarColor: AppColors.primary,
    ),
    InterviewerProfile(
      id: 'int-2',
      name: 'Usman Khan',
      initials: 'UK',
      designation: 'HR Manager',
      email: 'usman.khan@5thresource.com',
      avatarColor: AppColors.info,
    ),
    InterviewerProfile(
      id: 'int-3',
      name: 'Ali Raza',
      initials: 'AR',
      designation: 'Engineering Manager',
      email: 'ali.raza@5thresource.com',
      avatarColor: AppColors.accentOrange,
    ),
    InterviewerProfile(
      id: 'int-4',
      name: 'Fatima Noor',
      initials: 'FN',
      designation: 'Recruitment Lead',
      email: 'fatima.noor@5thresource.com',
      avatarColor: AppColors.primaryLight,
    ),
  ];

  static List<ScheduleChecklistItem> defaultChecklist() => const [
        ScheduleChecklistItem(
          id: 'ck-1',
          label: 'Candidate Resume Reviewed',
          checked: true,
        ),
        ScheduleChecklistItem(
          id: 'ck-2',
          label: 'Portfolio Reviewed',
          checked: true,
        ),
        ScheduleChecklistItem(
          id: 'ck-3',
          label: 'Coding Test Prepared',
        ),
        ScheduleChecklistItem(
          id: 'ck-4',
          label: 'Interview Questions Ready',
          checked: true,
        ),
        ScheduleChecklistItem(
          id: 'ck-5',
          label: 'Panel Confirmed',
        ),
      ];

  static List<InterviewAttachment> defaultAttachments() => const [
        InterviewAttachment(
          id: 'att-1',
          name: 'Flutter_Interview_Questions.pdf',
          typeLabel: 'Interview Questions',
          sizeLabel: '248 KB',
          icon: Icons.quiz_outlined,
        ),
        InterviewAttachment(
          id: 'att-2',
          name: 'Coding_Assessment.docx',
          typeLabel: 'Coding Assessment',
          sizeLabel: '112 KB',
          icon: Icons.code_rounded,
        ),
        InterviewAttachment(
          id: 'att-3',
          name: 'Senior_Flutter_Developer_JD.pdf',
          typeLabel: 'Job Description',
          sizeLabel: '356 KB',
          icon: Icons.description_outlined,
        ),
        InterviewAttachment(
          id: 'att-4',
          name: 'Interview_Evaluation_Form.pdf',
          typeLabel: 'Evaluation Form',
          sizeLabel: '89 KB',
          icon: Icons.fact_check_outlined,
        ),
      ];

  static ScheduleInterviewFormState initialForm(ApplicantRecord candidate) {
    return ScheduleInterviewFormState(
      title: '${candidate.position} — ${InterviewType.technical.label}',
      date: DateTime(2026, 7, 22),
      time: const TimeOfDay(hour: 14, minute: 0),
      meetingLink: 'https://teams.microsoft.com/l/meetup-join/5thresource',
      agenda:
          '• Technical discussion on Flutter architecture\n'
          '• Live coding: state management patterns\n'
          '• Firebase integration experience review\n'
          '• Q&A with engineering panel',
      checklist: defaultChecklist(),
      attachments: defaultAttachments(),
      emailSubject:
          'Interview Invitation — ${candidate.position} at 5TH Resource',
      emailMessage:
          'Dear ${candidate.name},\n\n'
          'We are pleased to invite you for a technical interview for the '
          '${candidate.position} position. Please find the meeting details '
          'below and join on time.\n\n'
          'Best regards,\n5TH Resource Recruitment Team',
    );
  }

  static String statusLabel(ApplicantRecord candidate) {
    return switch (candidate.status) {
      ApplicantStatus.reviewed => 'Reviewed',
      ApplicantStatus.shortlisted => 'Shortlisted',
      ApplicantStatus.interviewScheduled => 'Interview Scheduled',
      ApplicantStatus.rejected => 'Rejected',
      ApplicantStatus.hired => 'Hired',
    };
  }

  static String formatDate(DateTime? date) {
    if (date == null) return 'Not set';
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  static String formatTime(TimeOfDay? time) {
    if (time == null) return 'Not set';
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  static List<InterviewerProfile> selectedInterviewers(Set<String> ids) =>
      interviewers.where((i) => ids.contains(i.id)).toList();
}
