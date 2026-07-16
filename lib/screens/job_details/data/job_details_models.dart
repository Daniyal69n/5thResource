import 'package:flutter/material.dart';

import '../../dashboard/data/dashboard_models.dart';

/// Hiring team member on job details.
class HiringTeamMember {
  const HiringTeamMember({
    required this.name,
    required this.role,
    required this.email,
    required this.initials,
    required this.color,
  });

  final String name;
  final String role;
  final String email;
  final String initials;
  final Color color;
}

/// Pipeline stage for hiring funnel.
class PipelineStageDetail {
  const PipelineStageDetail({
    required this.label,
    required this.count,
    required this.percentage,
  });

  final String label;
  final int count;
  final double percentage;
}

/// Top applicant preview card data.
class TopApplicantDetail {
  const TopApplicantDetail({
    required this.name,
    required this.initials,
    required this.experience,
    required this.matchScore,
    required this.status,
    required this.avatarColor,
  });

  final String name;
  final String initials;
  final String experience;
  final int matchScore;
  final String status;
  final Color avatarColor;
}

/// Application statistic tile.
class ApplicationStat {
  const ApplicationStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final int value;
  final IconData icon;
  final Color color;
}

/// Activity timeline entry.
class JobActivityEntry {
  const JobActivityEntry({
    required this.when,
    required this.message,
    required this.icon,
    required this.color,
  });

  final String when;
  final String message;
  final IconData icon;
  final Color color;
}

/// Key-value summary row.
class JobSummaryRow {
  const JobSummaryRow({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;
}

/// More menu actions for job details.
enum JobDetailsMenuAction {
  edit,
  duplicate,
  share,
  close,
  archive,
  delete,
  cancel,
}

extension JobDetailsMenuActionLabel on JobDetailsMenuAction {
  String get label => switch (this) {
        JobDetailsMenuAction.edit => 'Edit Job',
        JobDetailsMenuAction.duplicate => 'Duplicate',
        JobDetailsMenuAction.share => 'Share',
        JobDetailsMenuAction.close => 'Close Job',
        JobDetailsMenuAction.archive => 'Archive',
        JobDetailsMenuAction.delete => 'Delete',
        JobDetailsMenuAction.cancel => 'Cancel',
      };

  IconData get icon => switch (this) {
        JobDetailsMenuAction.edit => Icons.edit_outlined,
        JobDetailsMenuAction.duplicate => Icons.copy_outlined,
        JobDetailsMenuAction.share => Icons.share_outlined,
        JobDetailsMenuAction.close => Icons.lock_outline_rounded,
        JobDetailsMenuAction.archive => Icons.archive_outlined,
        JobDetailsMenuAction.delete => Icons.delete_outline_rounded,
        JobDetailsMenuAction.cancel => Icons.close_rounded,
      };

  bool get isDestructive =>
      this == JobDetailsMenuAction.delete ||
      this == JobDetailsMenuAction.close;
}

/// Complete job details view model.
class JobDetailsViewModel {
  const JobDetailsViewModel({
    required this.id,
    required this.title,
    required this.department,
    required this.company,
    required this.location,
    required this.workMode,
    required this.employmentType,
    required this.postedDate,
    required this.deadline,
    required this.salary,
    required this.experience,
    required this.education,
    required this.status,
    required this.description,
    required this.responsibilities,
    required this.skills,
    required this.benefits,
    required this.summaryRows,
    required this.hiringTeam,
    required this.applicationStats,
    required this.pipeline,
    required this.topApplicants,
    required this.applicationsChart,
    required this.viewsChart,
    required this.hiringTrendChart,
    required this.applicantSources,
    required this.conversionRate,
    required this.interviewSuccessRate,
    required this.recentActivity,
    required this.defaultNotes,
    required this.hiringManager,
    required this.recruiter,
    required this.referenceNumber,
    required this.vacancies,
  });

  final String id;
  final String title;
  final String department;
  final String company;
  final String location;
  final String workMode;
  final String employmentType;
  final String postedDate;
  final String deadline;
  final String salary;
  final String experience;
  final String education;
  final JobStatus status;
  final String description;
  final List<String> responsibilities;
  final List<String> skills;
  final List<String> benefits;
  final List<JobSummaryRow> summaryRows;
  final List<HiringTeamMember> hiringTeam;
  final List<ApplicationStat> applicationStats;
  final List<PipelineStageDetail> pipeline;
  final List<TopApplicantDetail> topApplicants;
  final List<double> applicationsChart;
  final List<double> viewsChart;
  final List<double> hiringTrendChart;
  final Map<String, double> applicantSources;
  final double conversionRate;
  final double interviewSuccessRate;
  final List<JobActivityEntry> recentActivity;
  final String defaultNotes;
  final String hiringManager;
  final String recruiter;
  final String referenceNumber;
  final int vacancies;
}
