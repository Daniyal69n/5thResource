import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../applicants/data/applicants_data.dart';
import '../../applicants/data/applicants_models.dart';
import '../../dashboard/data/dashboard_models.dart';
import 'search_filter_models.dart';

/// Static copy, options, and searchable candidate pool.
abstract final class SearchFilterData {
  static const String screenTitle = 'Search Applicants';
  static const String searchHint =
      'Search by candidate name, skills, company, university, email, phone number or keyword...';
  static const String aiTitle = 'AI Smart Candidate Search';
  static const String aiPlaceholder =
      'Senior Flutter Developer with Firebase experience and 5+ years in Islamabad';
  static const String generateResultsLabel = 'Generate Results';
  static const String advancedFiltersTitle = 'Advanced Filters';
  static const String saveSearchFabLabel = 'Save Current Search';
  static const String emptyTitle = 'No Matching Candidates';
  static const String emptySubtitle =
      'Try adjusting your search filters or broadening your criteria.';
  static const String clearFiltersLabel = 'Clear Filters';
  static const String savedSearchesTitle = 'Saved Searches';

  static const List<SearchQuickFilter> quickFilters = [
    SearchQuickFilter.all,
    SearchQuickFilter.newApplications,
    SearchQuickFilter.reviewed,
    SearchQuickFilter.shortlisted,
    SearchQuickFilter.interview,
    SearchQuickFilter.rejected,
    SearchQuickFilter.hired,
    SearchQuickFilter.availableNow,
    SearchQuickFilter.remote,
    SearchQuickFilter.hybrid,
  ];

  static const experienceOptions = [
    '0-1 Years',
    '1-3 Years',
    '3-5 Years',
    '5-8 Years',
    '8+ Years',
  ];

  static const educationOptions = [
    'Intermediate',
    "Bachelor's",
    "Master's",
    'MS/MPhil',
    'PhD',
  ];

  static const skillOptions = [
    'Flutter', 'Dart', 'Firebase', 'Node.js', 'React', 'Python',
    'AI', 'Machine Learning', 'TensorFlow', 'AWS', 'Azure',
    'Docker', 'Kubernetes', 'Git', 'REST API',
  ];

  static const locationOptions = [
    'Islamabad', 'Lahore', 'Karachi', 'Remote', 'Hybrid',
  ];

  static const companyOptions = [
    'Systems Limited',
    '10Pearls',
    'TechVentures',
    'Digital Solutions',
    'InnovatePK',
    'CloudNine Tech',
    'StartUp Hub',
    'Microsoft',
    'Google',
  ];

  static const availabilityOptions = [
    'Immediately',
    '15 Days',
    '30 Days',
    '60 Days',
  ];

  static const applicationDateOptions = [
    'Today',
    'Last 7 Days',
    'Last 30 Days',
    'Custom Date Range',
  ];

  static const jobOptions = [
    'Senior Flutter Developer',
    'AI Engineer',
    'Backend Developer',
    'RPA Engineer',
  ];

  static const matchMarkers = [50, 60, 70, 80, 90, 100];

  static const savedSearches = [
    SavedSearchPreset(
      id: 'ss-1',
      name: 'Flutter Developers',
      lastUpdated: '2 hours ago',
      queryHint: 'Flutter Dart Firebase',
    ),
    SavedSearchPreset(
      id: 'ss-2',
      name: 'AI Engineers',
      lastUpdated: 'Yesterday',
      queryHint: 'Python TensorFlow Machine Learning',
    ),
    SavedSearchPreset(
      id: 'ss-3',
      name: 'Remote Candidates',
      lastUpdated: '3 days ago',
      queryHint: 'Remote Immediately',
    ),
    SavedSearchPreset(
      id: 'ss-4',
      name: 'Senior Developers',
      lastUpdated: '1 week ago',
      queryHint: '5+ years experience',
    ),
  ];

