import 'package:flutter/material.dart';

import '../../dashboard/data/dashboard_models.dart';

/// More menu actions for applicant details.
enum ApplicantDetailsMenuAction {
  share,
  downloadResume,
  exportProfile,
  archive,
  delete,
  cancel,
}

extension ApplicantDetailsMenuActionLabel on ApplicantDetailsMenuAction {
  String get label => switch (this) {
        ApplicantDetailsMenuAction.share => 'Share Candidate',
        ApplicantDetailsMenuAction.downloadResume => 'Download Resume',
        ApplicantDetailsMenuAction.exportProfile => 'Export Profile',
        ApplicantDetailsMenuAction.archive => 'Archive Candidate',
        ApplicantDetailsMenuAction.delete => 'Delete Application',
        ApplicantDetailsMenuAction.cancel => 'Cancel',
      };

  IconData get icon => switch (this) {
        ApplicantDetailsMenuAction.share => Icons.share_outlined,
        ApplicantDetailsMenuAction.downloadResume => Icons.download_outlined,
        ApplicantDetailsMenuAction.exportProfile => Icons.upload_file_outlined,
        ApplicantDetailsMenuAction.archive => Icons.archive_outlined,
        ApplicantDetailsMenuAction.delete => Icons.delete_outline_rounded,
        ApplicantDetailsMenuAction.cancel => Icons.close_rounded,
      };

  bool get isDestructive =>
      this == ApplicantDetailsMenuAction.delete ||
      this == ApplicantDetailsMenuAction.archive;
}

/// Key-value profile info row.
class ApplicantInfoRow {
  const ApplicantInfoRow({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;
}

/// Work experience timeline entry.
class WorkExperienceEntry {
  const WorkExperienceEntry({
    required this.role,
    required this.company,
    required this.duration,
    required this.location,
    required this.description,
    required this.logoIcon,
    required this.logoColor,
  });

  final String role;
  final String company;
  final String duration;
  final String location;
  final String description;
  final IconData logoIcon;
  final Color logoColor;
}

/// Education record.
class EducationEntry {
  const EducationEntry({
    required this.degree,
    required this.institution,
    required this.graduationYear,
    required this.cgpa,
  });

  final String degree;
  final String institution;
  final String graduationYear;
  final String cgpa;
}

/// Project portfolio entry.
class ProjectEntry {
  const ProjectEntry({
    required this.title,
    required this.description,
    required this.technologies,
    required this.githubUrl,
  });

  final String title;
  final String description;
  final List<String> technologies;
  final String githubUrl;
}

/// Resume file metadata.
class ResumeFileInfo {
  const ResumeFileInfo({
    required this.name,
    required this.size,
  });

  final String name;
  final String size;
}

/// Extended match scores including culture.
class ApplicantMatchAnalysis {
  const ApplicantMatchAnalysis({
    required this.overall,
    required this.skills,
    required this.experience,
    required this.education,
    required this.culture,
  });

  final int overall;
  final int skills;
  final int experience;
  final int education;
  final int culture;
}

/// Hiring pipeline stage.
class HiringPipelineStage {
  const HiringPipelineStage({
    required this.label,
    required this.isCompleted,
    required this.isCurrent,
  });

  final String label;
  final bool isCompleted;
  final bool isCurrent;
}

/// Interview history entry.
class InterviewHistoryEntry {
  const InterviewHistoryEntry({
    required this.title,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.icon,
  });

  final String title;
  final String date;
  final String status;
  final Color statusColor;
  final IconData icon;
}

/// Attachment document.
class AttachmentFile {
  const AttachmentFile({
    required this.name,
    required this.size,
    required this.icon,
    required this.color,
  });

  final String name;
  final String size;
  final IconData icon;
  final Color color;
}

/// Activity timeline entry.
class ApplicantTimelineEntry {
  const ApplicantTimelineEntry({
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;
}

/// Complete applicant details view model.
class ApplicantDetailsViewModel {
  const ApplicantDetailsViewModel({
    required this.id,
    required this.name,
    required this.initials,
    required this.position,
    required this.company,
    required this.location,
    required this.experience,
    required this.expectedSalary,
    required this.availability,
    required this.matchScore,
    required this.status,
    required this.avatarColor,
    required this.email,
    required this.phone,
    required this.linkedIn,
    required this.portfolio,
    required this.github,
    required this.nationality,
    required this.address,
    required this.languages,
    required this.dateApplied,
    required this.professionalSummary,
    required this.workExperience,
    required this.education,
    required this.skills,
    required this.certifications,
    required this.projects,
    required this.resume,
    required this.matchAnalysis,
    required this.pipeline,
    required this.interviews,
    required this.defaultNotes,
    required this.attachments,
    required this.timeline,
  });

  final String id;
  final String name;
  final String initials;
  final String position;
  final String company;
  final String location;
  final String experience;
  final String expectedSalary;
  final String availability;
  final int matchScore;
  final ApplicantStatus status;
  final Color avatarColor;
  final String email;
  final String phone;
  final String linkedIn;
  final String portfolio;
  final String github;
  final String nationality;
  final String address;
  final String languages;
  final String dateApplied;
  final String professionalSummary;
  final List<WorkExperienceEntry> workExperience;
  final EducationEntry education;
  final List<String> skills;
  final List<String> certifications;
  final List<ProjectEntry> projects;
  final ResumeFileInfo resume;
  final ApplicantMatchAnalysis matchAnalysis;
  final List<HiringPipelineStage> pipeline;
  final List<InterviewHistoryEntry> interviews;
  final String defaultNotes;
  final List<AttachmentFile> attachments;
  final List<ApplicantTimelineEntry> timeline;
}
