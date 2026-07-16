import 'package:flutter/material.dart';

import '../../dashboard/data/dashboard_models.dart';

/// Performance metrics shown on edit job screen.
class JobPerformanceMetrics {
  const JobPerformanceMetrics({
    required this.applications,
    required this.profileViews,
    required this.shortlisted,
    required this.interviewed,
    required this.hired,
    required this.maxApplicants,
  });

  final int applications;
  final int profileViews;
  final int shortlisted;
  final int interviewed;
  final int hired;
  final int maxApplicants;

  double progress(int value) =>
      maxApplicants <= 0 ? 0 : (value / maxApplicants).clamp(0.0, 1.0);
}

/// Single change history timeline entry.
class ChangeHistoryEntry {
  const ChangeHistoryEntry({
    required this.when,
    required this.actor,
    required this.change,
    required this.icon,
    required this.color,
  });

  final String when;
  final String actor;
  final String change;
  final IconData icon;
  final Color color;
}

/// Result from edit job success dialog.
enum EditJobSuccessAction { viewJob, backToListings }

/// More menu actions for edit job screen.
enum EditJobMenuAction {
  duplicate,
  close,
  archive,
  delete,
  share,
  cancel,
}

extension EditJobMenuActionLabel on EditJobMenuAction {
  String get label => switch (this) {
        EditJobMenuAction.duplicate => 'Duplicate Job',
        EditJobMenuAction.close => 'Close Job',
        EditJobMenuAction.archive => 'Archive Job',
        EditJobMenuAction.delete => 'Delete Job',
        EditJobMenuAction.share => 'Share Job',
        EditJobMenuAction.cancel => 'Cancel',
      };

  IconData get icon => switch (this) {
        EditJobMenuAction.duplicate => Icons.copy_outlined,
        EditJobMenuAction.close => Icons.lock_outline_rounded,
        EditJobMenuAction.archive => Icons.archive_outlined,
        EditJobMenuAction.delete => Icons.delete_outline_rounded,
        EditJobMenuAction.share => Icons.share_outlined,
        EditJobMenuAction.cancel => Icons.close_rounded,
      };

  bool get isDestructive =>
      this == EditJobMenuAction.delete || this == EditJobMenuAction.close;
}

/// Full editable job draft used to pre-fill the edit form.
class EditJobDraft {
  const EditJobDraft({
    required this.id,
    required this.title,
    required this.department,
    required this.category,
    required this.employmentType,
    required this.workMode,
    required this.location,
    required this.referenceNumber,
    required this.minSalary,
    required this.maxSalary,
    required this.currency,
    required this.salaryPeriod,
    required this.salaryNegotiable,
    required this.minExperience,
    required this.maxExperience,
    required this.education,
    required this.vacancies,
    required this.description,
    required this.responsibilities,
    required this.skills,
    required this.benefits,
    required this.deadline,
    required this.maxApplicants,
    required this.visibility,
    required this.autoCloseJob,
    required this.emailNotifications,
    required this.recruiter,
    required this.hiringManager,
    required this.interviewPanel,
    required this.status,
    required this.lastUpdated,
    required this.performance,
    required this.changeHistory,
  });

  final String id;
  final String title;
  final String department;
  final String category;
  final String employmentType;
  final String workMode;
  final String location;
  final String referenceNumber;
  final int minSalary;
  final int maxSalary;
  final String currency;
  final String salaryPeriod;
  final bool salaryNegotiable;
  final String minExperience;
  final String maxExperience;
  final String education;
  final int vacancies;
  final String description;
  final List<String> responsibilities;
  final Set<String> skills;
  final Set<String> benefits;
  final DateTime deadline;
  final int maxApplicants;
  final String visibility;
  final bool autoCloseJob;
  final bool emailNotifications;
  final String recruiter;
  final String hiringManager;
  final Set<String> interviewPanel;
  final JobStatus status;
  final DateTime lastUpdated;
  final JobPerformanceMetrics performance;
  final List<ChangeHistoryEntry> changeHistory;
}
