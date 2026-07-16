import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import 'hiring_analytics_models.dart';

/// Static recruitment analytics data for the Hiring Analytics dashboard.
abstract final class HiringAnalyticsData {
  static const String screenTitle = 'Hiring Analytics';
  static const String screenSubtitle = 'Recruitment Performance Dashboard';

  static const String headerTitle = 'Recruitment Insights';
  static const String headerSubtitle =
      'Track hiring performance, recruitment efficiency, recruiter productivity, '
      'and hiring trends from one intelligent dashboard.';

  static const String emptyTitle = 'No Analytics Available';
  static const String emptySubtitle =
      'Recruitment analytics will appear once your company starts posting jobs '
      'and receiving applications.';

  static const List<AnalyticsDateRange> dateRanges = AnalyticsDateRange.values;

  static const List<AnalyticsKpi> kpis = [
    AnalyticsKpi(
      title: 'Total Jobs',
      value: '32',
      numericValue: 32,
      trend: '+8%',
      isPositive: true,
      icon: Icons.work_outline_rounded,
      color: AppColors.primary,
    ),
    AnalyticsKpi(
      title: 'Applications',
      value: '1,248',
      numericValue: 1248,
      trend: '+12%',
      isPositive: true,
      icon: Icons.people_outline_rounded,
      color: AppColors.info,
    ),
    AnalyticsKpi(
      title: 'Candidates Interviewed',
      value: '182',
      numericValue: 182,
      trend: '+15%',
      isPositive: true,
      icon: Icons.videocam_outlined,
      color: AppColors.accentOrange,
    ),
    AnalyticsKpi(
      title: 'Successful Hires',
      value: '56',
      numericValue: 56,
      trend: '+18%',
      isPositive: true,
      icon: Icons.verified_outlined,
      color: AppColors.success,
    ),
    AnalyticsKpi(
      title: 'Average Time To Hire',
      value: '14',
      numericValue: 14,
      trend: '-12%',
      isPositive: true,
      icon: Icons.schedule_outlined,
      color: AppColors.primaryLight,
      suffix: ' Days',
    ),
    AnalyticsKpi(
      title: 'Hiring Success Rate',
      value: '82',
      numericValue: 82,
      trend: '+6%',
      isPositive: true,
      icon: Icons.trending_up_rounded,
      color: AppColors.primaryDark,
      suffix: '%',
    ),
  ];

  static const List<MonthlyTrendPoint> monthlyApplications = [
    MonthlyTrendPoint(month: 'Jan', applications: 145),
    MonthlyTrendPoint(month: 'Feb', applications: 168),
    MonthlyTrendPoint(month: 'Mar', applications: 192),
    MonthlyTrendPoint(month: 'Apr', applications: 214),
    MonthlyTrendPoint(month: 'May', applications: 241),
    MonthlyTrendPoint(month: 'Jun', applications: 268),
  ];

  static const List<CandidateSource> candidateSources = [
    CandidateSource(
      label: 'LinkedIn',
      percentage: 42,
      color: AppColors.primary,
    ),
    CandidateSource(
      label: 'Company Website',
      percentage: 28,
      color: AppColors.primaryLight,
    ),
    CandidateSource(
      label: 'Employee Referral',
      percentage: 15,
      color: AppColors.success,
    ),
    CandidateSource(
      label: 'Indeed',
      percentage: 10,
      color: AppColors.info,
    ),
    CandidateSource(
      label: 'Others',
      percentage: 5,
      color: AppColors.textGrey,
    ),
  ];

  static const List<ApplicationStatusSegment> applicationStatus = [
    ApplicationStatusSegment(
      label: 'Applied',
      count: 1248,
      color: AppColors.primary,
    ),
    ApplicationStatusSegment(
      label: 'Reviewed',
      count: 986,
      color: AppColors.primaryLight,
    ),
    ApplicationStatusSegment(
      label: 'Shortlisted',
      count: 315,
      color: AppColors.info,
    ),
    ApplicationStatusSegment(
      label: 'Interviewed',
      count: 182,
      color: AppColors.accentOrange,
    ),
    ApplicationStatusSegment(
      label: 'Offer Sent',
      count: 68,
      color: AppColors.warning,
    ),
    ApplicationStatusSegment(
      label: 'Rejected',
      count: 472,
      color: AppColors.error,
    ),
    ApplicationStatusSegment(
      label: 'Hired',
      count: 56,
      color: AppColors.success,
    ),
  ];

