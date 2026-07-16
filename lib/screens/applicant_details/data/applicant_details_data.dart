import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../applicants/data/applicants_models.dart';
import '../../dashboard/data/dashboard_models.dart';
import 'applicant_details_models.dart';

/// Static copy and applicant details factory.
abstract final class ApplicantDetailsData {
  static const String screenTitle = 'Applicant Details';
  static const String profileInfoTitle = 'Profile Information';
  static const String summaryTitle = 'Professional Summary';
  static const String experienceTitle = 'Work Experience';
  static const String educationTitle = 'Education';
  static const String skillsTitle = 'Technical Skills';
  static const String certificationsTitle = 'Certifications';
  static const String projectsTitle = 'Projects';
  static const String resumeTitle = 'Resume';
  static const String matchTitle = 'Match Analysis';
  static const String pipelineTitle = 'Hiring Pipeline';
  static const String interviewsTitle = 'Interview History';
  static const String notesTitle = 'Recruiter Notes';
  static const String attachmentsTitle = 'Attachments';
  static const String activityTitle = 'Activity Timeline';

  static const String scheduleInterviewLabel = 'Schedule Interview';
  static const String shortlistLabel = 'Shortlist Candidate';
  static const String rejectLabel = 'Reject Candidate';
  static const String hireLabel = 'Mark as Hired';

