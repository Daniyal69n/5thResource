import 'package:flutter/material.dart';

import '../../dashboard/data/dashboard_models.dart';

/// Filter chips for applicants list.
enum ApplicantListFilter {
  all,
  newApplications,
  reviewed,
  shortlisted,
  interview,
  rejected,
  hired,
}

extension ApplicantListFilterLabel on ApplicantListFilter {
  String get label => switch (this) {
        ApplicantListFilter.all => 'All',
        ApplicantListFilter.newApplications => 'New',
        ApplicantListFilter.reviewed => 'Reviewed',
        ApplicantListFilter.shortlisted => 'Shortlisted',
        ApplicantListFilter.interview => 'Interview',
        ApplicantListFilter.rejected => 'Rejected',
        ApplicantListFilter.hired => 'Hired',
      };
}

/// Sort options for applicants.
enum ApplicantSortOption {
  newest,
  oldest,
  highestMatch,
  experience,
}

extension ApplicantSortOptionLabel on ApplicantSortOption {
  String get label => switch (this) {
        ApplicantSortOption.newest => 'Newest',
        ApplicantSortOption.oldest => 'Oldest',
        ApplicantSortOption.highestMatch => 'Highest Match',
        ApplicantSortOption.experience => 'Experience',
      };
}

/// Popup / sheet actions for an applicant.
enum ApplicantAction {
  shortlist,
  scheduleInterview,
  reject,
  hire,
  downloadResume,
  viewNotes,
  viewProfile,
  message,
  resume,
  cancel,
}

extension ApplicantActionLabel on ApplicantAction {
  String get label => switch (this) {
        ApplicantAction.shortlist => 'Shortlist',
        ApplicantAction.scheduleInterview => 'Schedule Interview',
        ApplicantAction.reject => 'Reject',
        ApplicantAction.hire => 'Hire Candidate',
        ApplicantAction.downloadResume => 'Download Resume',
        ApplicantAction.viewNotes => 'View Notes',
        ApplicantAction.viewProfile => 'View Profile',
        ApplicantAction.message => 'Message',
        ApplicantAction.resume => 'Resume',
        ApplicantAction.cancel => 'Cancel',
      };

  IconData get icon => switch (this) {
        ApplicantAction.shortlist => Icons.star_outline_rounded,
        ApplicantAction.scheduleInterview => Icons.event_outlined,
        ApplicantAction.reject => Icons.cancel_outlined,
        ApplicantAction.hire => Icons.verified_outlined,
        ApplicantAction.downloadResume => Icons.download_outlined,
        ApplicantAction.viewNotes => Icons.note_outlined,
        ApplicantAction.viewProfile => Icons.person_outline_rounded,
        ApplicantAction.message => Icons.chat_bubble_outline_rounded,
        ApplicantAction.resume => Icons.description_outlined,
        ApplicantAction.cancel => Icons.close_rounded,
      };

  bool get isDestructive =>
      this == ApplicantAction.reject;
}

/// Summary stat tile for applicants screen.
class ApplicantSummaryStat {
  const ApplicantSummaryStat({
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

/// Match score breakdown for a candidate.
class ApplicantMatchBreakdown {
  const ApplicantMatchBreakdown({
    required this.overall,
    required this.skills,
    required this.experience,
    required this.education,
  });

  final int overall;
  final int skills;
  final int experience;
  final int education;
}

/// Activity timeline entry on applicant card.
class ApplicantActivityEntry {
  const ApplicantActivityEntry({
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;
}

/// Full applicant record for list screen.
class ApplicantRecord {
  const ApplicantRecord({
    required this.id,
    required this.name,
    required this.initials,
    required this.position,
    required this.experience,
    required this.experienceYears,
    required this.company,
    required this.location,
    required this.appliedDate,
    required this.expectedSalary,
    required this.matchScore,
    required this.status,
    required this.avatarColor,
    required this.email,
    required this.skills,
    required this.education,
    required this.availability,
    required this.match,
    required this.activity,
    this.isNew = false,
  });

  final String id;
  final String name;
  final String initials;
  final String position;
  final String experience;
  final int experienceYears;
  final String company;
  final String location;
  final String appliedDate;
  final String expectedSalary;
  final int matchScore;
  final ApplicantStatus status;
  final Color avatarColor;
  final String email;
  final List<String> skills;
  final String education;
  final String availability;
  final ApplicantMatchBreakdown match;
  final List<ApplicantActivityEntry> activity;
  final bool isNew;

  ApplicantRecord copyWith({
    ApplicantStatus? status,
    bool? isNew,
  }) {
    return ApplicantRecord(
      id: id,
      name: name,
      initials: initials,
      position: position,
      experience: experience,
      experienceYears: experienceYears,
      company: company,
      location: location,
      appliedDate: appliedDate,
      expectedSalary: expectedSalary,
      matchScore: matchScore,
      status: status ?? this.status,
      avatarColor: avatarColor,
      email: email,
      skills: skills,
      education: education,
      availability: availability,
      match: match,
      activity: activity,
      isNew: isNew ?? this.isNew,
    );
  }
}

/// Advanced filter state from bottom sheet.
class ApplicantAdvancedFilters {
  const ApplicantAdvancedFilters({
    this.experience,
    this.location,
    this.education,
    this.skill,
    this.salary,
    this.availability,
    this.applicationDate,
    this.minMatchScore,
    this.sort = ApplicantSortOption.newest,
  });

  final String? experience;
  final String? location;
  final String? education;
  final String? skill;
  final String? salary;
  final String? availability;
  final String? applicationDate;
  final int? minMatchScore;
  final ApplicantSortOption sort;

  ApplicantAdvancedFilters copyWith({
    String? experience,
    String? location,
    String? education,
    String? skill,
    String? salary,
    String? availability,
    String? applicationDate,
    int? minMatchScore,
    ApplicantSortOption? sort,
  }) {
    return ApplicantAdvancedFilters(
      experience: experience ?? this.experience,
      location: location ?? this.location,
      education: education ?? this.education,
      skill: skill ?? this.skill,
      salary: salary ?? this.salary,
      availability: availability ?? this.availability,
      applicationDate: applicationDate ?? this.applicationDate,
      minMatchScore: minMatchScore ?? this.minMatchScore,
      sort: sort ?? this.sort,
    );
  }

  bool get hasActiveFilters =>
      experience != null ||
      location != null ||
      education != null ||
      skill != null ||
      salary != null ||
      availability != null ||
      applicationDate != null ||
      minMatchScore != null;
}