  static List<String> suggestionsFor(String query) {
    if (query.trim().isEmpty) return [];
    final q = query.toLowerCase();
    const pool = [
      'Flutter Developer Islamabad',
      'Firebase REST API',
      'Senior Flutter Developer',
      'Systems Limited',
      'Capital University',
      'ali.hassan@email.com',
      'Machine Learning Python',
      'Remote Immediate',
    ];
    return pool.where((s) => s.toLowerCase().contains(q)).take(5).toList();
  }

  static List<SearchCandidate> allCandidates() {
    final base = ApplicantsData.applicantsForJob('job-1');
    final extras = _generatedCandidates();
    return [
      ...base.map(_wrap),
      ...extras,
    ];
  }

  static SearchCandidate _wrap(ApplicantRecord r) {
    final isRemote = r.location.toLowerCase() == 'remote';
    return SearchCandidate(
      record: r,
      workMode: isRemote ? 'Remote' : (r.id == 'app-1' ? 'Hybrid' : 'On-site'),
      university: r.education.contains('Master')
          ? 'LUMS'
          : 'Capital University of Science & Technology',
      phone: '+92 300 ${1000 + r.id.hashCode % 9000}',
      jobAppliedFor: r.position.contains('Flutter')
          ? 'Senior Flutter Developer'
          : 'Backend Developer',
      salaryValue: _parseSalary(r.expectedSalary),
      updatedLabel: r.appliedDate,
    );
  }

