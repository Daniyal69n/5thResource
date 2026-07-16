import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/data/dashboard_models.dart';
import '../../edit_job/data/edit_job_data.dart';
import '../../job_listings/data/job_listing_models.dart';
import 'job_details_models.dart';

/// Static copy and job details factory.
abstract final class JobDetailsData {
  static const String screenTitle = 'Job Details';
  static const String descriptionTitle = 'Job Description';
  static const String responsibilitiesTitle = 'Responsibilities';
  static const String skillsTitle = 'Required Skills';
  static const String benefitsTitle = 'Benefits';
  static const String teamTitle = 'Hiring Team';
  static const String statsTitle = 'Application Statistics';
  static const String pipelineTitle = 'Hiring Pipeline';
  static const String applicantsTitle = 'Top Applicants';
  static const String performanceTitle = 'Job Performance';
  static const String activityTitle = 'Recent Activity';
  static const String notesTitle = 'Notes';
  static const String summaryTitle = 'Job Summary';

  static const String viewApplicantsLabel = 'View All Applicants';
  static const String editJobLabel = 'Edit Job';
  static const String closeJobLabel = 'Close Job';

  static const String emptyApplicantsTitle = 'No Applicants Yet';
  static const String emptyApplicantsSubtitle =
      'Share this job to attract qualified candidates.';
  static const String shareJobLabel = 'Share Job';

  static JobDetailsViewModel fromListing(JobListing job) {
    final draft = EditJobData.fromListing(job);
    final posted = _formatDate(job.postedDate);

    return JobDetailsViewModel(
      id: job.id,
      title: job.title,
      department: job.department,
      company: job.company,
      location: job.location,
      workMode: job.workMode.label,
      employmentType: _normalizeEmployment(job.employmentType),
      postedDate: posted,
      deadline: job.deadline,
      salary: job.salary.contains('PKR') ? job.salary : 'PKR ${job.salary}',
      experience: job.experience,
      education: draft.education,
      status: job.status,
      description: draft.description,
      responsibilities: draft.responsibilities,
      skills: draft.skills.toList(),
      benefits: draft.benefits.toList(),
      hiringManager: draft.hiringManager.split(' — ').first,
      recruiter: draft.recruiter.split(' — ').first,
      referenceNumber: draft.referenceNumber,
      vacancies: draft.vacancies,
      summaryRows: [
        JobSummaryRow(
          label: 'Job ID',
          value: job.id.toUpperCase(),
          icon: Icons.tag_outlined,
        ),
        JobSummaryRow(
          label: 'Department',
          value: job.department,
          icon: Icons.apartment_outlined,
        ),
        JobSummaryRow(
          label: 'Hiring Manager',
          value: draft.hiringManager.split(' — ').first,
          icon: Icons.manage_accounts_outlined,
        ),
        JobSummaryRow(
          label: 'Recruiter',
          value: draft.recruiter.split(' — ').first,
          icon: Icons.person_search_outlined,
        ),
        JobSummaryRow(
          label: 'Employment Type',
          value: _normalizeEmployment(job.employmentType),
          icon: Icons.schedule_outlined,
        ),
        JobSummaryRow(
          label: 'Work Mode',
          value: job.workMode.label,
          icon: Icons.laptop_mac_outlined,
        ),
        JobSummaryRow(
          label: 'Vacancies',
          value: '${draft.vacancies}',
          icon: Icons.people_outline_rounded,
        ),
        JobSummaryRow(
          label: 'Reference Number',
          value: draft.referenceNumber,
          icon: Icons.numbers_outlined,
        ),
        JobSummaryRow(
          label: 'Status',
          value: _statusLabel(job.status),
          icon: Icons.info_outline_rounded,
        ),
      ],
      hiringTeam: _teamForJob(job.id),
      applicationStats: _statsForJob(job),
      pipeline: _pipelineForJob(job),
      topApplicants: _applicantsForJob(job),
      applicationsChart: const [18, 24, 31, 28, 42, 38, 52],
      viewsChart: const [120, 180, 210, 195, 260, 310, 285],
      hiringTrendChart: const [2, 3, 2, 4, 3, 5, 4],
      applicantSources: const {
        'LinkedIn': 0.42,
        'Company Website': 0.28,
        'Referrals': 0.18,
        'Job Boards': 0.12,
      },
      conversionRate: 0.18,
      interviewSuccessRate: 0.72,
      recentActivity: _activityForJob(job),
      defaultNotes:
          'Priority role for Q3 hiring. Focus on candidates with Flutter + REST API experience. '
          'Schedule technical interviews within 5 business days of shortlisting.',
    );
  }

  static String _formatDate(DateTime d) =>
      '${d.day} ${_months[d.month - 1]} ${d.year}';

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  static String _normalizeEmployment(String t) =>
      t.toLowerCase().contains('full') ? 'Full Time' : t;

