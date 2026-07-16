import 'package:flutter/material.dart';

import '../../applicants/data/applicants_models.dart';
import '../../dashboard/data/dashboard_models.dart';

/// Kanban column stages for the recruitment pipeline.
enum PipelineKanbanStage {
  applied,
  resumeReview,
  shortlisted,
  technicalInterview,
  hrInterview,
  offerSent,
  hired,
  rejected,
}

extension PipelineKanbanStageX on PipelineKanbanStage {
  String get label => switch (this) {
        PipelineKanbanStage.applied => 'Applied',
        PipelineKanbanStage.resumeReview => 'Resume Review',
        PipelineKanbanStage.shortlisted => 'Shortlisted',
        PipelineKanbanStage.technicalInterview => 'Technical Interview',
        PipelineKanbanStage.hrInterview => 'HR Interview',
        PipelineKanbanStage.offerSent => 'Offer Sent',
        PipelineKanbanStage.hired => 'Hired',
        PipelineKanbanStage.rejected => 'Rejected',
      };

  IconData get icon => switch (this) {
        PipelineKanbanStage.applied => Icons.inbox_outlined,
        PipelineKanbanStage.resumeReview => Icons.description_outlined,
        PipelineKanbanStage.shortlisted => Icons.star_outline_rounded,
        PipelineKanbanStage.technicalInterview => Icons.code_rounded,
        PipelineKanbanStage.hrInterview => Icons.groups_outlined,
        PipelineKanbanStage.offerSent => Icons.mail_outline_rounded,
        PipelineKanbanStage.hired => Icons.verified_outlined,
        PipelineKanbanStage.rejected => Icons.cancel_outlined,
      };

  Color headerColor(Color Function() primary, Color info, Color warning,
      Color accent, Color success, Color error) {
    return switch (this) {
      PipelineKanbanStage.applied => primary(),
      PipelineKanbanStage.resumeReview => info,
      PipelineKanbanStage.shortlisted => warning,
      PipelineKanbanStage.technicalInterview => accent,
      PipelineKanbanStage.hrInterview => primary(),
      PipelineKanbanStage.offerSent => primary(),
      PipelineKanbanStage.hired => success,
      PipelineKanbanStage.rejected => error,
    };
  }

  ApplicantStatus toApplicantStatus() => switch (this) {
        PipelineKanbanStage.applied => ApplicantStatus.reviewed,
        PipelineKanbanStage.resumeReview => ApplicantStatus.reviewed,
        PipelineKanbanStage.shortlisted => ApplicantStatus.shortlisted,
        PipelineKanbanStage.technicalInterview ||
        PipelineKanbanStage.hrInterview =>
          ApplicantStatus.interviewScheduled,
        PipelineKanbanStage.offerSent => ApplicantStatus.shortlisted,
        PipelineKanbanStage.hired => ApplicantStatus.hired,
        PipelineKanbanStage.rejected => ApplicantStatus.rejected,
      };
}

/// Candidate on the kanban board.
class RecruitmentBoardCandidate {
  const RecruitmentBoardCandidate({
    required this.id,
    required this.record,
    required this.stage,
  });

  final String id;
  final ApplicantRecord record;
  final PipelineKanbanStage stage;

  RecruitmentBoardCandidate copyWith({
    ApplicantRecord? record,
    PipelineKanbanStage? stage,
  }) {
    return RecruitmentBoardCandidate(
      id: id,
      record: record ?? this.record,
      stage: stage ?? this.stage,
    );
  }
}

/// Funnel stage for pipeline overview strip.
class PipelineOverviewStage {
  const PipelineOverviewStage({
    required this.label,
    required this.count,
    required this.icon,
    required this.progress,
  });

  final String label;
  final int count;
  final IconData icon;
  final double progress;
}

