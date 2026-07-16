import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../create_job/data/create_job_data.dart';
import '../../dashboard/data/dashboard_models.dart';
import '../../job_listings/data/job_listing_models.dart';
import 'edit_job_models.dart';

/// Static copy and job draft factory for edit job screen.
abstract final class EditJobData {
  static const String screenTitle = 'Edit Job';
  static const String headerTitle = 'Update Job Posting';
  static const String headerSubtitle =
      'Modify job information, requirements, and application settings '
      'before publishing changes.';

  static const String jobInfoTitle = 'Job Information';
  static const String salaryTitle = 'Salary Details';
  static const String experienceTitle = 'Experience & Education';
  static const String descriptionTitle = 'Job Description';
  static const int descriptionMinLength = 100;

  static const String responsibilitiesTitle = 'Responsibilities';
  static const String skillsTitle = 'Required Skills';
  static const String benefitsTitle = 'Benefits';
  static const String applicationTitle = 'Application Settings';
  static const String hiringTeamTitle = 'Hiring Team';
  static const String performanceTitle = 'Current Performance';
  static const String historyTitle = 'Change History';

  static const String updateLabel = 'Update Job';
  static const String saveDraftLabel = 'Save Draft';
  static const String deleteLabel = 'Delete Job';

  static const String successTitle = 'Job Updated Successfully';
  static const String successMessage =
      'All changes have been saved successfully.';
  static const String viewJobButton = 'View Job';
  static const String backToListingsButton = 'Back to Job Listings';

  static String lastUpdatedLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final updated = DateTime(date.year, date.month, date.day);
    final hour = date.hour > 12 ? date.hour - 12 : date.hour;
    final period = date.hour >= 12 ? 'PM' : 'AM';
    final minute = date.minute.toString().padLeft(2, '0');
    final time = '$hour:$minute $period';

    if (updated == today) return 'Today • $time';
    if (updated == today.subtract(const Duration(days: 1))) {
      return 'Yesterday • $time';
    }
    return '${date.day}/${date.month}/${date.year} • $time';
  }

  /// Build editable draft from a listing with rich defaults for known jobs.
  static EditJobDraft fromListing(JobListing job) {
    final defaults = _richDefaults[job.id];
    final maxSalary = defaults?.maxSalary ??
        (job.salaryMin + 100000).clamp(job.salaryMin, 9999999);

    return EditJobDraft(
      id: job.id,
      title: job.title,
      department: job.department,
      category: defaults?.category ?? 'Software Development',
      employmentType: _normalizeEmployment(job.employmentType),
      workMode: job.workMode.label,
      location: job.location,
      referenceNumber: defaults?.reference ?? 'JOB-5TH-${job.id.toUpperCase()}',
      minSalary: job.salaryMin,
      maxSalary: maxSalary,
      currency: 'PKR',
      salaryPeriod: 'Monthly',
      salaryNegotiable: defaults?.negotiable ?? false,
      minExperience: defaults?.minExp ?? '3–5 Years',
      maxExperience: defaults?.maxExp ?? '5–8 Years',
      education: defaults?.education ?? "Bachelor's",
      vacancies: defaults?.vacancies ?? 2,
      description: defaults?.description ??
          'We are looking for a talented ${job.title} to join our growing team at 5TH Resource. '
          'The ideal candidate will contribute to high-impact projects, collaborate across teams, '
          'and help deliver world-class recruitment technology solutions. '
          'This role offers excellent growth opportunities in a fast-paced, innovative environment.',
      responsibilities: defaults?.responsibilities ??
          [
            'Design and develop high-quality applications.',
            'Collaborate with cross-functional teams.',
            'Write clean, maintainable, and testable code.',
            'Participate in code reviews and mentor junior developers.',
          ],
      skills: defaults?.skills ??
          {'Flutter', 'Dart', 'Firebase', 'REST API', 'Git'},
      benefits: defaults?.benefits ??
          {
            'Health Insurance',
            'Annual Bonus',
            'Remote Work',
            'Paid Leave',
            'Laptop',
          },
      deadline: defaults?.deadline ?? DateTime(2026, 7, 25),
      maxApplicants: defaults?.maxApplicants ?? 100,
      visibility: 'Public',
      autoCloseJob: true,
      emailNotifications: true,
      recruiter: CreateJobData.recruiters.first,
      hiringManager: CreateJobData.hiringManagers.first,
      interviewPanel: {'Ali Hassan', 'Sara Khan', 'Omar Farooq'},
      status: job.status,
      lastUpdated: DateTime.now().subtract(const Duration(hours: 2)),
      performance: JobPerformanceMetrics(
        applications: job.applicants,
        profileViews: defaults?.profileViews ?? 1264,
        shortlisted: defaults?.shortlisted ?? 21,
        interviewed: defaults?.interviewed ?? 9,
        hired: defaults?.hired ?? 2,
        maxApplicants: defaults?.maxApplicants ?? 100,
      ),
      changeHistory: defaults?.history ?? _defaultHistory(),
    );
  }

  static String _normalizeEmployment(String type) {
    if (type.toLowerCase().contains('full')) return 'Full-Time';
    return type;
  }

  static List<ChangeHistoryEntry> _defaultHistory() => const [
        ChangeHistoryEntry(
          when: 'Yesterday',
          actor: 'Ahmed Khan — Recruiter',
          change: 'Salary Updated',
          icon: Icons.payments_outlined,
          color: AppColors.primary,
        ),
        ChangeHistoryEntry(
          when: '2 days ago',
          actor: 'Sara Ali — Senior Recruiter',
          change: 'Application Deadline Extended',
          icon: Icons.event_outlined,
          color: AppColors.accentOrange,
        ),
        ChangeHistoryEntry(
          when: '3 days ago',
          actor: 'Ahmed Khan — Recruiter',
          change: 'New Skill Added',
          icon: Icons.psychology_outlined,
          color: AppColors.info,
        ),
      ];
}