  static const List<FunnelStage> hiringFunnel = [
    FunnelStage(label: 'Applications', count: 1248),
    FunnelStage(
      label: 'Resume Screening',
      count: 842,
      conversionFromPrevious: 67.5,
    ),
    FunnelStage(
      label: 'Shortlisted',
      count: 315,
      conversionFromPrevious: 37.4,
    ),
    FunnelStage(
      label: 'Technical Interview',
      count: 182,
      conversionFromPrevious: 57.8,
    ),
    FunnelStage(
      label: 'HR Interview',
      count: 104,
      conversionFromPrevious: 57.1,
    ),
    FunnelStage(
      label: 'Offer Sent',
      count: 68,
      conversionFromPrevious: 65.4,
    ),
    FunnelStage(
      label: 'Successfully Hired',
      count: 56,
      conversionFromPrevious: 82.4,
    ),
  ];

  static const List<TopPerformingJob> topJobs = [
    TopPerformingJob(
      title: 'Senior Flutter Developer',
      applications: 248,
      hiringRate: 91,
      averageMatch: 96,
    ),
    TopPerformingJob(
      title: 'AI Engineer',
      applications: 201,
      hiringRate: 88,
    ),
    TopPerformingJob(
      title: 'Backend Engineer',
      applications: 184,
      hiringRate: 84,
    ),
    TopPerformingJob(
      title: 'RPA Developer',
      applications: 143,
      hiringRate: 82,
    ),
  ];

  static const List<DepartmentPerformance> departmentPerformance = [
    DepartmentPerformance(
      department: 'Software Engineering',
      score: 92,
      color: AppColors.primary,
    ),
    DepartmentPerformance(
      department: 'Artificial Intelligence',
      score: 88,
      color: AppColors.primaryLight,
    ),
    DepartmentPerformance(
      department: 'Cloud Engineering',
      score: 84,
      color: AppColors.info,
    ),
    DepartmentPerformance(
      department: 'DevOps',
      score: 81,
      color: AppColors.accentOrange,
    ),
    DepartmentPerformance(
      department: 'Cyber Security',
      score: 78,
      color: AppColors.warning,
    ),
    DepartmentPerformance(
      department: 'Marketing',
      score: 74,
      color: AppColors.success,
    ),
  ];

  static const TimeToHireSummary timeToHire = TimeToHireSummary(
    averageDays: 14,
    fastestDays: 5,
    longestDays: 29,
    efficiencyTrend: '+18%',
  );

  static const List<RecruiterPerformance> recruiters = [
    RecruiterPerformance(
      name: 'Sarah Ahmed',
      initials: 'SA',
      hires: 18,
      interviews: 46,
      successRate: 92,
      avatarColor: AppColors.primary,
    ),
    RecruiterPerformance(
      name: 'Usman Khan',
      initials: 'UK',
      hires: 15,
      interviews: 39,
      successRate: 89,
      avatarColor: AppColors.info,
    ),
    RecruiterPerformance(
      name: 'Ali Raza',
      initials: 'AR',
      hires: 12,
      interviews: 31,
      successRate: 85,
      avatarColor: AppColors.accentOrange,
    ),
  ];

  static const List<MatchMetric> matchMetrics = [
    MatchMetric(
      label: 'Average Skill Match',
      percentage: 94,
      color: AppColors.primary,
    ),
    MatchMetric(
      label: 'Experience Match',
      percentage: 92,
      color: AppColors.primaryLight,
    ),
    MatchMetric(
      label: 'Education Match',
      percentage: 89,
      color: AppColors.info,
    ),
    MatchMetric(
      label: 'Culture Match',
      percentage: 86,
      color: AppColors.accentOrange,
    ),
    MatchMetric(
      label: 'Overall Match',
      percentage: 91,
      color: AppColors.success,
    ),
  ];

  static const InterviewAnalytics interviewAnalytics = InterviewAnalytics(
    scheduled: 182,
    completed: 171,
    cancelled: 8,
    rescheduled: 3,
    successRate: 84,
  );

  static const List<HiringOutcome> hiringOutcomes = [
    HiringOutcome(
      label: 'Successful Hires',
      count: 56,
      color: AppColors.success,
    ),
    HiringOutcome(
      label: 'Rejected',
      count: 472,
      color: AppColors.error,
    ),
    HiringOutcome(
      label: 'Withdrawn',
      count: 38,
      color: AppColors.warning,
    ),
    HiringOutcome(
      label: 'Offer Declined',
      count: 12,
      color: AppColors.textGrey,
    ),
  ];

