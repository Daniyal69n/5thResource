import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../applicant_details/applicant_details_screen.dart';
import '../job_listings/data/job_listing_models.dart';
import '../applicants/data/applicants_models.dart';
import '../schedule_interview/schedule_interview_screen.dart';
import '../resume_viewer/resume_viewer_screen.dart';
import 'data/recruitment_status_data.dart';
import 'data/recruitment_status_models.dart';
import 'widgets/recruitment_candidate_sheet.dart';
import 'widgets/recruitment_kanban_board.dart';
import 'widgets/recruitment_status_activity.dart';
import 'widgets/recruitment_status_analytics.dart';
import 'widgets/recruitment_status_app_bar.dart';
import 'widgets/recruitment_status_empty_state.dart';
import 'widgets/recruitment_status_job_summary.dart';
import 'widgets/recruitment_status_notes.dart';
import 'widgets/recruitment_status_performance.dart';
import 'widgets/recruitment_status_pipeline_overview.dart';
import 'widgets/recruitment_status_search_filter.dart';

/// Premium recruitment pipeline board with drag-and-drop kanban.
class RecruitmentStatusScreen extends StatefulWidget {
  const RecruitmentStatusScreen({
    super.key,
    required this.job,
  });

  final JobListing job;

  @override
  State<RecruitmentStatusScreen> createState() => _RecruitmentStatusScreenState();
}

