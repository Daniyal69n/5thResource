import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/data/dashboard_models.dart';
import '../../job_listings/data/job_listing_data.dart';
import '../../job_listings/data/job_listing_models.dart';
import 'applicants_models.dart';

/// Static copy and mock applicants data.
abstract final class ApplicantsData {
  static const String screenTitle = 'Applicants';
  static const String searchHint =
      'Search applicants by name, skills, email, or experience...';
  static const String emptyTitle = 'No Applicants Yet';
  static const String emptySubtitle =
      'Candidates who apply for this position will appear here.';
  static const String exportLabel = 'Export Applicants';
  static const String advancedFilterLabel = 'Advanced Filters';

  static const List<ApplicantListFilter> filterOptions = [
    ApplicantListFilter.all,
    ApplicantListFilter.newApplications,
    ApplicantListFilter.reviewed,
    ApplicantListFilter.shortlisted,
    ApplicantListFilter.interview,
    ApplicantListFilter.rejected,
    ApplicantListFilter.hired,
  ];

  static JobListing defaultJob() => JobListingData.sampleJobs().first;

  static List<ApplicantRecord> applicantsForJob(String jobId) {
    if (jobId != 'job-1') {
      return _applicantsForJob(jobId).take(3).toList();
    }
    return _applicantsForJob(jobId);
  }

  static List<ApplicantSummaryStat> summaryStats(
    JobListing job,
    List<ApplicantRecord> list,
  ) {
    final isPrimary = job.id == 'job-1';
    return [
      ApplicantSummaryStat(
        title: 'Applications',
        value: isPrimary ? 124 : list.length,
        icon: Icons.people_outline_rounded,
        color: AppColors.primary,
      ),
      ApplicantSummaryStat(
        title: 'Reviewed',
        value: isPrimary
            ? 78
            : list
                .where((a) => a.status == ApplicantStatus.reviewed || !a.isNew)
                .length,
        icon: Icons.visibility_outlined,
        color: AppColors.info,
      ),
      ApplicantSummaryStat(
        title: 'Shortlisted',
        value: isPrimary
            ? 32
            : list
                .where((a) => a.status == ApplicantStatus.shortlisted)
                .length,
        icon: Icons.star_outline_rounded,
        color: AppColors.warning,
      ),
      ApplicantSummaryStat(
        title: 'Interview Scheduled',
        value: isPrimary
            ? 15
            : list
                .where((a) => a.status == ApplicantStatus.interviewScheduled)
                .length,
        icon: Icons.event_outlined,
        color: AppColors.accentOrange,
      ),
    ];
  }