  static String _statusLabel(JobStatus s) => switch (s) {
        JobStatus.open => 'Open',
        JobStatus.closed => 'Closed',
        JobStatus.draft => 'Draft',
      };

  static List<ApplicationStat> _statsForJob(JobListing job) {
    final apps = job.id == 'job-1' ? 124 : job.applicants;
  return [
      ApplicationStat(
        label: 'Total Applications',
        value: apps,
        icon: Icons.people_outline_rounded,
        color: AppColors.primary,
      ),
      ApplicationStat(
        label: 'Profile Views',
        value: job.id == 'job-1' ? 2485 : apps * 20,
        icon: Icons.visibility_outlined,
        color: AppColors.info,
      ),
      ApplicationStat(
        label: 'Shortlisted',
        value: job.id == 'job-1' ? 32 : (apps * 0.25).round(),
        icon: Icons.star_outline_rounded,
        color: AppColors.warning,
      ),
      ApplicationStat(
        label: 'Interviewed',
        value: job.id == 'job-1' ? 15 : (apps * 0.12).round(),
        icon: Icons.videocam_outlined,
        color: AppColors.accentOrange,
      ),
      ApplicationStat(
        label: 'Offers Sent',
        value: job.id == 'job-1' ? 5 : (apps * 0.04).round(),
        icon: Icons.mail_outline_rounded,
        color: AppColors.primaryLight,
      ),
      ApplicationStat(
        label: 'Hired',
        value: job.id == 'job-1' ? 2 : (apps * 0.02).round(),
        icon: Icons.verified_outlined,
        color: AppColors.success,
      ),
      ApplicationStat(
        label: 'Rejected',
        value: job.id == 'job-1' ? 78 : (apps * 0.6).round(),
        icon: Icons.cancel_outlined,
        color: AppColors.error,
      ),
    ];
  }

  static List<PipelineStageDetail> _pipelineForJob(JobListing job) {
    final total = job.id == 'job-1' ? 124 : job.applicants.clamp(1, 999);
    final stages = job.id == 'job-1'
        ? [124, 98, 32, 15, 8, 5, 2]
        : [total, (total * 0.8).round(), (total * 0.25).round(),
            (total * 0.12).round(), (total * 0.06).round(),
            (total * 0.04).round(), (total * 0.02).round()];
    final labels = [
      'Applications', 'Screening', 'Shortlisted',
      'Technical Interview', 'HR Interview', 'Offer', 'Hired',
    ];
    return List.generate(labels.length, (i) {
      return PipelineStageDetail(
        label: labels[i],
        count: stages[i],
        percentage: stages[i] / total,
      );
    });
  }

  static List<TopApplicantDetail> _applicantsForJob(JobListing job) {
    if (job.applicants == 0) return [];
    return const [
      TopApplicantDetail(
        name: 'Ali Hassan',
        initials: 'AH',
        experience: '5 Years',
        matchScore: 96,
        status: 'Shortlisted',
        avatarColor: AppColors.primary,
      ),
      TopApplicantDetail(
        name: 'Sara Khan',
        initials: 'SK',
        experience: '4 Years',
        matchScore: 94,
        status: 'Interview Scheduled',
        avatarColor: AppColors.info,
      ),
      TopApplicantDetail(
        name: 'Ahmed Raza',
        initials: 'AR',
        experience: '6 Years',
        matchScore: 98,
        status: 'Technical Interview',
        avatarColor: AppColors.accentOrange,
      ),
    ];
  }

  static List<HiringTeamMember> _teamForJob(String id) => const [
        HiringTeamMember(
          name: 'Sarah Ahmed',
          role: 'Recruiter',
          email: 'sarah.ahmed@5thresource.com',
          initials: 'SA',
          color: AppColors.primary,
        ),
        HiringTeamMember(
          name: 'Usman Khan',
          role: 'Hiring Manager',
          email: 'usman.khan@5thresource.com',
          initials: 'UK',
          color: AppColors.info,
        ),
        HiringTeamMember(
          name: 'Ali Hassan',
          role: 'Department Head',
          email: 'ali.hassan@5thresource.com',
          initials: 'AH',
          color: AppColors.accentOrange,
        ),
      ];

  static List<JobActivityEntry> _activityForJob(JobListing job) => const [
        JobActivityEntry(
          when: 'Today',
          message: 'Ali Hassan applied.',
          icon: Icons.person_add_outlined,
          color: AppColors.primary,
        ),
        JobActivityEntry(
          when: 'Yesterday',
          message: 'Sara Khan shortlisted.',
          icon: Icons.star_outline_rounded,
          color: AppColors.warning,
        ),
        JobActivityEntry(
          when: '2 Days Ago',
          message: 'Interview scheduled.',
          icon: Icons.event_outlined,
          color: AppColors.accentOrange,
        ),
        JobActivityEntry(
          when: '3 Days Ago',
          message: 'Job edited by HR Manager.',
          icon: Icons.edit_outlined,
          color: AppColors.info,
        ),
      ];
}
