import 'package:flutter/material.dart';

import '../../dashboard/data/dashboard_models.dart';

/// More menu actions for resume viewer.
enum ResumeViewerMenuAction {
  fullscreen,
  exportPdf,
  emailResume,
  saveOffline,
  archive,
  delete,
  cancel,
}

extension ResumeViewerMenuActionLabel on ResumeViewerMenuAction {
  String get label => switch (this) {
        ResumeViewerMenuAction.fullscreen => 'Open in Full Screen',
        ResumeViewerMenuAction.exportPdf => 'Export PDF',
        ResumeViewerMenuAction.emailResume => 'Email Resume',
        ResumeViewerMenuAction.saveOffline => 'Save Offline',
        ResumeViewerMenuAction.archive => 'Archive Resume',
        ResumeViewerMenuAction.delete => 'Delete Resume',
        ResumeViewerMenuAction.cancel => 'Cancel',
      };

  IconData get icon => switch (this) {
        ResumeViewerMenuAction.fullscreen => Icons.fullscreen_rounded,
        ResumeViewerMenuAction.exportPdf => Icons.upload_file_outlined,
        ResumeViewerMenuAction.emailResume => Icons.email_outlined,
        ResumeViewerMenuAction.saveOffline => Icons.offline_pin_outlined,
        ResumeViewerMenuAction.archive => Icons.archive_outlined,
        ResumeViewerMenuAction.delete => Icons.delete_outline_rounded,
        ResumeViewerMenuAction.cancel => Icons.close_rounded,
      };

  bool get isDestructive =>
      this == ResumeViewerMenuAction.delete ||
      this == ResumeViewerMenuAction.archive;
}

/// AI resume insight scores.
class ResumeAiScores {
  const ResumeAiScores({
    required this.overall,
    required this.skillsCoverage,
    required this.experienceQuality,
    required this.educationScore,
    required this.communicationScore,
    required this.formattingScore,
    required this.strengths,
    required this.suggestions,
  });

  final int overall;
  final int skillsCoverage;
  final int experienceQuality;
  final int educationScore;
  final int communicationScore;
  final int formattingScore;
  final List<String> strengths;
  final List<String> suggestions;
}

/// Resume file metadata for viewer.
class ResumeFileMeta {
  const ResumeFileMeta({
    required this.fileName,
    required this.displayVersion,
    required this.fileSize,
    required this.pageCount,
    required this.fileType,
    required this.lastUpdated,
    required this.uploadedBy,
    required this.uploadedDate,
  });

  final String fileName;
  final String displayVersion;
  final String fileSize;
  final int pageCount;
  final String fileType;
  final String lastUpdated;
  final String uploadedBy;
  final String uploadedDate;
}

/// Work experience line on resume viewer.
class ResumeExperienceEntry {
  const ResumeExperienceEntry({
    required this.role,
    required this.company,
    required this.duration,
  });

  final String role;
  final String company;
  final String duration;
}

/// Education on resume viewer.
class ResumeEducationEntry {
  const ResumeEducationEntry({
    required this.degree,
    required this.institution,
    required this.graduation,
  });

  final String degree;
  final String institution;
  final String graduation;
}

/// Activity timeline entry.
class ResumeActivityEntry {
  const ResumeActivityEntry({
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;
}

/// Complete resume viewer view model.
class ResumeViewerViewModel {
  const ResumeViewerViewModel({
    required this.candidateId,
    required this.name,
    required this.initials,
    required this.position,
    required this.experience,
    required this.matchScore,
    required this.status,
    required this.avatarColor,
    required this.file,
    required this.aiScores,
    required this.skills,
    required this.workExperience,
    required this.education,
    required this.certifications,
    required this.defaultNotes,
    required this.activity,
    required this.hasResume,
  });

  final String candidateId;
  final String name;
  final String initials;
  final String position;
  final String experience;
  final int matchScore;
  final ApplicantStatus status;
  final Color avatarColor;
  final ResumeFileMeta file;
  final ResumeAiScores aiScores;
  final List<String> skills;
  final List<ResumeExperienceEntry> workExperience;
  final ResumeEducationEntry education;
  final List<String> certifications;
  final String defaultNotes;
  final List<ResumeActivityEntry> activity;
  final bool hasResume;
}

/// PDF viewer fit mode.
enum ResumePdfFitMode { width, page }