  static ApplicantDetailsViewModel fromRecord(ApplicantRecord record) {
    final isPrimary = record.id == 'app-1';
    final match = record.match;

    return ApplicantDetailsViewModel(
      id: record.id,
      name: record.name,
      initials: record.initials,
      position: record.position,
      company: record.company,
      location: isPrimary ? 'Islamabad, Pakistan' : record.location,
      experience: isPrimary ? '5 Years' : '${record.experienceYears} Years',
      expectedSalary: record.expectedSalary,
      availability: record.availability,
      matchScore: record.matchScore,
      status: isPrimary ? ApplicantStatus.shortlisted : record.status,
      avatarColor: record.avatarColor,
      email: record.email,
      phone: isPrimary ? '+92 300 1234567' : '+92 300 9876543',
      linkedIn: 'linkedin.com/in/${record.name.toLowerCase().replaceAll(' ', '')}',
      portfolio: '${record.name.toLowerCase().replaceAll(' ', '')}.dev',
      github: 'github.com/${record.name.toLowerCase().replaceAll(' ', '')}',
      nationality: 'Pakistani',
      address: isPrimary
          ? 'F-8 Markaz, Islamabad, Pakistan'
          : '${record.location}, Pakistan',
      languages: 'English, Urdu',
      dateApplied: record.appliedDate,
      professionalSummary: isPrimary
          ? 'Results-driven Senior Flutter Developer with 5+ years of experience building '
              'high-performance cross-platform mobile applications for enterprise clients. '
              'Expert in clean architecture, BLoC state management, REST API integration, '
              'and Firebase backends. Proven track record of leading development teams, '
              'mentoring junior developers, and delivering scalable solutions that improve '
              'user engagement and business outcomes. Passionate about writing maintainable '
              'code and staying current with the latest Flutter ecosystem advancements.'
          : 'Experienced ${record.position} with strong skills in mobile development, '
              'collaborative teamwork, and delivering production-ready applications. '
              'Committed to writing clean, testable code and contributing to agile '
              'development processes across the full software development lifecycle.',
      workExperience: isPrimary ? _aliExperience : _genericExperience(record),
      education: isPrimary
          ? const EducationEntry(
              degree: 'Bachelor of Computer Science',
              institution: 'Capital University of Science & Technology',
              graduationYear: '2026',
              cgpa: '3.65',
            )
          : EducationEntry(
              degree: record.education,
              institution: 'National University',
              graduationYear: '2022',
              cgpa: '3.40',
            ),
      skills: isPrimary
          ? const [
              'Flutter', 'Dart', 'Firebase', 'REST API', 'Node.js', 'Python',
              'Git', 'Docker', 'AWS', 'Azure', 'Machine Learning', 'TensorFlow',
              'Clean Architecture', 'CI/CD',
            ]
          : record.skills,
      certifications: isPrimary
          ? const [
              'Google Associate Android Developer',
              'AWS Cloud Practitioner',
              'Microsoft Azure Fundamentals',
              'Flutter Advanced Development',
            ]
          : const ['Flutter Development Certificate'],
      projects: isPrimary ? _aliProjects : _genericProjects(record),
      resume: ResumeFileInfo(
        name: '${record.name.replaceAll(' ', '_')}_Resume.pdf',
        size: '2.5 MB',
      ),
      matchAnalysis: ApplicantMatchAnalysis(
        overall: match.overall,
        skills: match.skills,
        experience: match.experience,
        education: match.education,
        culture: isPrimary ? 89 : 85,
      ),
      pipeline: pipelineForStatus(
        isPrimary ? ApplicantStatus.shortlisted : record.status,
      ),
      interviews: isPrimary
          ? const [
              InterviewHistoryEntry(
                title: 'Technical Interview',
                date: '20 July 2026',
                status: 'Passed',
                statusColor: AppColors.success,
                icon: Icons.videocam_outlined,
              ),
              InterviewHistoryEntry(
                title: 'HR Interview',
                date: '23 July 2026',
                status: 'Upcoming',
                statusColor: AppColors.warning,
                icon: Icons.people_outline_rounded,
              ),
            ]
          : const [],
      defaultNotes: isPrimary
          ? 'Strong Flutter candidate with excellent technical skills. Recommended for '
              'technical interview. Salary expectations align with budget. Available immediately.'
          : 'Review pending. Evaluate skills match and schedule initial screening call.',
      attachments: const [
        AttachmentFile(
          name: 'Resume.pdf',
          size: '2.5 MB',
          icon: Icons.picture_as_pdf_outlined,
          color: AppColors.error,
        ),
        AttachmentFile(
          name: 'CoverLetter.pdf',
          size: '1.2 MB',
          icon: Icons.description_outlined,
          color: AppColors.info,
        ),
        AttachmentFile(
          name: 'Certificates.zip',
          size: '4.8 MB',
          icon: Icons.folder_zip_outlined,
          color: AppColors.warning,
        ),
        AttachmentFile(
          name: 'Portfolio.pdf',
          size: '3.1 MB',
          icon: Icons.collections_bookmark_outlined,
          color: AppColors.primary,
        ),
      ],
      timeline: isPrimary
          ? const [
              ApplicantTimelineEntry(
                label: 'Applied',
                icon: Icons.person_add_outlined,
                color: AppColors.primary,
              ),
              ApplicantTimelineEntry(
                label: 'Resume Reviewed',
                icon: Icons.description_outlined,
                color: AppColors.info,
              ),
              ApplicantTimelineEntry(
                label: 'Shortlisted',
                icon: Icons.star_outline_rounded,
                color: AppColors.warning,
              ),
              ApplicantTimelineEntry(
                label: 'Interview Scheduled',
                icon: Icons.event_outlined,
                color: AppColors.accentOrange,
              ),
              ApplicantTimelineEntry(
                label: 'Recruiter Added Notes',
                icon: Icons.note_outlined,
                color: AppColors.primaryLight,
              ),
            ]
          : record.activity
              .map(
                (a) => ApplicantTimelineEntry(
                  label: a.label,
                  icon: a.icon,
                  color: a.color,
                ),
              )
              .toList(),
    );
  }

  static List<WorkExperienceEntry> get _aliExperience => const [
        WorkExperienceEntry(
          role: 'Senior Flutter Developer',
          company: 'Systems Limited',
          duration: '2024 - Present',
          location: 'Islamabad, Pakistan',
          description:
              'Lead Flutter development for enterprise recruitment platform. '
              'Architected clean architecture solutions, mentored team of 4 developers.',
          logoIcon: Icons.business_rounded,
          logoColor: AppColors.primary,
        ),
        WorkExperienceEntry(
          role: 'Flutter Developer',
          company: '10Pearls',
          duration: '2022 - 2024',
          location: 'Islamabad, Pakistan',
          description:
              'Built cross-platform mobile apps for fintech and healthcare clients. '
              'Integrated REST APIs, Firebase, and CI/CD pipelines.',
          logoIcon: Icons.code_rounded,
          logoColor: AppColors.info,
        ),
        WorkExperienceEntry(
          role: 'Software Engineer',
          company: 'XYZ Technologies',
          duration: '2021 - 2022',
          location: 'Rawalpindi, Pakistan',
          description:
              'Developed Android and Flutter applications. Participated in code reviews '
              'and agile sprint planning.',
          logoIcon: Icons.developer_mode_rounded,
          logoColor: AppColors.accentOrange,
        ),
      ];

