import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../applicant_details/applicant_details_screen.dart';
import '../applicants/data/applicants_models.dart';
import '../dashboard/data/dashboard_models.dart';
import '../resume_viewer/resume_viewer_screen.dart';
import '../applicants/widgets/applicant_list_card.dart';
import '../create_job/widgets/create_job_section_card.dart';
import 'data/search_filter_data.dart';
import 'data/search_filter_models.dart';
import 'widgets/search_filter_advanced_card.dart';
import 'widgets/search_filter_ai_card.dart';
import 'widgets/search_filter_analytics_cards.dart';
import 'widgets/search_filter_app_bar.dart';
import 'widgets/search_filter_bottom_sheet.dart';
import 'widgets/search_filter_empty_state.dart';
import 'widgets/search_filter_global_search.dart';
import 'widgets/search_filter_quick_chips.dart';

/// Premium global applicant search and filter screen.
class SearchFilterApplicantsScreen extends StatefulWidget {
  const SearchFilterApplicantsScreen({super.key});

  @override
  State<SearchFilterApplicantsScreen> createState() =>
      _SearchFilterApplicantsScreenState();
}

class _SearchFilterApplicantsScreenState extends State<SearchFilterApplicantsScreen>
    with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();
  final _aiController = TextEditingController();
  final _scrollController = ScrollController();

  late final List<SearchCandidate> _allCandidates;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  SearchFilterState _filters = SearchFilterState.empty;
  List<String> _suggestions = [];
  bool _showSavedSearches = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _allCandidates = SearchFilterData.allCandidates();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _loading = false);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _aiController.dispose();
    _scrollController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  List<SearchCandidate> get _results {
    var list = List<SearchCandidate>.from(_allCandidates);
    final query = _searchController.text.trim().toLowerCase();
    final ai = _filters.aiQuery.toLowerCase();

    if (query.isNotEmpty) {
      list = list.where((c) => _matchesQuery(c, query)).toList();
    }

    if (ai.isNotEmpty) {
      final tokens = ai.split(RegExp(r'\s+')).where((t) => t.length > 2);
      list = list.where((c) {
        final blob = _blob(c);
        return tokens.every(blob.contains);
      }).toList();
    }

    list = _applyQuickFilter(list, _filters.quickFilter);
    list = _applyAdvancedFilters(list, _filters);
    list = _applySort(list, _filters.sort);
    return list;
  }

  String _blob(SearchCandidate c) {
    final r = c.record;
    return '${r.name} ${r.position} ${r.company} ${r.location} ${r.email} '
        '${c.university} ${c.phone} ${r.skills.join(' ')} ${c.jobAppliedFor}'
        .toLowerCase();
  }

  bool _matchesQuery(SearchCandidate c, String query) => _blob(c).contains(query);

  List<SearchCandidate> _applyQuickFilter(
    List<SearchCandidate> list,
    SearchQuickFilter filter,
  ) {
    switch (filter) {
      case SearchQuickFilter.all:
        return list;
      case SearchQuickFilter.newApplications:
        return list.where((c) => c.record.isNew).toList();
      case SearchQuickFilter.reviewed:
        return list.where((c) => c.record.status == ApplicantStatus.reviewed).toList();
      case SearchQuickFilter.shortlisted:
        return list.where((c) => c.record.status == ApplicantStatus.shortlisted).toList();
      case SearchQuickFilter.interview:
        return list
            .where((c) => c.record.status == ApplicantStatus.interviewScheduled)
            .toList();
      case SearchQuickFilter.rejected:
        return list.where((c) => c.record.status == ApplicantStatus.rejected).toList();
      case SearchQuickFilter.hired:
        return list.where((c) => c.record.status == ApplicantStatus.hired).toList();
      case SearchQuickFilter.availableNow:
        return list
            .where((c) => c.record.availability.toLowerCase().contains('immediate'))
            .toList();
      case SearchQuickFilter.remote:
        return list.where((c) => c.workMode == 'Remote').toList();
      case SearchQuickFilter.hybrid:
        return list.where((c) => c.workMode == 'Hybrid').toList();
    }
  }

  List<SearchCandidate> _applyAdvancedFilters(
    List<SearchCandidate> list,
    SearchFilterState f,
  ) {
    if (f.experienceRanges.isNotEmpty) {
      list = list
          .where((c) => f.experienceRanges
              .contains(SearchFilterData.experienceBucket(c.record.experienceYears)))
          .toList();
    }
    if (f.educationLevels.isNotEmpty) {
      list = list
          .where((c) => f.educationLevels
              .contains(SearchFilterData.normalizeEducation(c.record.education)))
          .toList();
    }
    if (f.skills.isNotEmpty) {
      list = list
          .where((c) => f.skills.every(
                (s) => c.record.skills.any((sk) => sk.toLowerCase() == s.toLowerCase()),
              ))
          .toList();
    }
    if (f.locations.isNotEmpty) {
      list = list.where((c) {
        return f.locations.any((loc) {
          if (loc == 'Remote') return c.workMode == 'Remote';
          if (loc == 'Hybrid') return c.workMode == 'Hybrid';
          return c.record.location.toLowerCase().contains(loc.toLowerCase());
        });
      }).toList();
    }
    if (f.company != null) {
      list = list
          .where((c) => c.record.company.toLowerCase() == f.company!.toLowerCase())
          .toList();
    }
    list = list
        .where((c) =>
            c.salaryValue >= f.minSalary && c.salaryValue <= f.maxSalary)
        .toList();
    if (f.availability.isNotEmpty) {
      list = list
          .where((c) => f.availability.any((a) => c.record.availability
              .toLowerCase()
              .contains(a.split(' ').first.toLowerCase())))
          .toList();
    }
    if (f.jobAppliedFor != null) {
      list = list.where((c) => c.jobAppliedFor == f.jobAppliedFor).toList();
    }
    list = list
        .where((c) => c.record.matchScore >= f.minMatchScore.round())
        .toList();
    return list;
  }

  List<SearchCandidate> _applySort(List<SearchCandidate> list, SearchSortOption sort) {
    final sorted = List<SearchCandidate>.from(list);
    switch (sort) {
      case SearchSortOption.highestMatch:
        sorted.sort((a, b) => b.record.matchScore.compareTo(a.record.matchScore));
      case SearchSortOption.newest:
        break;
      case SearchSortOption.oldest:
        sorted.sort((a, b) => a.record.id.compareTo(b.record.id));
      case SearchSortOption.mostExperience:
        sorted.sort(
          (a, b) => b.record.experienceYears.compareTo(a.record.experienceYears),
        );
      case SearchSortOption.expectedSalary:
        sorted.sort((a, b) => b.salaryValue.compareTo(a.salaryValue));
      case SearchSortOption.availability:
        sorted.sort((a, b) => a.record.availability.compareTo(b.record.availability));
      case SearchSortOption.recentlyUpdated:
        sorted.sort((a, b) => a.updatedLabel.compareTo(b.updatedLabel));
    }
    return sorted;
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  void _resetFilters() {
    setState(() {
      _filters = SearchFilterState.empty;
      _searchController.clear();
      _aiController.clear();
      _suggestions = [];
      _showSavedSearches = false;
    });
  }

  void _onSearchChanged(String value) {
    setState(() {
      _suggestions = SearchFilterData.suggestionsFor(value);
    });
  }

  void _generateAiResults() {
    setState(() {
      _filters = _filters.copyWith(aiQuery: _aiController.text.trim());
      _suggestions = [];
    });
    _showMessage('AI search results generated.');
  }

  Future<void> _openBottomSheet() async {
    final action = await SearchFilterBottomSheet.show(context);
    switch (action) {
      case SearchFilterSheetAction.apply:
        setState(() {});
        _showMessage('Filters applied.');
      case SearchFilterSheetAction.clearAll:
        _resetFilters();
      case SearchFilterSheetAction.saveSearch:
        _showMessage('Search saved successfully.');
      case SearchFilterSheetAction.cancel:
      case null:
        break;
    }
  }

  Future<void> _openApplicantDetails(ApplicantRecord record) async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => ApplicantDetailsScreen(applicant: record),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  Future<void> _openResume(ApplicantRecord record) async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => ResumeViewerScreen(applicant: record),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _handleAction(ApplicantRecord record, ApplicantAction action) {
    switch (action) {
      case ApplicantAction.viewProfile:
        _openApplicantDetails(record);
      case ApplicantAction.resume:
      case ApplicantAction.downloadResume:
        _openResume(record);
      case ApplicantAction.message:
        _showMessage('Opening chat with ${record.name}.');
      default:
        _showMessage('${action.label} for ${record.name}.');
    }
  }

  void _applySavedSearch(SavedSearchPreset preset) {
    _searchController.text = preset.queryHint;
    setState(() {
      _showSavedSearches = false;
      _suggestions = [];
    });
    _showMessage('Applied saved search "${preset.name}".');
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    final analytics = SearchFilterData.analyticsFor(results);
    final isEmpty = results.isEmpty;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      floatingActionButton: SearchFilterSaveFab(
        onPressed: () => _showMessage('Current search saved.'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SearchFilterAppBar(
              onBack: () => Navigator.of(context).pop(),
              onReset: _resetFilters,
              onSavedSearches: () =>
                  setState(() => _showSavedSearches = !_showSavedSearches),
            ),
            Expanded(
              child: _loading
                  ? const SearchFilterSkeleton()
                  : FadeTransition(
                      opacity: _fadeAnimation,
                      child: RefreshIndicator(
                        color: AppColors.primary,
                        onRefresh: _bootstrap,
                        child: CustomScrollView(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(),
                          ),
                          slivers: [
                            SliverToBoxAdapter(
                              child: SearchFilterGlobalSearch(
                                controller: _searchController,
                                suggestions: _suggestions,
                                onChanged: _onSearchChanged,
                                onSuggestionTap: (s) {
                                  _searchController.text = s;
                                  setState(() => _suggestions = []);
                                },
                                onVoiceSearch: () =>
                                    _showMessage('Voice search coming soon.'),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: SearchFilterAiCard(
                                controller: _aiController,
                                onGenerate: _generateAiResults,
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: SearchFilterQuickChips(
                                filters: SearchFilterData.quickFilters,
                                selected: _filters.quickFilter,
                                onSelected: (f) =>
                                    setState(() => _filters = _filters.copyWith(quickFilter: f)),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: OutlinedButton.icon(
                                    onPressed: _openBottomSheet,
                                    icon: const Icon(Icons.tune_rounded, size: 18),
                                    label: const Text('Filter Options'),
                                  ),
                                ),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: SearchFilterAdvancedCard(
                                state: _filters,
                                onChanged: (s) => setState(() => _filters = s),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: SearchFilterAnalyticsCards(summary: analytics),
                            ),
                            if (_showSavedSearches)
                              SliverToBoxAdapter(
                                child: CreateJobSectionCard(
                                  title: SearchFilterData.savedSearchesTitle,
                                  child: SearchFilterSavedSearches(
                                    presets: SearchFilterData.savedSearches,
                                    onApply: _applySavedSearch,
                                  ),
                                ),
                              ),
                            if (isEmpty)
                              SliverFillRemaining(
                                hasScrollBody: false,
                                child: SearchFilterEmptyState(
                                  onClearFilters: _resetFilters,
                                ),
                              )
                            else
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                                sliver: SliverList.separated(
                                  itemCount: results.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 16),
                                  itemBuilder: (context, index) {
                                    final candidate = results[index].record;
                                    return ApplicantListCard(
                                      applicant: candidate,
                                      animationDelay:
                                          Duration(milliseconds: index * 50),
                                      onAction: (a) =>
                                          _handleAction(candidate, a),
                                    );
                                  },
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
