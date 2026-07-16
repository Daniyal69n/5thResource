import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../dashboard/data/dashboard_models.dart';
import 'data/job_listing_data.dart';
import 'data/job_listing_models.dart';
import '../create_job/create_job_screen.dart';
import '../edit_job/edit_job_screen.dart';
import '../notifications/notifications_screen.dart';
import '../delete_job/delete_job_confirmation.dart';
import '../delete_job/data/delete_job_models.dart';
import '../job_details/job_details_screen.dart';
import 'widgets/create_job_fab.dart';
import 'widgets/job_empty_state.dart';
import 'widgets/job_filter_chips.dart';
import 'widgets/job_listing_card.dart';
import 'widgets/job_listing_skeleton.dart';
import 'widgets/job_listings_app_bar.dart';
import 'widgets/job_listings_header.dart';
import 'widgets/job_options_bottom_sheet.dart';
import 'widgets/job_search_bar.dart';
import 'widgets/job_summary_cards.dart';

/// Premium job listings screen for company users.
class JobListingsScreen extends StatefulWidget {
  const JobListingsScreen({
    super.key,
    this.onBack,
    this.onProfile,
  });

  final VoidCallback? onBack;
  final VoidCallback? onProfile;

  @override
  State<JobListingsScreen> createState() => _JobListingsScreenState();
}