class _RichDefaults {
  const _RichDefaults({
    this.category,
    this.reference,
    this.maxSalary,
    this.negotiable,
    this.minExp,
    this.maxExp,
    this.education,
    this.vacancies,
    this.description,
    this.responsibilities,
    this.skills,
    this.benefits,
    this.deadline,
    this.maxApplicants,
    this.profileViews,
    this.shortlisted,
    this.interviewed,
    this.hired,
    this.history,
  });

  final String? category;
  final String? reference;
  final int? maxSalary;
  final bool? negotiable;
  final String? minExp;
  final String? maxExp;
  final String? education;
  final int? vacancies;
  final String? description;
  final List<String>? responsibilities;
  final Set<String>? skills;
  final Set<String>? benefits;
  final DateTime? deadline;
  final int? maxApplicants;
  final int? profileViews;
  final int? shortlisted;
  final int? interviewed;
  final int? hired;
  final List<ChangeHistoryEntry>? history;
}

const _richDefaults = <String, _RichDefaults>{
  'job-1': _RichDefaults(
    category: 'Software Development',
    reference: 'JOB-5TH-FLUTTER-001',
    maxSalary: 350000,
    minExp: '3–5 Years',
    maxExp: '5–8 Years',
    profileViews: 1264,
    shortlisted: 21,
    interviewed: 9,
    hired: 2,
    skills: {
      'Flutter',
      'Dart',
      'Firebase',
      'REST API',
      'Git',
      'Node.js',
      'Docker',
      'AWS',
    },
    responsibilities: [
      'Design and develop high-quality Flutter applications.',
      'Develop REST APIs and integrate backend services.',
      'Collaborate with UI/UX designers on premium experiences.',
      'Review code and mentor junior developers.',
    ],
    description:
        '5TH Resource is seeking a Senior Flutter Developer to build premium recruitment '
        'experiences for enterprise clients. You will architect scalable mobile solutions, '
        'collaborate with product and design teams, and deliver production-ready features '
        'using modern Flutter best practices. The role requires strong problem-solving skills '
        'and passion for crafting exceptional user experiences.',
  ),
};
