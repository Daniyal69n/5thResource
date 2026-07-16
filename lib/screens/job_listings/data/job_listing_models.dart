import 'package:flutter/material.dart';

import '../../dashboard/data/dashboard_models.dart';

/// Work arrangement for a job posting.
enum WorkMode { remote, hybrid, onsite }

extension WorkModeLabel on WorkMode {
  String get label => switch (this) {
        WorkMode.remote => 'Remote',
        WorkMode.hybrid => 'Hybrid',
        WorkMode.onsite => 'Onsite',
      };
}

/// Filter chip options for the job listings screen.
enum JobListFilter {
  all,
  active,
  closed,
  draft,
  remote,
  hybrid,
  onsite,
  newest,
  oldest,
  highSalary,
}

extension JobListFilterLabel on JobListFilter {
  String get label => switch (this) {
        JobListFilter.all => 'All Jobs',
        JobListFilter.active => 'Active',
        JobListFilter.closed => 'Closed',
        JobListFilter.draft => 'Draft',
        JobListFilter.remote => 'Remote',
        JobListFilter.hybrid => 'Hybrid',
        JobListFilter.onsite => 'Onsite',
        JobListFilter.newest => 'Newest',
        JobListFilter.oldest => 'Oldest',
        JobListFilter.highSalary => 'High Salary',
      };
}

/// Summary statistic for job listings header cards.
class JobSummaryStat {
  const JobSummaryStat({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final int value;
  final IconData icon;
  final Color color;
}

/// Full job listing model for the jobs management screen.
class JobListing {
  const JobListing({
    required this.id,
    required this.title,
    required this.company,
    required this.department,
    required this.location,
    required this.employmentType,
    required this.workMode,
    required this.salary,
    required this.salaryMin,
    required this.experience,
    required this.applicants,
    required this.deadline,
    required this.postedDate,
    required this.status,
  });

  final String id;
  final String title;
  final String company;
  final String department;
  final String location;
  final String employmentType;
  final WorkMode workMode;
  final String salary;
  final int salaryMin;
  final String experience;
  final int applicants;
  final String deadline;
  final DateTime postedDate;
  final JobStatus status;

  JobListing copyWith({JobStatus? status}) {
    return JobListing(
      id: id,
      title: title,
      company: company,
      department: department,
      location: location,
      employmentType: employmentType,
      workMode: workMode,
      salary: salary,
      salaryMin: salaryMin,
      experience: experience,
      applicants: applicants,
      deadline: deadline,
      postedDate: postedDate,
      status: status ?? this.status,
    );
  }
}

/// Actions available for a job listing card.
enum JobListingAction {
  viewDetails,
  edit,
  duplicate,
  close,
  delete,
  share,
  cancel,
}

extension JobListingActionLabel on JobListingAction {
  String get label => switch (this) {
        JobListingAction.viewDetails => 'View Details',
        JobListingAction.edit => 'Edit Job',
        JobListingAction.duplicate => 'Duplicate',
        JobListingAction.close => 'Close Job',
        JobListingAction.delete => 'Delete Job',
        JobListingAction.share => 'Share Job',
        JobListingAction.cancel => 'Cancel',
      };

  IconData get icon => switch (this) {
        JobListingAction.viewDetails => Icons.visibility_outlined,
        JobListingAction.edit => Icons.edit_outlined,
        JobListingAction.duplicate => Icons.copy_outlined,
        JobListingAction.close => Icons.lock_outline_rounded,
        JobListingAction.delete => Icons.delete_outline_rounded,
        JobListingAction.share => Icons.share_outlined,
        JobListingAction.cancel => Icons.close_rounded,
      };

  bool get isDestructive =>
      this == JobListingAction.delete || this == JobListingAction.close;
}