class _RecruitmentStatusScreenState extends State<RecruitmentStatusScreen>
    with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  late List<RecruitmentBoardCandidate> _board;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  RecruitmentFilterState _filters = RecruitmentFilterState.empty;
  String _notes = RecruitmentStatusData.defaultNotes;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _board = RecruitmentStatusData.initialBoard(widget.job);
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
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 550));
    if (!mounted) return;
    setState(() => _loading = false);
    _fadeController.forward(from: 0);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  List<RecruitmentBoardCandidate> get _filteredBoard =>
      RecruitmentStatusData.filterCandidates(_board, _filters);

  Map<PipelineKanbanStage, List<RecruitmentBoardCandidate>> get _columns =>
      RecruitmentStatusData.groupByStage(_filteredBoard);

  Future<void> _openScheduleInterview([ApplicantRecord? candidate]) async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => ScheduleInterviewScreen(
          candidate: candidate,
        ),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _moveCandidate(
    RecruitmentBoardCandidate candidate,
    PipelineKanbanStage toStage,
  ) {
    if (candidate.stage == toStage) return;

    setState(() {
      final index = _board.indexWhere((c) => c.id == candidate.id);
      if (index == -1) return;
      final updated = candidate.copyWith(
        stage: toStage,
        record: candidate.record.copyWith(status: toStage.toApplicantStatus()),
      );
      _board[index] = updated;
    });

    _showMessage(
      '${candidate.record.name} moved to ${toStage.label}.',
    );
  }

  Future<void> _openCandidateSheet(RecruitmentBoardCandidate candidate) async {
    final action = await RecruitmentCandidateSheet.show(context, candidate);
    if (!mounted || action == null) return;
    _handleQuickAction(candidate, action);
  }

  Future<void> _handleQuickAction(
    RecruitmentBoardCandidate candidate,
    RecruitmentQuickAction action,
  ) async {
    final record = candidate.record;
    switch (action) {
      case RecruitmentQuickAction.viewProfile:
        await Navigator.of(context).push(
          PageRouteBuilder<void>(
            pageBuilder: (_, __, ___) =>
                ApplicantDetailsScreen(applicant: record),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      case RecruitmentQuickAction.downloadResume:
        await Navigator.of(context).push(
          PageRouteBuilder<void>(
            pageBuilder: (_, __, ___) => ResumeViewerScreen(applicant: record),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      case RecruitmentQuickAction.shortlist:
        _moveCandidate(candidate, PipelineKanbanStage.shortlisted);
      case RecruitmentQuickAction.scheduleInterview:
        await _openScheduleInterview(record);
      case RecruitmentQuickAction.reject:
        _moveCandidate(candidate, PipelineKanbanStage.rejected);
      case RecruitmentQuickAction.hire:
        _moveCandidate(candidate, PipelineKanbanStage.hired);
      case RecruitmentQuickAction.sendEmail:
        _showMessage('Email composer opened for ${record.name}.');
      case RecruitmentQuickAction.message:
        _showMessage('Opening chat with ${record.name}.');
    }
  }

  Future<void> _openMoreMenu() async {
    final action = await RecruitmentStatusMoreSheet.show(context);
    switch (action) {
      case RecruitmentMenuAction.exportPipeline:
        _showMessage('Pipeline report exported.');
      case RecruitmentMenuAction.shareReport:
        _showMessage('Pipeline report shared.');
      case RecruitmentMenuAction.refresh:
        await _bootstrap();
      case RecruitmentMenuAction.settings:
        _showMessage('Pipeline settings opened.');
      case RecruitmentMenuAction.cancel:
      case null:
        break;
    }
  }

  void _clearFilters() {
    setState(() {
      _filters = RecruitmentFilterState.empty;
      _searchController.clear();
    });
  }

  void _scrollToSearch() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEmpty = _filteredBoard.isEmpty;
    final pipelineStages = RecruitmentStatusData.pipelineOverview(widget.job);
    final analytics = RecruitmentStatusData.analytics(widget.job);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      floatingActionButton: RecruitmentStatusScheduleFab(
        onPressed: () => _openScheduleInterview(),
      ),
      body: SafeArea(
        child: Column(
          children: [
            RecruitmentStatusAppBar(
              subtitle: widget.job.title,
              onBack: () => Navigator.of(context).pop(),
              onNotifications: () => _showMessage('No new notifications.'),
              onSearch: _scrollToSearch,
              onMore: _openMoreMenu,
            ),
            Expanded(
              child: _loading
                  ? const RecruitmentStatusSkeleton()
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
                              child: RecruitmentStatusJobSummaryCard(
                                job: widget.job,
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: RecruitmentStatusSearchFilter(
                                controller: _searchController,
                                filters: _filters,
                                onChanged: (v) => setState(
                                  () => _filters =
                                      _filters.copyWith(query: v),
                                ),
                                onFiltersChanged: (f) =>
                                    setState(() => _filters = f),
                                onClear: _clearFilters,
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: RecruitmentStatusPipelineOverview(
                                stages: pipelineStages,
                              ),
                            ),
                            if (isEmpty)
                              SliverFillRemaining(
                                hasScrollBody: false,
                                child: RecruitmentStatusEmptyState(
                                  onViewJob: () => Navigator.of(context).pop(),
                                ),
                              )
                            else ...[
                              SliverToBoxAdapter(
                                child: RecruitmentKanbanBoard(
                                  columns: _columns,
                                  onMove: _moveCandidate,
                                  onCandidateTap: _openCandidateSheet,
                                  onViewProfile: (c) => _handleQuickAction(
                                    c,
                                    RecruitmentQuickAction.viewProfile,
                                  ),
                                  onMessage: (c) => _handleQuickAction(
                                    c,
                                    RecruitmentQuickAction.message,
                                  ),
                                  onMore: _openCandidateSheet,
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: RecruitmentStatusAnalyticsCards(
                                  summary: analytics,
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: RecruitmentStatusPerformanceSection(
                                  job: widget.job,
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: RecruitmentStatusNotesSection(
                                  initialNotes: _notes,
                                  onSave: (v) => setState(() => _notes = v),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: RecruitmentStatusActivitySection(
                                  entries: RecruitmentStatusData.recentActivity(),
                                ),
                              ),
                              const SliverToBoxAdapter(
                                child: SizedBox(height: 100),
                              ),
                            ],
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
