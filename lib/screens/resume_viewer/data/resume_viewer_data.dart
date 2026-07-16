import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../applicants/data/applicants_models.dart';
import '../../applicant_details/data/applicant_details_data.dart';
import '../../applicant_details/data/applicant_details_models.dart';
import 'resume_viewer_models.dart';

/// Static copy and resume viewer factory.
abstract final class ResumeViewerData {
  static const String screenTitle = 'Resume Viewer';
  static const String infoTitle = 'Resume Information';
  static const String aiTitle = 'AI Resume Insights';
  static const String skillsTitle = 'Key Skills';
  static const String experienceTitle = 'Work Experience';
  static const String educationTitle = 'Education';
  static const String certificationsTitle = 'Certifications';
  static const String notesTitle = 'Recruiter Notes';
  static const String activityTitle = 'Activity Timeline';

  static const String downloadLabel = 'Download Resume';
  static const String shareLabel = 'Share Resume';
  static const String printLabel = 'Print Resume';

  static const String emptyTitle = 'Resume Not Available';
  static const String emptySubtitle =
      'The candidate has not uploaded a resume yet.';
  static const String requestResumeLabel = 'Request Resume';

  static ResumeViewerViewModel fromApplicantRecord(
    ApplicantRecord record, {
    bool hasResume = true,
  }) {
    final details = ApplicantDetailsData.fromRecord(record);
    return fromDetails(details, hasResume: hasResume);
  }

  static ResumeViewerViewModel fromDetails(
    ApplicantDetailsViewModel details, {
    bool hasResume = true,
  }) {
    final isPrimary = details.id == 'app-1';

    return ResumeViewerViewModel(
      candidateId: details.id,
      name: details.name,
      initials: details.initials,
      position: details.position,
      experience: details.experience,
      matchScore: details.matchScore,
      status: details.status,
      avatarColor: details.avatarColor,
      hasResume: hasResume,
      file: ResumeFileMeta(
        fileName: details.resume.name,
        displayVersion: isPrimary ? 'Resume_2026.pdf' : details.resume.name,
        fileSize: isPrimary ? '2.8 MB' : details.resume.size,
        pageCount: 4,
        fileType: 'PDF',
        lastUpdated: isPrimary ? '18 July 2026' : details.dateApplied,
        uploadedBy: details.name,
        uploadedDate: isPrimary ? '18 July 2026' : details.dateApplied,
      ),
      aiScores: ResumeAiScores(
        overall: details.matchAnalysis.overall,
        skillsCoverage: details.matchAnalysis.skills,
        experienceQuality: details.matchAnalysis.experience,
        educationScore: details.matchAnalysis.education,
        communicationScore: isPrimary ? 89 : 85,
        formattingScore: isPrimary ? 95 : 88,
        strengths: isPrimary
            ? const [
                'Excellent Flutter experience',
                'Strong backend knowledge',
                'Good cloud experience',
                'Modern development stack',
              ]
            : const [
                'Relevant technical skills',
                'Clear work history',
                'Professional presentation',
              ],
        suggestions: isPrimary
            ? const [
                'Add more certifications',
                'Include GitHub contributions',
                'Expand project descriptions',
              ]
            : const [
                'Add portfolio links',
                'Include measurable achievements',
              ],
      ),
      skills: details.skills,
      workExperience: details.workExperience
          .map(
            (e) => ResumeExperienceEntry(
              role: e.role,
              company: e.company,
              duration: e.duration,
            ),
          )
          .toList(),
      education: ResumeEducationEntry(
        degree: details.education.degree,
        institution: details.education.institution,
        graduation: details.education.graduationYear,
      ),
      certifications: details.certifications,
      defaultNotes:
          'Resume reviewed — strong alignment with Senior Flutter Developer role.',
      activity: isPrimary
          ? const [
              ResumeActivityEntry(
                label: 'Resume Uploaded',
                icon: Icons.upload_file_outlined,
                color: AppColors.primary,
              ),
              ResumeActivityEntry(
                label: 'Resume Reviewed',
                icon: Icons.visibility_outlined,
                color: AppColors.info,
              ),
              ResumeActivityEntry(
                label: 'Resume Downloaded',
                icon: Icons.download_outlined,
                color: AppColors.accentOrange,
              ),
              ResumeActivityEntry(
                label: 'Interview Scheduled',
                icon: Icons.event_outlined,
                color: AppColors.warning,
              ),
              ResumeActivityEntry(
                label: 'Notes Added',
                icon: Icons.note_outlined,
                color: AppColors.primaryLight,
              ),
            ]
          : details.timeline
              .map(
                (e) => ResumeActivityEntry(
                  label: e.label,
                  icon: e.icon,
                  color: e.color,
                ),
              )
              .toList(),
    );
  }

  static List<ResumeInfoRow> infoRows(ResumeViewerViewModel vm) => [
        ResumeInfoRow('File Name', vm.file.fileName, Icons.insert_drive_file_outlined),
        ResumeInfoRow('File Size', vm.file.fileSize, Icons.sd_storage_outlined),
        ResumeInfoRow('Pages', '${vm.file.pageCount}', Icons.layers_outlined),
        ResumeInfoRow('File Type', vm.file.fileType, Icons.picture_as_pdf_outlined),
        ResumeInfoRow('Last Updated', vm.file.lastUpdated, Icons.update_outlined),
        ResumeInfoRow('Uploaded By', vm.file.uploadedBy, Icons.person_outline_rounded),
      ];
}

class ResumeInfoRow {
  const ResumeInfoRow(this.label, this.value, this.icon);
  final String label;
  final String value;
  final IconData icon;
}
