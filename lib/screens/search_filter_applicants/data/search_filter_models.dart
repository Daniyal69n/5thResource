import '../../applicants/data/applicants_models.dart';

/// Quick filter chips for search screen.
enum SearchQuickFilter {
  all,
  newApplications,
  reviewed,
  shortlisted,
  interview,
  rejected,
  hired,
  availableNow,
  remote,
  hybrid,
}

extension SearchQuickFilterLabel on SearchQuickFilter {
  String get label => switch (this) {
        SearchQuickFilter.all => 'All',
        SearchQuickFilter.newApplications => 'New',
        SearchQuickFilter.reviewed => 'Reviewed',
        SearchQuickFilter.shortlisted => 'Shortlisted',
        SearchQuickFilter.interview => 'Interview',
        SearchQuickFilter.rejected => 'Rejected',
        SearchQuickFilter.hired => 'Hired',
        SearchQuickFilter.availableNow => 'Available Now',
        SearchQuickFilter.remote => 'Remote',
        SearchQuickFilter.hybrid => 'Hybrid',
      };
}

enum SearchSortOption {
  highestMatch,
  newest,
  oldest,
  mostExperience,
  expectedSalary,
  availability,
  recentlyUpdated,
}

extension SearchSortOptionLabel on SearchSortOption {
  String get label => switch (this) {
        SearchSortOption.highestMatch => 'Highest Match Score',
        SearchSortOption.newest => 'Newest Applications',
        SearchSortOption.oldest => 'Oldest Applications',
        SearchSortOption.mostExperience => 'Most Experience',
        SearchSortOption.expectedSalary => 'Expected Salary',
        SearchSortOption.availability => 'Availability',
        SearchSortOption.recentlyUpdated => 'Recently Updated',
      };
}

/// Extended candidate for global search.
class SearchCandidate {
  const SearchCandidate({
    required this.record,
    required this.workMode,
    required this.university,
    required this.phone,
    required this.jobAppliedFor,
    required this.salaryValue,
    required this.updatedLabel,
  });

  final ApplicantRecord record;
  final String workMode;
  final String university;
  final String phone;
  final String jobAppliedFor;
  final int salaryValue;
  final String updatedLabel;
}

/// Saved search preset.
class SavedSearchPreset {
  const SavedSearchPreset({
    required this.id,
    required this.name,
    required this.lastUpdated,
    required this.queryHint,
  });

  final String id;
  final String name;
  final String lastUpdated;
  final String queryHint;
}

/// Search analytics summary.
class SearchAnalyticsSummary {
  const SearchAnalyticsSummary({
    required this.candidatesFound,
    required this.averageMatch,
    required this.immediateJoiners,
    required this.shortlisted,
  });

  final int candidatesFound;
  final int averageMatch;
  final int immediateJoiners;
  final int shortlisted;
}

/// Complete filter state for search screen.
class SearchFilterState {
  const SearchFilterState({
    this.quickFilter = SearchQuickFilter.all,
    this.experienceRanges = const {},
    this.educationLevels = const {},
    this.skills = const {},
    this.locations = const {},
    this.company,
    this.minSalary = 150000,
    this.maxSalary = 500000,
    this.availability = const {},
    this.applicationDate,
    this.jobAppliedFor,
    this.sort = SearchSortOption.highestMatch,
    this.minMatchScore = 50,
    this.aiQuery = '',
  });

  final SearchQuickFilter quickFilter;
  final Set<String> experienceRanges;
  final Set<String> educationLevels;
  final Set<String> skills;
  final Set<String> locations;
  final String? company;
  final double minSalary;
  final double maxSalary;
  final Set<String> availability;
  final String? applicationDate;
  final String? jobAppliedFor;
  final SearchSortOption sort;
  final double minMatchScore;
  final String aiQuery;

  bool get hasActiveFilters =>
      quickFilter != SearchQuickFilter.all ||
      experienceRanges.isNotEmpty ||
      educationLevels.isNotEmpty ||
      skills.isNotEmpty ||
      locations.isNotEmpty ||
      company != null ||
      minSalary > 150000 ||
      maxSalary < 500000 ||
      availability.isNotEmpty ||
      applicationDate != null ||
      jobAppliedFor != null ||
      minMatchScore > 50 ||
      aiQuery.isNotEmpty;

  SearchFilterState copyWith({
    SearchQuickFilter? quickFilter,
    Set<String>? experienceRanges,
    Set<String>? educationLevels,
    Set<String>? skills,
    Set<String>? locations,
    String? company,
    double? minSalary,
    double? maxSalary,
    Set<String>? availability,
    String? applicationDate,
    String? jobAppliedFor,
    SearchSortOption? sort,
    double? minMatchScore,
    String? aiQuery,
    bool clearCompany = false,
    bool clearApplicationDate = false,
    bool clearJobAppliedFor = false,
  }) {
    return SearchFilterState(
      quickFilter: quickFilter ?? this.quickFilter,
      experienceRanges: experienceRanges ?? this.experienceRanges,
      educationLevels: educationLevels ?? this.educationLevels,
      skills: skills ?? this.skills,
      locations: locations ?? this.locations,
      company: clearCompany ? null : (company ?? this.company),
      minSalary: minSalary ?? this.minSalary,
      maxSalary: maxSalary ?? this.maxSalary,
      availability: availability ?? this.availability,
      applicationDate:
          clearApplicationDate ? null : (applicationDate ?? this.applicationDate),
      jobAppliedFor:
          clearJobAppliedFor ? null : (jobAppliedFor ?? this.jobAppliedFor),
      sort: sort ?? this.sort,
      minMatchScore: minMatchScore ?? this.minMatchScore,
      aiQuery: aiQuery ?? this.aiQuery,
    );
  }

  static const empty = SearchFilterState();
}

/// Bottom sheet actions.
enum SearchFilterSheetAction {
  apply,
  clearAll,
  saveSearch,
  cancel,
}
