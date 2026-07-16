import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import 'dashboard_models.dart';

/// Static dashboard copy and mock data for company users.
abstract final class DashboardData {
  static const String companyName = '5TH Resource';
  static const String tagline = 'AI-Powered Talent Architecture';

  static const String welcomeTitle = 'Welcome Back!';
  static const String welcomeSubtitle =
      'Manage recruitment, discover top AI, RPA, and Software Engineering talent, '
      'and monitor hiring performance from one intelligent dashboard.';

  static const String activeJobsTitle = 'Active Job Openings';
  static const String seeAll = 'See All';
  static const String latestApplicantsTitle = 'Latest Applicants';
  static const String pipelineTitle = 'Hiring Pipeline';
  static const String analyticsTitle = 'Hiring Analytics';
  static const String aiInsightsTitle = 'AI Recruitment Insights';
  static const String recentActivityTitle = 'Recent Activity';

  static String greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }

  static const List<DashboardStat> stats = [
    DashboardStat(
      title: 'Active Jobs',
      value: '28',
      trend: '+12%',
      icon: Icons.work_outline_rounded,
      color: AppColors.primary,
    ),
    DashboardStat(
      title: 'Applications',
      value: '1,247',
      trend: '+8.4%',
      icon: Icons.people_outline_rounded,
      color: AppColors.info,
    ),
    DashboardStat(
      title: 'Interviews',
      value: '52',
      trend: '+5.2%',
      icon: Icons.videocam_outlined,
      color: AppColors.accentOrange,
    ),
    DashboardStat(
      title: 'Successful Hires',
      value: '19',
      trend: '+18%',
      icon: Icons.verified_outlined,
      color: AppColors.success,
    ),
  ];

  static const List<QuickAction> quickActions = [
    QuickAction(
      title: 'Create Job',
      icon: Icons.add_circle_outline_rounded,
      color: AppColors.primary,
    ),
    QuickAction(
      title: 'Applicants',
      icon: Icons.people_alt_outlined,
      color: AppColors.info,
    ),
    QuickAction(
      title: 'Messages',
      icon: Icons.chat_bubble_outline_rounded,
      color: AppColors.primaryLight,
    ),
    QuickAction(
      title: 'Schedule Interview',
      icon: Icons.event_available_outlined,
      color: AppColors.accentOrange,
    ),
    QuickAction(
      title: 'Analytics',
      icon: Icons.insights_outlined,
      color: AppColors.primaryDark,
    ),
    QuickAction(
      title: 'Company Profile',
      icon: Icons.business_outlined,
      color: AppColors.success,
    ),
  ];

  static const List<JobOpening> activeJobs = [
    JobOpening(
      title: 'Senior Flutter Developer',
      department: 'Software Engineering',
      location: 'Islamabad',
      employmentType: 'Hybrid',
      salary: 'PKR 250K–350K',
      deadline: '25 July',
      applicants: 84,
      status: JobStatus.open,
    ),
    JobOpening(
      title: 'AI Engineer',
      department: 'Artificial Intelligence',
      location: 'Remote',
      employmentType: 'Full-time',
      salary: 'PKR 300K–420K',
      deadline: '30 July',
      applicants: 61,
      status: JobStatus.open,
    ),
    JobOpening(
      title: 'RPA Developer',
      department: 'Automation',
      location: 'Lahore',
      employmentType: 'On-site',
      salary: 'PKR 200K–280K',
      deadline: '28 July',
      applicants: 42,
      status: JobStatus.open,
    ),
  ];

  static const List<ApplicantPreview> latestApplicants = [
    ApplicantPreview(
      name: 'Ali Hassan',
      initials: 'AH',
      position: 'Senior Flutter Developer',
      experience: '5 Years',
      matchScore: 96,
      status: ApplicantStatus.reviewed,
      avatarColor: AppColors.primary,
    ),
    ApplicantPreview(
      name: 'Sara Khan',
      initials: 'SK',
      position: 'AI Engineer',
      experience: '4 Years',
      matchScore: 94,
      status: ApplicantStatus.shortlisted,
      avatarColor: AppColors.info,
    ),
    ApplicantPreview(
      name: 'Ahmed Raza',
      initials: 'AR',
      position: 'Backend Engineer',
      experience: '6 Years',
      matchScore: 98,
      status: ApplicantStatus.interviewScheduled,
      avatarColor: AppColors.accentOrange,
    ),
  ];

  static const List<PipelineStage> pipelineStages = [
    PipelineStage(label: 'Applications', count: 1247, percentage: 100),
    PipelineStage(label: 'Resume Screening', count: 486, percentage: 39),
    PipelineStage(label: 'Shortlisted', count: 142, percentage: 11.4),
    PipelineStage(label: 'Interview', count: 52, percentage: 4.2),
    PipelineStage(label: 'Offer Sent', count: 24, percentage: 1.9),
    PipelineStage(label: 'Hired', count: 19, percentage: 1.5),
  ];

  static const List<ChartPoint> monthlyApplications = [
    ChartPoint(label: 'Jan', value: 68),
    ChartPoint(label: 'Feb', value: 82),
    ChartPoint(label: 'Mar', value: 95),
    ChartPoint(label: 'Apr', value: 110),
    ChartPoint(label: 'May', value: 128),
    ChartPoint(label: 'Jun', value: 142),
  ];

  static const List<ChartPoint> hiringTrend = [
    ChartPoint(label: 'Jan', value: 2),
    ChartPoint(label: 'Feb', value: 3),
    ChartPoint(label: 'Mar', value: 2),
    ChartPoint(label: 'Apr', value: 4),
    ChartPoint(label: 'May', value: 3),
    ChartPoint(label: 'Jun', value: 5),
  ];

  static const List<DepartmentSlice> departmentApplications = [
    DepartmentSlice(
      department: 'Software Eng.',
      applications: 412,
      color: AppColors.primary,
    ),
    DepartmentSlice(
      department: 'AI / ML',
      applications: 328,
      color: AppColors.info,
    ),
    DepartmentSlice(
      department: 'RPA',
      applications: 186,
      color: AppColors.accentOrange,
    ),
    DepartmentSlice(
      department: 'DevOps',
      applications: 142,
      color: AppColors.success,
    ),
    DepartmentSlice(
      department: 'Other',
      applications: 179,
      color: AppColors.primaryDark,
    ),
  ];

  static const List<TopJobRow> topPerformingJobs = [
    TopJobRow(
      title: 'Senior Flutter Developer',
      applications: 84,
      hires: 3,
    ),
    TopJobRow(
      title: 'AI Engineer',
      applications: 61,
      hires: 2,
    ),
    TopJobRow(
      title: 'RPA Developer',
      applications: 42,
      hires: 2,
    ),
    TopJobRow(
      title: 'Backend Engineer',
      applications: 38,
      hires: 1,
    ),
  ];

  static const List<String> aiInsights = [
    'AI Engineer role has the highest application rate this month.',
    'Flutter Developer positions receive the highest candidate match score.',
    'Software Engineering talent demand increased by 18%.',
    'Average hiring time reduced by 24%.',
  ];

  static const List<ActivityEntry> recentActivity = [
    ActivityEntry(
      message: 'Ahmed Raza applied for AI Engineer.',
      timeAgo: '10 min ago',
      icon: Icons.person_add_alt_1_outlined,
      color: AppColors.info,
    ),
    ActivityEntry(
      message: 'Sara Khan shortlisted.',
      timeAgo: '25 min ago',
      icon: Icons.star_outline_rounded,
      color: AppColors.warning,
    ),
    ActivityEntry(
      message: 'Interview scheduled with Usman Ali.',
      timeAgo: '1 hour ago',
      icon: Icons.videocam_outlined,
      color: AppColors.accentOrange,
    ),
    ActivityEntry(
      message: 'New Flutter Developer position published.',
      timeAgo: '2 hours ago',
      icon: Icons.post_add_outlined,
      color: AppColors.primary,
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
