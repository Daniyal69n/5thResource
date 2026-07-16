import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/data/dashboard_models.dart';
import 'job_listing_models.dart';

/// Static copy and mock job listings data.
abstract final class JobListingData {
  static const String screenTitle = 'Job Listings';
  static const String headerTitle = 'Manage Your Job Openings';
  static const String headerSubtitle =
      'Create, monitor, and manage all active and closed job postings '
      'from one centralized dashboard.';
  static const String searchHint =
      'Search jobs by title, department, or location...';
  static const String createJobLabel = 'Create Job';
  static const String emptyTitle = 'No Job Postings Yet';
  static const String emptySubtitle =
      'Create your first job posting and start attracting top talent.';
  static const String noResultsTitle = 'No Jobs Found';
  static const String noResultsSubtitle =
      'Try adjusting your search or filters to find job postings.';

  static const List<JobListFilter> filterOptions = [
    JobListFilter.all,
    JobListFilter.active,
    JobListFilter.closed,
    JobListFilter.draft,
    JobListFilter.remote,
    JobListFilter.hybrid,
    JobListFilter.onsite,
    JobListFilter.newest,
    JobListFilter.oldest,
    JobListFilter.highSalary,
  ];

  static List<JobListing> sampleJobs() => [
        JobListing(
          id: 'job-1',
          title: 'Senior Flutter Developer',
          company: '5TH Resource',
          department: 'Software Engineering',
          location: 'Islamabad, Pakistan',
          employmentType: 'Full Time',
          workMode: WorkMode.hybrid,
          salary: 'PKR 250,000 – 350,000',
          salaryMin: 250000,
          experience: '3–5 Years',
          applicants: 84,
          deadline: '25 July 2026',
          postedDate: DateTime(2026, 6, 12),
          status: JobStatus.open,
        ),
        JobListing(
          id: 'job-2',
          title: 'AI Engineer',
          company: '5TH Resource',
          department: 'Artificial Intelligence',
          location: 'Remote',
          employmentType: 'Full Time',
          workMode: WorkMode.remote,
          salary: 'PKR 350K–500K',
          salaryMin: 350000,
          experience: '4–6 Years',
          applicants: 61,
          deadline: '30 July 2026',
          postedDate: DateTime(2026, 6, 18),
          status: JobStatus.open,
        ),
        JobListing(
          id: 'job-3',
          title: 'RPA Developer',
          company: '5TH Resource',
          department: 'Automation',
          location: 'Lahore, Pakistan',
          employmentType: 'Full Time',
          workMode: WorkMode.hybrid,
          salary: 'PKR 200K–280K',
          salaryMin: 200000,
          experience: '2–4 Years',
          applicants: 42,
          deadline: '28 July 2026',
          postedDate: DateTime(2026, 6, 20),
          status: JobStatus.open,
        ),
        JobListing(
          id: 'job-4',
          title: 'Backend Engineer',
          company: '5TH Resource',
          department: 'Software Engineering',
          location: 'Islamabad, Pakistan',
          employmentType: 'Full Time',
          workMode: WorkMode.onsite,
          salary: 'PKR 280K–380K',
          salaryMin: 280000,
          experience: '3–5 Years',
          applicants: 37,
          deadline: '15 July 2026',
          postedDate: DateTime(2026, 5, 8),
          status: JobStatus.closed,
        ),
        JobListing(
          id: 'job-5',
          title: 'DevOps Engineer',
          company: '5TH Resource',
          department: 'Cloud Infrastructure',
          location: 'Karachi, Pakistan',
          employmentType: 'Full Time',
          workMode: WorkMode.hybrid,
          salary: 'PKR 300K–400K',
          salaryMin: 300000,
          experience: '4–7 Years',
          applicants: 0,
          deadline: '10 August 2026',
          postedDate: DateTime(2026, 7, 1),
          status: JobStatus.draft,
        ),
        JobListing(
          id: 'job-6',
          title: 'UI/UX Designer',
          company: '5TH Resource',
          department: 'Product Design',
          location: 'Islamabad, Pakistan',
          employmentType: 'Full Time',
          workMode: WorkMode.onsite,
          salary: 'PKR 180K–260K',
          salaryMin: 180000,
          experience: '2–4 Years',
          applicants: 0,
          deadline: '20 August 2026',
          postedDate: DateTime(2026, 7, 3),
          status: JobStatus.draft,
        ),
      ];

  static List<JobSummaryStat> summaryStats(List<JobListing> jobs) {
    final active = jobs.where((j) => j.status == JobStatus.open).length;
    final closed = jobs.where((j) => j.status == JobStatus.closed).length;
    final drafts = jobs.where((j) => j.status == JobStatus.draft).length;

    return [
      JobSummaryStat(
        title: 'Total Jobs',
        value: jobs.length,
        icon: Icons.work_outline_rounded,
        color: AppColors.primary,
      ),
      JobSummaryStat(
        title: 'Active',
        value: active,
        icon: Icons.check_circle_outline_rounded,
        color: AppColors.success,
      ),
      JobSummaryStat(
        title: 'Closed',
        value: closed,
        icon: Icons.lock_outline_rounded,
        color: AppColors.textGrey,
      ),
      JobSummaryStat(
        title: 'Drafts',
        value: drafts,
        icon: Icons.edit_note_outlined,
        color: AppColors.warning,
      ),
    ];
  }
}