  static const List<JobPerformanceRow> jobPerformanceTable = [
    JobPerformanceRow(
      jobTitle: 'Senior Flutter Developer',
      applications: 248,
      shortlisted: 68,
      interviews: 42,
      hires: 12,
      successRate: 91,
      averageMatch: 96,
    ),
    JobPerformanceRow(
      jobTitle: 'AI Engineer',
      applications: 201,
      shortlisted: 54,
      interviews: 36,
      hires: 10,
      successRate: 88,
      averageMatch: 94,
    ),
    JobPerformanceRow(
      jobTitle: 'Backend Engineer',
      applications: 184,
      shortlisted: 48,
      interviews: 32,
      hires: 9,
      successRate: 84,
      averageMatch: 92,
    ),
    JobPerformanceRow(
      jobTitle: 'RPA Developer',
      applications: 143,
      shortlisted: 38,
      interviews: 28,
      hires: 8,
      successRate: 82,
      averageMatch: 90,
    ),
    JobPerformanceRow(
      jobTitle: 'DevOps Engineer',
      applications: 118,
      shortlisted: 32,
      interviews: 22,
      hires: 7,
      successRate: 79,
      averageMatch: 88,
    ),
    JobPerformanceRow(
      jobTitle: 'Cloud Architect',
      applications: 96,
      shortlisted: 28,
      interviews: 18,
      hires: 6,
      successRate: 76,
      averageMatch: 87,
    ),
  ];

  static const List<RecruitmentActivity> recentActivity = [
    RecruitmentActivity(
      dayLabel: 'Today',
      message: 'Ali Hassan Hired',
      timeAgo: '10 Minutes Ago',
      icon: Icons.celebration_outlined,
      color: AppColors.success,
    ),
    RecruitmentActivity(
      dayLabel: 'Today',
      message: 'Interview Scheduled',
      timeAgo: '30 Minutes Ago',
      icon: Icons.event_available_outlined,
      color: AppColors.info,
    ),
    RecruitmentActivity(
      dayLabel: 'Yesterday',
      message: 'New Job Published',
      timeAgo: 'Yesterday',
      icon: Icons.post_add_outlined,
      color: AppColors.primary,
    ),
    RecruitmentActivity(
      dayLabel: 'Yesterday',
      message: 'Offer Accepted',
      timeAgo: 'Yesterday',
      icon: Icons.check_circle_outline_rounded,
      color: AppColors.success,
    ),
  ];

  static const List<AiHiringInsight> aiInsights = [
    AiHiringInsight(
      message: 'Flutter Developer positions have the highest candidate demand.',
      icon: Icons.trending_up_rounded,
      color: AppColors.primary,
    ),
    AiHiringInsight(
      message: 'AI Engineer roles receive 32% more applications.',
      icon: Icons.psychology_outlined,
      color: AppColors.info,
    ),
    AiHiringInsight(
      message: 'Employee referrals have the highest hiring success rate.',
      icon: Icons.groups_outlined,
      color: AppColors.success,
    ),
    AiHiringInsight(
      message: 'Remote jobs receive 41% more applicants.',
      icon: Icons.home_work_outlined,
      color: AppColors.accentOrange,
    ),
    AiHiringInsight(
      message: 'Interview conversion increased by 18%.',
      icon: Icons.insights_outlined,
      color: AppColors.primaryLight,
    ),
  ];

  static const List<ExportAction> exportActions = [
    ExportAction(
      title: 'Download PDF',
      subtitle: 'Executive summary report',
      icon: Icons.picture_as_pdf_outlined,
      color: AppColors.error,
    ),
    ExportAction(
      title: 'Export Excel',
      subtitle: 'Raw recruitment data',
      icon: Icons.table_chart_outlined,
      color: AppColors.success,
    ),
    ExportAction(
      title: 'Generate Analytics Report',
      subtitle: 'AI-powered insights',
      icon: Icons.analytics_outlined,
      color: AppColors.primary,
    ),
    ExportAction(
      title: 'Share Dashboard',
      subtitle: 'Send to stakeholders',
      icon: Icons.share_outlined,
      color: AppColors.info,
    ),
  ];

  static const List<String> bottomNavLabels = [
    'Dashboard',
    'Jobs',
    'Applicants',
    'Messages',
    'Profile',
  ];
}
