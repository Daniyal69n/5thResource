import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../dashboard/data/dashboard_models.dart';
import '../job_listings/data/job_listing_models.dart';
import '../applicant_details/applicant_details_screen.dart';
import '../notifications/notifications_screen.dart';
import '../recruitment_status/recruitment_status_screen.dart';
import '../schedule_interview/data/schedule_interview_models.dart';
import '../schedule_interview/schedule_interview_screen.dart';
import '../search_filter_applicants/search_filter_applicants_screen.dart';
import '../resume_viewer/resume_viewer_screen.dart';
import 'data/applicants_data.dart';
import 'data/applicants_models.dart';
import 'widgets/applicant_list_card.dart';
import 'widgets/applicants_app_bar.dart';
import 'widgets/applicants_empty_state.dart';
import 'widgets/applicants_export_fab.dart';
import 'widgets/applicants_filter_chips.dart';
import 'widgets/applicants_filter_sheet.dart';
import 'widgets/applicants_job_summary_card.dart';
import 'widgets/applicants_search_bar.dart';
import 'widgets/applicants_skeleton.dart';
import 'widgets/applicants_summary_cards.dart';

/// Premium applicants list screen for recruiters.
class ApplicantsScreen extends StatefulWidget {
  const ApplicantsScreen({
    super.key,
    this.job,
    this.onBack,
    this.onProfile,
  });

  final JobListing? job;
  final VoidCallback? onBack;
  final VoidCallback? onProfile;

  @override
  State<ApplicantsScreen> createState() => _ApplicantsScreenState();
}