/// Recruitment analytics summary cards.
class RecruitmentAnalyticsSummary {
  const RecruitmentAnalyticsSummary({
    required this.applications,
    required this.resumeReviewed,
    required this.interviews,
    required this.offers,
    required this.hired,
    required this.rejected,
  });

  final int applications;
  final int resumeReviewed;
  final int interviews;
  final int offers;
  final int hired;
  final int rejected;
}

/// Activity timeline entry.
class RecruitmentActivityEntry {
  const RecruitmentActivityEntry({
    required this.message,
    required this.when,
    required this.icon,
    required this.color,
  });

  final String message;
  final String when;
  final IconData icon;
  final Color color;
}

/// Filter state for board search.
class RecruitmentFilterState {
  const RecruitmentFilterState({
    this.query = '',
    this.experience,
    this.location,
    this.skill,
    this.stage,
    this.education,
    this.minMatchScore = 0,
    this.availability,
  });

  final String query;
  final String? experience;
  final String? location;
  final String? skill;
  final PipelineKanbanStage? stage;
  final String? education;
  final int minMatchScore;
  final String? availability;

  bool get hasActiveFilters =>
      query.isNotEmpty ||
      experience != null ||
      location != null ||
      skill != null ||
      stage != null ||
      education != null ||
      minMatchScore > 0 ||
      availability != null;

  RecruitmentFilterState copyWith({
    String? query,
    String? experience,
    String? location,
    String? skill,
    PipelineKanbanStage? stage,
    String? education,
    int? minMatchScore,
    String? availability,
    bool clearExperience = false,
    bool clearLocation = false,
    bool clearSkill = false,
    bool clearStage = false,
    bool clearEducation = false,
    bool clearAvailability = false,
  }) {
    return RecruitmentFilterState(
      query: query ?? this.query,
      experience: clearExperience ? null : (experience ?? this.experience),
      location: clearLocation ? null : (location ?? this.location),
      skill: clearSkill ? null : (skill ?? this.skill),
      stage: clearStage ? null : (stage ?? this.stage),
      education: clearEducation ? null : (education ?? this.education),
      minMatchScore: minMatchScore ?? this.minMatchScore,
      availability:
          clearAvailability ? null : (availability ?? this.availability),
    );
  }

  static const empty = RecruitmentFilterState();
}

/// Quick actions from candidate sheet.
enum RecruitmentQuickAction {
  viewProfile,
  downloadResume,
  shortlist,
  scheduleInterview,
  reject,
  hire,
  sendEmail,
  message,
}

extension RecruitmentQuickActionLabel on RecruitmentQuickAction {
  String get label => switch (this) {
        RecruitmentQuickAction.viewProfile => 'View Profile',
        RecruitmentQuickAction.downloadResume => 'Download Resume',
        RecruitmentQuickAction.shortlist => 'Shortlist Candidate',
        RecruitmentQuickAction.scheduleInterview => 'Schedule Interview',
        RecruitmentQuickAction.reject => 'Reject Candidate',
        RecruitmentQuickAction.hire => 'Hire Candidate',
        RecruitmentQuickAction.sendEmail => 'Send Email',
        RecruitmentQuickAction.message => 'Message',
      };

  IconData get icon => switch (this) {
        RecruitmentQuickAction.viewProfile => Icons.person_outline_rounded,
        RecruitmentQuickAction.downloadResume => Icons.download_outlined,
        RecruitmentQuickAction.shortlist => Icons.star_outline_rounded,
        RecruitmentQuickAction.scheduleInterview => Icons.event_outlined,
        RecruitmentQuickAction.reject => Icons.cancel_outlined,
        RecruitmentQuickAction.hire => Icons.verified_outlined,
        RecruitmentQuickAction.sendEmail => Icons.email_outlined,
        RecruitmentQuickAction.message => Icons.chat_bubble_outline_rounded,
      };
}

enum RecruitmentMenuAction {
  exportPipeline,
  shareReport,
  refresh,
  settings,
  cancel,
}