  static List<ApplicantRecord> _applicantsForJob(String jobId) => [
        ApplicantRecord(
          id: 'app-1',
          name: 'Ali Hassan',
          initials: 'AH',
          position: 'Senior Flutter Developer',
          experience: '5 Years Experience',
          experienceYears: 5,
          company: 'Systems Limited',
          location: 'Islamabad',
          appliedDate: 'Today',
          expectedSalary: 'PKR 320,000',
          matchScore: 96,
          status: ApplicantStatus.reviewed,
          avatarColor: AppColors.primary,
          email: 'ali.hassan@email.com',
          skills: const ['Flutter', 'Dart', 'Firebase', 'REST API'],
          education: "Bachelor's Degree",
          availability: 'Immediate',
          isNew: true,
          match: const ApplicantMatchBreakdown(
            overall: 96,
            skills: 94,
            experience: 98,
            education: 91,
          ),
          activity: const [
            ApplicantActivityEntry(
              label: 'Applied Today',
              icon: Icons.person_add_outlined,
              color: AppColors.primary,
            ),
            ApplicantActivityEntry(
              label: 'Resume Reviewed',
              icon: Icons.description_outlined,
              color: AppColors.info,
            ),
          ],
        ),
        ApplicantRecord(
          id: 'app-2',
          name: 'Sara Khan',
          initials: 'SK',
          position: 'Flutter Developer',
          experience: '4 Years Experience',
          experienceYears: 4,
          company: 'TechVentures',
          location: 'Lahore',
          appliedDate: 'Yesterday',
          expectedSalary: 'PKR 280,000',
          matchScore: 94,
          status: ApplicantStatus.shortlisted,
          avatarColor: AppColors.info,
          email: 'sara.khan@email.com',
          skills: const ['Flutter', 'BLoC', 'Git', 'CI/CD'],
          education: "Master's Degree",
          availability: '2 Weeks',
          match: const ApplicantMatchBreakdown(
            overall: 94,
            skills: 92,
            experience: 90,
            education: 95,
          ),
          activity: const [
            ApplicantActivityEntry(
              label: 'Applied Yesterday',
              icon: Icons.person_add_outlined,
              color: AppColors.primary,
            ),
            ApplicantActivityEntry(
              label: 'Assessment Completed',
              icon: Icons.assignment_turned_in_outlined,
              color: AppColors.success,
            ),
          ],
        ),
        ApplicantRecord(
          id: 'app-3',
          name: 'Ahmed Raza',
          initials: 'AR',
          position: 'Mobile Engineer',
          experience: '6 Years Experience',
          experienceYears: 6,
          company: 'Digital Solutions',
          location: 'Karachi',
          appliedDate: '2 Days Ago',
          expectedSalary: 'PKR 350,000',
          matchScore: 98,
          status: ApplicantStatus.interviewScheduled,
          avatarColor: AppColors.accentOrange,
          email: 'ahmed.raza@email.com',
          skills: const ['Flutter', 'Dart', 'AWS', 'Docker'],
          education: "Bachelor's Degree",
          availability: '1 Month',
          match: const ApplicantMatchBreakdown(
            overall: 98,
            skills: 97,
            experience: 99,
            education: 93,
          ),
          activity: const [
            ApplicantActivityEntry(
              label: 'Interview Scheduled',
              icon: Icons.event_outlined,
              color: AppColors.accentOrange,
            ),
          ],
        ),
        ApplicantRecord(
          id: 'app-4',
          name: 'Fatima Noor',
          initials: 'FN',
          position: 'Software Engineer',
          experience: '3 Years Experience',
          experienceYears: 3,
          company: 'InnovatePK',
          location: 'Islamabad',
          appliedDate: '3 Days Ago',
          expectedSalary: 'PKR 260,000',
          matchScore: 88,
          status: ApplicantStatus.reviewed,
          avatarColor: AppColors.primaryLight,
          email: 'fatima.noor@email.com',
          skills: const ['Flutter', 'Provider', 'REST API'],
          education: "Bachelor's Degree",
          availability: 'Immediate',
          isNew: true,
          match: const ApplicantMatchBreakdown(
            overall: 88,
            skills: 86,
            experience: 84,
            education: 90,
          ),
          activity: const [
            ApplicantActivityEntry(
              label: 'Applied 3 Days Ago',
              icon: Icons.person_add_outlined,
              color: AppColors.primary,
            ),
          ],
        ),
        ApplicantRecord(
          id: 'app-5',
          name: 'Usman Ali',
          initials: 'UA',
          position: 'Full Stack Developer',
          experience: '7 Years Experience',
          experienceYears: 7,
          company: 'CloudNine Tech',
          location: 'Remote',
          appliedDate: '5 Days Ago',
          expectedSalary: 'PKR 380,000',
          matchScore: 91,
          status: ApplicantStatus.hired,
          avatarColor: AppColors.success,
          email: 'usman.ali@email.com',
          skills: const ['Flutter', 'Node.js', 'AWS', 'Clean Architecture'],
          education: "Master's Degree",
          availability: 'Immediate',
          match: const ApplicantMatchBreakdown(
            overall: 91,
            skills: 90,
            experience: 95,
            education: 88,
          ),
          activity: const [
            ApplicantActivityEntry(
              label: 'Hired',
              icon: Icons.verified_outlined,
              color: AppColors.success,
            ),
          ],
        ),
        ApplicantRecord(
          id: 'app-6',
          name: 'Hina Malik',
          initials: 'HM',
          position: 'Junior Developer',
          experience: '2 Years Experience',
          experienceYears: 2,
          company: 'StartUp Hub',
          location: 'Islamabad',
          appliedDate: '1 Week Ago',
          expectedSalary: 'PKR 200,000',
          matchScore: 72,
          status: ApplicantStatus.rejected,
          avatarColor: AppColors.error,
          email: 'hina.malik@email.com',
          skills: const ['Dart', 'Git'],
          education: "Bachelor's Degree",
          availability: 'Immediate',
          match: const ApplicantMatchBreakdown(
            overall: 72,
            skills: 70,
            experience: 68,
            education: 80,
          ),
          activity: const [
            ApplicantActivityEntry(
              label: 'Rejected',
              icon: Icons.cancel_outlined,
              color: AppColors.error,
            ),
          ],
        ),
      ];

  static ApplicantRecord? findByName(String name, {String jobId = 'job-1'}) {
    try {
      return applicantsForJob(jobId).firstWhere((a) => a.name == name);
    } catch (_) {
      return null;
    }
  }
}