  static List<WorkExperienceEntry> _genericExperience(ApplicantRecord r) => [
        WorkExperienceEntry(
          role: r.position,
          company: r.company,
          duration: '${2026 - r.experienceYears} - Present',
          location: r.location,
          description: 'Responsible for mobile application development and delivery.',
          logoIcon: Icons.business_rounded,
          logoColor: r.avatarColor,
        ),
      ];

  static List<ProjectEntry> get _aliProjects => const [
        ProjectEntry(
          title: 'Recruitment Management System',
          description:
              'Enterprise ATS platform built with Flutter and Firebase for managing '
              'job postings, applicants, and hiring pipelines.',
          technologies: ['Flutter', 'Firebase', 'BLoC'],
          githubUrl: 'github.com/alihassan/rms',
        ),
        ProjectEntry(
          title: 'AI Chatbot',
          description:
              'Intelligent customer support chatbot using NLP and TensorFlow Lite '
              'for real-time mobile responses.',
          technologies: ['Flutter', 'Python', 'TensorFlow'],
          githubUrl: 'github.com/alihassan/ai-chatbot',
        ),
        ProjectEntry(
          title: 'Hospital Management System',
          description:
              'Full-stack hospital management solution with patient records, '
              'appointments, and billing modules.',
          technologies: ['Flutter', 'Node.js', 'MongoDB'],
          githubUrl: 'github.com/alihassan/hms',
        ),
        ProjectEntry(
          title: 'E-Commerce Application',
          description:
              'Feature-rich e-commerce app with payment integration, cart management, '
              'and order tracking.',
          technologies: ['Flutter', 'REST API', 'Stripe'],
          githubUrl: 'github.com/alihassan/ecommerce',
        ),
      ];

  static List<ProjectEntry> _genericProjects(ApplicantRecord r) => [
        ProjectEntry(
          title: '${r.position} Portfolio App',
          description: 'Mobile application showcasing professional work and skills.',
          technologies: r.skills.take(3).toList(),
          githubUrl: 'github.com/${r.name.toLowerCase().replaceAll(' ', '')}',
        ),
      ];

  static List<HiringPipelineStage> pipelineForStatus(ApplicantStatus status) {
    const labels = [
      'Applied', 'Reviewed', 'Shortlisted',
      'Technical Interview', 'HR Interview', 'Offer', 'Hired',
    ];
    final index = switch (status) {
      ApplicantStatus.reviewed => 1,
      ApplicantStatus.shortlisted => 2,
      ApplicantStatus.interviewScheduled => 3,
      ApplicantStatus.hired => 6,
      ApplicantStatus.rejected => 1,
    };
    return List.generate(labels.length, (i) {
      return HiringPipelineStage(
        label: labels[i],
        isCompleted: i < index,
        isCurrent: i == index,
      );
    });
  }

  static List<ApplicantInfoRow> infoRows(ApplicantDetailsViewModel vm) => [
        ApplicantInfoRow(
          label: 'Email',
          value: vm.email,
          icon: Icons.email_outlined,
        ),
        ApplicantInfoRow(
          label: 'Phone Number',
          value: vm.phone,
          icon: Icons.phone_outlined,
        ),
        ApplicantInfoRow(
          label: 'LinkedIn',
          value: vm.linkedIn,
          icon: Icons.link_rounded,
        ),
        ApplicantInfoRow(
          label: 'Portfolio Website',
          value: vm.portfolio,
          icon: Icons.language_rounded,
        ),
        ApplicantInfoRow(
          label: 'GitHub',
          value: vm.github,
          icon: Icons.code_rounded,
        ),
        ApplicantInfoRow(
          label: 'Nationality',
          value: vm.nationality,
          icon: Icons.flag_outlined,
        ),
        ApplicantInfoRow(
          label: 'Address',
          value: vm.address,
          icon: Icons.location_on_outlined,
        ),
        ApplicantInfoRow(
          label: 'Languages',
          value: vm.languages,
          icon: Icons.translate_rounded,
        ),
        ApplicantInfoRow(
          label: 'Date Applied',
          value: vm.dateApplied,
          icon: Icons.calendar_today_outlined,
        ),
      ];
}