class _JobListingsScreenState extends State<JobListingsScreen>
    with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  late List<JobListing> _allJobs;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  JobListFilter _selectedFilter = JobListFilter.all;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _allJobs = JobListingData.sampleJobs();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _loadJobs();
  }

  Future<void> _loadJobs() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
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

  List<JobListing> get _filteredJobs {
    var jobs = List<JobListing>.from(_allJobs);
    final query = _searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      jobs = jobs
          .where(
            (job) =>
                job.title.toLowerCase().contains(query) ||
                job.department.toLowerCase().contains(query) ||
                job.location.toLowerCase().contains(query),
          )
          .toList();
    }

    switch (_selectedFilter) {
      case JobListFilter.all:
        break;
      case JobListFilter.active:
        jobs = jobs.where((j) => j.status == JobStatus.open).toList();
      case JobListFilter.closed:
        jobs = jobs.where((j) => j.status == JobStatus.closed).toList();
      case JobListFilter.draft:
        jobs = jobs.where((j) => j.status == JobStatus.draft).toList();
      case JobListFilter.remote:
        jobs = jobs.where((j) => j.workMode == WorkMode.remote).toList();
      case JobListFilter.hybrid:
        jobs = jobs.where((j) => j.workMode == WorkMode.hybrid).toList();
      case JobListFilter.onsite:
        jobs = jobs.where((j) => j.workMode == WorkMode.onsite).toList();
      case JobListFilter.newest:
        jobs.sort((a, b) => b.postedDate.compareTo(a.postedDate));
      case JobListFilter.oldest:
        jobs.sort((a, b) => a.postedDate.compareTo(b.postedDate));
      case JobListFilter.highSalary:
        jobs.sort((a, b) => b.salaryMin.compareTo(a.salaryMin));
    }

    return jobs;
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _createJob() async {
    final created = await Navigator.of(context).push<bool>(
      PageRouteBuilder<bool>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const CreateJobScreen(),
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
    if (created == true && mounted) {
      _showMessage('Job listing updated successfully.');
    }
  }

  Future<void> _openJobDetails(JobListing job) async {
    final result = await Navigator.of(context).push<JobDetailsResult>(
      PageRouteBuilder<JobDetailsResult>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            JobDetailsScreen(job: job),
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
      case JobDetailsResult.deleted:
        setState(() {
          _allJobs = _allJobs.where((j) => j.id != job.id).toList();
        });
        _showMessage('${job.title} deleted.');
      case JobDetailsResult.closed:
        setState(() {
          _allJobs = _allJobs
              .map(
                (j) => j.id == job.id ? j.copyWith(status: JobStatus.closed) : j,
              )
              .toList();
        });
      case JobDetailsResult.updated:
      case JobDetailsResult.duplicated:
        break;
    }
  }

  Future<void> _openEditJob(JobListing job) async {
    final result = await Navigator.of(context).push<EditJobResult>(
      PageRouteBuilder<EditJobResult>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            EditJobScreen(job: job),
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
      case EditJobResult.updated:
      case EditJobResult.draftSaved:
        _showMessage('${job.title} updated successfully.');
      case EditJobResult.deleted:
        setState(() {
          _allJobs = _allJobs.where((j) => j.id != job.id).toList();
        });
        _showMessage('${job.title} deleted.');
    }
  }

  Future<void> _handleAction(JobListing job, JobListingAction action) async {
    if (action == JobListingAction.cancel) return;

    switch (action) {
      case JobListingAction.viewDetails:
        await _openJobDetails(job);
      case JobListingAction.edit:
        await _openEditJob(job);
      case JobListingAction.duplicate:
        setState(() {
          final copy = JobListing(
            id: 'job-${DateTime.now().millisecondsSinceEpoch}',
            title: '${job.title} (Copy)',
            company: job.company,
            department: job.department,
            location: job.location,
            employmentType: job.employmentType,
            workMode: job.workMode,
            salary: job.salary,
            salaryMin: job.salaryMin,
            experience: job.experience,
            applicants: 0,
            deadline: job.deadline,
            postedDate: DateTime.now(),
            status: JobStatus.draft,
          );
          _allJobs = [copy, ..._allJobs];
        });
        _showMessage('Job duplicated as draft.');
      case JobListingAction.close:
        if (job.status == JobStatus.closed) {
          _showMessage('This job is already closed.');
          return;
        }
        final confirm = await _confirmAction(
          title: 'Close Job',
          message: 'Close "${job.title}"? Applicants will no longer apply.',
        );
        if (confirm && mounted) {
          setState(() {
            _allJobs = _allJobs
                .map(
                  (j) => j.id == job.id
                      ? j.copyWith(status: JobStatus.closed)
                      : j,
                )
                .toList();
          });
          _showMessage('Job closed successfully.');
        }
      case JobListingAction.delete:
        final result = await DeleteJobConfirmation.show(context, job: job);
        if (!mounted) return;
        switch (result) {
          case DeleteJobResult.deleted:
            setState(() {
              _allJobs = _allJobs.where((j) => j.id != job.id).toList();
            });
          case DeleteJobResult.archived:
            setState(() {
              _allJobs = _allJobs
                  .map(
                    (j) => j.id == job.id
                        ? j.copyWith(status: JobStatus.closed)
                        : j,
                  )
                  .toList();
            });
          case DeleteJobResult.closed:
            setState(() {
              _allJobs = _allJobs
                  .map(
                    (j) => j.id == job.id
                        ? j.copyWith(status: JobStatus.closed)
                        : j,
                  )
                  .toList();
            });
            _showMessage('Job closed successfully.');
          case DeleteJobResult.cancelled:
          case DeleteJobResult.duplicate:
          case DeleteJobResult.failed:
            break;
        }
      case JobListingAction.share:
        _showMessage('Share link copied for ${job.title}');
      case JobListingAction.cancel:
        break;
    }
  }

  Future<bool> _confirmAction({
    required String title,
    required String message,
    bool isDestructive = false,
  }) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                style: isDestructive
                    ? FilledButton.styleFrom(
                        backgroundColor: AppColors.error,
                      )
                    : null,
                child: Text(isDestructive ? 'Delete' : 'Confirm'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _openMoreOptions(JobListing job) async {
    final action = await JobOptionsBottomSheet.show(
      context,
      jobTitle: job.title,
    );
    if (action != null) {
      await _handleAction(job, action);
    }
  }

  void _openFilterSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceLight,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filter Jobs',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: JobListingData.filterOptions.map((filter) {
                    final selected = _selectedFilter == filter;
                    return FilterChip(
                      label: Text(filter.label),
                      selected: selected,
                      onSelected: (_) {
                        setState(() => _selectedFilter = filter);
                        Navigator.pop(context);
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredJobs;
    final stats = JobListingData.summaryStats(_allJobs);
    final isEmpty = _allJobs.isEmpty;
    final noResults = !isEmpty && filtered.isEmpty;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      floatingActionButton: isEmpty ? null : CreateJobFab(onPressed: _createJob),
      body: SafeArea(
        child: Column(
          children: [
            JobListingsAppBar(
              onBack: widget.onBack,
              onNotifications: () => openNotificationsScreen(context),
              onProfile: widget.onProfile,
            ),
            Expanded(
              child: _isLoading
                  ? const JobListingSkeleton()
                  : FadeTransition(
                      opacity: _fadeAnimation,
                      child: RefreshIndicator(
                        color: AppColors.primary,
                        onRefresh: () async {
                          setState(() => _isLoading = true);
                          await _loadJobs();
                        },
                        child: CustomScrollView(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(),
                          ),
                          slivers: [
                            const SliverToBoxAdapter(
                              child: JobListingsHeader(),
                            ),
                            SliverToBoxAdapter(
                              child: JobSearchBar(
                                controller: _searchController,
                                onChanged: (_) => setState(() {}),
                                onFilterTap: _openFilterSheet,
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: JobFilterChips(
                                selected: _selectedFilter,
                                onSelected: (filter) =>
                                    setState(() => _selectedFilter = filter),
                              ),
                            ),
                            if (!isEmpty)
                              SliverToBoxAdapter(
                                child: JobSummaryCards(stats: stats),
                              ),
                            if (isEmpty || noResults)
                              SliverFillRemaining(
                                hasScrollBody: false,
                                child: JobEmptyState(
                                  isFiltered: noResults,
                                  onCreateJob: _createJob,
                                ),
                              )
                            else
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(
                                  20,
                                  20,
                                  20,
                                  100,
                                ),
                                sliver: SliverList.separated(
                                  itemCount: filtered.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 16),
                                  itemBuilder: (context, index) {
                                    final job = filtered[index];
                                    return JobListingCard(
                                      job: job,
                                      animationDelay: Duration(
                                        milliseconds: index * 80,
                                      ),
                                      onViewDetails: () => _handleAction(
                                        job,
                                        JobListingAction.viewDetails,
                                      ),
                                      onEdit: () => _handleAction(
                                        job,
                                        JobListingAction.edit,
                                      ),
                                      onMoreOptions: () =>
                                          _openMoreOptions(job),
                                      onAction: (action) =>
                                          _handleAction(job, action),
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