class _ApplicantsScreenState extends State<ApplicantsScreen>
    with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  late JobListing _job;
  late List<ApplicantRecord> _allApplicants;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  ApplicantListFilter _selectedFilter = ApplicantListFilter.all;
  ApplicantAdvancedFilters _advancedFilters = const ApplicantAdvancedFilters();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _job = widget.job ?? ApplicantsData.defaultJob();
    _allApplicants = ApplicantsData.applicantsForJob(_job.id);
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _loadApplicants();
  }

  Future<void> _loadApplicants() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() => _isLoading = false);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  List<ApplicantRecord> get _filteredApplicants {
    var list = List<ApplicantRecord>.from(_allApplicants);
    final query = _searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      list = list
          .where(
            (a) =>
                a.name.toLowerCase().contains(query) ||
                a.email.toLowerCase().contains(query) ||
                a.experience.toLowerCase().contains(query) ||
                a.skills.any((s) => s.toLowerCase().contains(query)),
          )
          .toList();
    }

    switch (_selectedFilter) {
      case ApplicantListFilter.all:
        break;
      case ApplicantListFilter.newApplications:
        list = list.where((a) => a.isNew).toList();
      case ApplicantListFilter.reviewed:
        list = list.where((a) => a.status == ApplicantStatus.reviewed).toList();
      case ApplicantListFilter.shortlisted:
        list =
            list.where((a) => a.status == ApplicantStatus.shortlisted).toList();
      case ApplicantListFilter.interview:
        list = list
            .where((a) => a.status == ApplicantStatus.interviewScheduled)
            .toList();
      case ApplicantListFilter.rejected:
        list = list.where((a) => a.status == ApplicantStatus.rejected).toList();
      case ApplicantListFilter.hired:
        list = list.where((a) => a.status == ApplicantStatus.hired).toList();
    }

    final f = _advancedFilters;
    if (f.experience != null) {
      list = list.where((a) => a.experience.contains(f.experience!.split(' ').first)).toList();
    }
    if (f.location != null) {
      list = list
          .where((a) => a.location.toLowerCase().contains(f.location!.toLowerCase()))
          .toList();
    }
    if (f.education != null) {
      list = list.where((a) => a.education == f.education).toList();
    }
    if (f.skill != null) {
      list = list
          .where((a) => a.skills.any((s) => s.toLowerCase() == f.skill!.toLowerCase()))
          .toList();
    }
    if (f.availability != null) {
      list = list.where((a) => a.availability == f.availability).toList();
    }
    if (f.minMatchScore != null && f.minMatchScore! > 0) {
      list = list.where((a) => a.matchScore >= f.minMatchScore!).toList();
    }

    switch (f.sort) {
      case ApplicantSortOption.newest:
        break;
      case ApplicantSortOption.oldest:
        list = list.reversed.toList();
      case ApplicantSortOption.highestMatch:
        list.sort((a, b) => b.matchScore.compareTo(a.matchScore));
      case ApplicantSortOption.experience:
        list.sort((a, b) => b.experienceYears.compareTo(a.experienceYears));
    }

    return list;
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleBack() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      widget.onBack?.call();
    }
  }

  Future<void> _openAdvancedFilters() async {
    final result = await ApplicantsFilterSheet.show(
      context,
      initial: _advancedFilters,
    );
    if (result != null && mounted) {
      setState(() => _advancedFilters = result);
    }
  }

  Future<void> _openSearchFilter() async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const SearchFilterApplicantsScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  Future<void> _openScheduleInterview(ApplicantRecord applicant) async {
    final result = await Navigator.of(context).push<ScheduleInterviewResult>(
      PageRouteBuilder<ScheduleInterviewResult>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ScheduleInterviewScreen(candidate: applicant),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );

    if (!mounted || result == null) return;
    if (result == ScheduleInterviewResult.scheduled) {
      _updateApplicant(
        applicant,
        status: ApplicantStatus.interviewScheduled,
        isNew: false,
      );
      _showMessage('Interview scheduled for ${applicant.name}.');
    }
  }

  Future<void> _openRecruitmentPipeline() async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            RecruitmentStatusScreen(job: _job),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  Future<void> _openApplicantDetails(ApplicantRecord applicant) async {
    final result = await Navigator.of(context).push<ApplicantDetailsResult>(
      PageRouteBuilder<ApplicantDetailsResult>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ApplicantDetailsScreen(applicant: applicant),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );

    if (!mounted || result == null) return;

    switch (result) {
      case ApplicantDetailsResult.shortlisted:
        _updateApplicant(
          applicant,
          status: ApplicantStatus.shortlisted,
          isNew: false,
        );
      case ApplicantDetailsResult.rejected:
        _updateApplicant(
          applicant,
          status: ApplicantStatus.rejected,
          isNew: false,
        );
      case ApplicantDetailsResult.hired:
        _updateApplicant(
          applicant,
          status: ApplicantStatus.hired,
          isNew: false,
        );
      case ApplicantDetailsResult.deleted:
        setState(() {
          _allApplicants =
              _allApplicants.where((a) => a.id != applicant.id).toList();
        });
    }
  }

  Future<void> _openResumeViewer(ApplicantRecord applicant) async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ResumeViewerScreen(applicant: applicant),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  void _handleApplicantAction(ApplicantRecord applicant, ApplicantAction action) {
    switch (action) {
      case ApplicantAction.shortlist:
        _updateApplicant(
          applicant,
          status: ApplicantStatus.shortlisted,
          isNew: false,
        );
        _showMessage('${applicant.name} shortlisted.');
      case ApplicantAction.scheduleInterview:
        _openScheduleInterview(applicant);
      case ApplicantAction.reject:
        _updateApplicant(
          applicant,
          status: ApplicantStatus.rejected,
          isNew: false,
        );
        _showMessage('${applicant.name} rejected.');
      case ApplicantAction.hire:
        _updateApplicant(
          applicant,
          status: ApplicantStatus.hired,
          isNew: false,
        );
        _showMessage('${applicant.name} marked as hired.');
      case ApplicantAction.downloadResume:
      case ApplicantAction.resume:
        _openResumeViewer(applicant);
      case ApplicantAction.viewNotes:
        _showMessage('Opening notes for ${applicant.name}.');
      case ApplicantAction.viewProfile:
        _openApplicantDetails(applicant);
      case ApplicantAction.message:
        _showMessage('Opening chat with ${applicant.name}.');
      case ApplicantAction.cancel:
        break;
    }
  }

  void _updateApplicant(
    ApplicantRecord applicant, {
    ApplicantStatus? status,
    bool? isNew,
  }) {
    setState(() {
      _allApplicants = _allApplicants
          .map(
            (a) => a.id == applicant.id
                ? a.copyWith(status: status, isNew: isNew)
                : a,
          )
          .toList();
    });
  }

  void _exportApplicants() {
    _showMessage('Exporting ${_filteredApplicants.length} applicants to Excel...');
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredApplicants;
    final isEmpty = _allApplicants.isEmpty;
    final noResults = !isEmpty && filtered.isEmpty;
    final stats = ApplicantsData.summaryStats(_job, _allApplicants);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      floatingActionButton: isEmpty
          ? null
          : ApplicantsExportFab(onPressed: _exportApplicants),
      body: SafeArea(
        child: Column(
          children: [
            ApplicantsAppBar(
              jobTitle: _job.title,
              onBack: _handleBack,
              onNotifications: () => openNotificationsScreen(context),
              onProfile: widget.onProfile,
            ),
            Expanded(
              child: _isLoading
                  ? const ApplicantsSkeleton()
                  : FadeTransition(
                      opacity: _fadeAnimation,
                      child: RefreshIndicator(
                        color: AppColors.primary,
                        onRefresh: _loadApplicants,
                        child: CustomScrollView(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(),
                          ),
                          slivers: [
                            SliverToBoxAdapter(
                              child: ApplicantsJobSummaryCard(job: _job),
                            ),
                            SliverToBoxAdapter(
                              child: ApplicantsSearchBar(
                                controller: _searchController,
                                onChanged: (_) => setState(() {}),
                                onVoiceSearch: () =>
                                    _showMessage('Voice search coming soon.'),
                                onTap: _openSearchFilter,
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    TextButton.icon(
                                      onPressed: _openRecruitmentPipeline,
                                      icon: const Icon(
                                        Icons.view_kanban_outlined,
                                        size: 18,
                                      ),
                                      label: const Text('Recruitment Pipeline'),
                                    ),
                                    TextButton.icon(
                                      onPressed: _openSearchFilter,
                                      icon: const Icon(
                                        Icons.manage_search_rounded,
                                        size: 18,
                                      ),
                                      label: const Text('Smart Search & Filters'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: ApplicantsFilterChips(
                                selected: _selectedFilter,
                                onSelected: (f) =>
                                    setState(() => _selectedFilter = f),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: OutlinedButton.icon(
                                    onPressed: _openAdvancedFilters,
                                    icon: Badge(
                                      isLabelVisible: _advancedFilters.hasActiveFilters,
                                      smallSize: 8,
                                      child: const Icon(Icons.tune_rounded, size: 18),
                                    ),
                                    label: const Text('Advanced Filters'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppColors.primary,
                                      side: BorderSide(
                                        color: AppColors.primary.withValues(alpha: 0.3),
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: ApplicantsSummaryCards(stats: stats),
                            ),
                            if (isEmpty || noResults)
                              SliverFillRemaining(
                                hasScrollBody: false,
                                child: ApplicantsEmptyState(isFiltered: noResults),
                              )
                            else
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                                sliver: SliverList.separated(
                                  itemCount: filtered.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 16),
                                  itemBuilder: (context, index) {
                                    final applicant = filtered[index];
                                    return ApplicantListCard(
                                      applicant: applicant,
                                      animationDelay:
                                          Duration(milliseconds: index * 60),
                                      onAction: (action) => _handleApplicantAction(
                                        applicant,
                                        action,
                                      ),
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