  static int _parseSalary(String s) {
    final digits = s.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length >= 6) return int.parse(digits.substring(0, 6));
    if (digits.isNotEmpty) return int.parse(digits);
    return 250000;
  }

  static List<SearchCandidate> _generatedCandidates() {
    final names = [
      ('Bilal Ahmed', 'BA', 4, 'Lahore', 'Node.js Developer', 'Backend Developer'),
      ('Zainab Shah', 'ZS', 3, 'Karachi', 'React Developer', 'Backend Developer'),
      ('Omar Farooq', 'OF', 8, 'Islamabad', 'Tech Lead', 'Senior Flutter Developer'),
      ('Ayesha Tariq', 'AT', 2, 'Islamabad', 'Junior Flutter Dev', 'Senior Flutter Developer'),
      ('Hamza Siddiqui', 'HS', 5, 'Remote', 'Cloud Engineer', 'AI Engineer'),
      ('Mariam Khan', 'MK', 6, 'Lahore', 'AI Engineer', 'AI Engineer'),
      ('Faisal Iqbal', 'FI', 1, 'Karachi', 'Intern Developer', 'RPA Engineer'),
      ('Nida Hussain', 'NH', 7, 'Islamabad', 'Senior Engineer', 'Senior Flutter Developer'),
      ('Tariq Mehmood', 'TM', 5, 'Hybrid', 'RPA Developer', 'RPA Engineer'),
      ('Sana Javed', 'SJ', 4, 'Remote', 'ML Engineer', 'AI Engineer'),
      ('Imran Qureshi', 'IQ', 9, 'Lahore', 'Architect', 'Senior Flutter Developer'),
      ('Rabia Akhtar', 'RA', 3, 'Islamabad', 'Flutter Dev', 'Senior Flutter Developer'),
      ('Kamran Ali', 'KA', 6, 'Karachi', 'Backend Lead', 'Backend Developer'),
      ('Hira Batool', 'HB', 2, 'Lahore', 'Associate Dev', 'RPA Engineer'),
      ('Danish Mahmood', 'DM', 5, 'Remote', 'DevOps Engineer', 'Backend Developer'),
      ('Laiba Noor', 'LN', 4, 'Islamabad', 'Full Stack', 'Senior Flutter Developer'),
      ('Waqas Raza', 'WR', 7, 'Karachi', 'Mobile Lead', 'Senior Flutter Developer'),
      ('Anum Sheikh', 'AS', 3, 'Hybrid', 'Software Engineer', 'AI Engineer'),
    ];

    final colors = [
      AppColors.primary,
      AppColors.info,
      AppColors.accentOrange,
      AppColors.primaryLight,
      AppColors.success,
      AppColors.warning,
    ];

    return List.generate(names.length, (i) {
      final n = names[i];
      final years = n.$3;
      final id = 'search-${i + 10}';
      final skills = _skillsFor(n.$5);
      final record = ApplicantRecord(
        id: id,
        name: n.$1,
        initials: n.$2,
        position: n.$5,
        experience: '$years Years Experience',
        experienceYears: years,
        company: SearchFilterData.companyOptions[i % companyOptions.length],
        location: n.$4,
        appliedDate: i.isEven ? 'Today' : 'Last 7 Days',
        expectedSalary: 'PKR ${(200 + years * 25) * 1000}',
        matchScore: (70 + (i * 3) % 28).clamp(70, 98),
        status: _statusFor(i),
        avatarColor: colors[i % colors.length],
        email: '${n.$1.toLowerCase().replaceAll(' ', '.')}@email.com',
        skills: skills,
        education: i % 3 == 0 ? "Master's Degree" : "Bachelor's Degree",
        availability: i % 4 == 0 ? 'Immediate' : '30 Days',
        isNew: i % 5 == 0,
        match: ApplicantMatchBreakdown(
          overall: (70 + (i * 3) % 28).clamp(70, 98),
          skills: 85 + i % 10,
          experience: 80 + i % 15,
          education: 75 + i % 20,
        ),
        activity: const [
          ApplicantActivityEntry(
            label: 'Applied',
            icon: Icons.person_add_outlined,
            color: AppColors.primary,
          ),
        ],
      );
      return SearchCandidate(
        record: record,
        workMode: n.$4 == 'Remote'
            ? 'Remote'
            : (n.$4 == 'Hybrid' ? 'Hybrid' : 'On-site'),
        university: i % 2 == 0
            ? 'FAST NUCES'
            : 'University of Punjab',
        phone: '+92 321 ${2000 + i * 111}',
        jobAppliedFor: n.$6,
        salaryValue: (200 + years * 25) * 1000,
        updatedLabel: '${i + 1} days ago',
      );
    });
  }

  static List<String> _skillsFor(String position) {
    if (position.contains('AI') || position.contains('ML')) {
      return ['Python', 'TensorFlow', 'Machine Learning', 'AI'];
    }
    if (position.contains('RPA')) {
      return ['Python', 'Automation', 'Git'];
    }
    if (position.contains('React') || position.contains('Node')) {
      return ['Node.js', 'React', 'REST API', 'Git'];
    }
    return ['Flutter', 'Dart', 'Firebase', 'REST API'];
  }

  static ApplicantStatus _statusFor(int i) {
    return switch (i % 6) {
      0 => ApplicantStatus.reviewed,
      1 => ApplicantStatus.shortlisted,
      2 => ApplicantStatus.interviewScheduled,
      3 => ApplicantStatus.hired,
      4 => ApplicantStatus.rejected,
      _ => ApplicantStatus.reviewed,
    };
  }

  static String experienceBucket(int years) {
    if (years <= 1) return '0-1 Years';
    if (years <= 3) return '1-3 Years';
    if (years <= 5) return '3-5 Years';
    if (years <= 8) return '5-8 Years';
    return '8+ Years';
  }

  static String normalizeEducation(String e) {
    if (e.contains('Master')) return "Master's";
    if (e.contains('PhD')) return 'PhD';
    return "Bachelor's";
  }

  static SearchAnalyticsSummary analyticsFor(List<SearchCandidate> results) {
    if (results.isEmpty) {
      return const SearchAnalyticsSummary(
        candidatesFound: 0,
        averageMatch: 0,
        immediateJoiners: 0,
        shortlisted: 0,
      );
    }
    final avg = results
            .map((c) => c.record.matchScore)
            .reduce((a, b) => a + b) ~/
        results.length;
  return SearchAnalyticsSummary(
      candidatesFound: results.length >= 6 ? 248 : results.length,
      averageMatch: avg,
      immediateJoiners: results
          .where((c) => c.record.availability.toLowerCase().contains('immediate'))
          .length,
      shortlisted: results
          .where((c) => c.record.status == ApplicantStatus.shortlisted)
          .length,
    );
  }
}
