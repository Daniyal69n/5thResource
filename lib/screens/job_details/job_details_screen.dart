import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gradient_button.dart';
import '../applicant_details/applicant_details_screen.dart';
import '../applicants/applicants_screen.dart';
import '../recruitment_status/recruitment_status_screen.dart';
import '../applicants/data/applicants_data.dart';
import '../create_job/widgets/create_job_section_card.dart';
import '../dashboard/data/dashboard_models.dart';
import '../delete_job/delete_job_confirmation.dart';
import '../delete_job/data/delete_job_models.dart';
import '../edit_job/edit_job_screen.dart';
import '../job_listings/data/job_listing_models.dart';
import 'data/job_details_data.dart';
import 'data/job_details_models.dart';
import 'widgets/job_details_activity_section.dart';
import 'widgets/job_details_analytics_sections.dart';
import 'widgets/job_details_app_bar.dart';
import 'widgets/job_details_applicants_section.dart';
import 'widgets/job_details_description_section.dart';
import 'widgets/job_details_header.dart';
import 'widgets/job_details_info_sections.dart';
import 'widgets/job_details_more_sheet.dart';
import 'widgets/job_details_notes_section.dart';
import 'widgets/job_details_performance_section.dart';
import 'widgets/job_details_quick_actions.dart';
import 'widgets/job_details_skeleton.dart';

/// Result returned when leaving job details screen.
enum JobDetailsResult {
  updated,
  deleted,
  closed,
  duplicated,
}

/// Premium job details dashboard for recruiters.
class JobDetailsScreen extends StatefulWidget {
  const JobDetailsScreen({super.key, required this.job});

  final JobListing job;

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen>
    with SingleTickerProviderStateMixin {
  late JobListing _job;
  late JobDetailsViewModel _viewModel;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  bool _loading = true;
  bool _bookmarked = false;

  @override
  void initState() {
    super.initState();
    _job = widget.job;
    _viewModel = JobDetailsData.fromListing(_job);

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );

    Future<void>.delayed(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() => _loading = false);
      _fadeController.forward();
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _refreshViewModel() {
    _viewModel = JobDetailsData.fromListing(_job);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _openEditJob() async {
    final result = await Navigator.of(context).push<EditJobResult>(
      PageRouteBuilder<EditJobResult>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            EditJobScreen(job: _job),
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
        setState(_refreshViewModel);
        _showMessage('${_job.title} updated successfully.');
      case EditJobResult.deleted:
        Navigator.of(context).pop(JobDetailsResult.deleted);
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
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                style: isDestructive
                    ? TextButton.styleFrom(foregroundColor: AppColors.error)
                    : null,
                child: Text(isDestructive ? 'Delete' : 'Confirm'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _closeJob() async {
    if (_job.status == JobStatus.closed) {
      _showMessage('This job is already closed.');
      return;
    }
    final confirm = await _confirmAction(
      title: 'Close Job',
      message: 'Close "${_job.title}"? Applicants will no longer apply.',
    );
    if (!confirm || !mounted) return;
    setState(() {
      _job = _job.copyWith(status: JobStatus.closed);
      _refreshViewModel();
    });
    _showMessage('Job closed successfully.');
  }

  Future<void> _deleteJob() async {
    final result = await DeleteJobConfirmation.show(context, job: _job);
    if (!mounted) return;
    switch (result) {
      case DeleteJobResult.deleted:
        Navigator.of(context).pop(JobDetailsResult.deleted);
      case DeleteJobResult.archived:
        setState(() {
          _job = _job.copyWith(status: JobStatus.closed);
          _refreshViewModel();
        });
      case DeleteJobResult.closed:
        setState(() {
          _job = _job.copyWith(status: JobStatus.closed);
          _refreshViewModel();
        });
        _showMessage('Job closed successfully.');
      case DeleteJobResult.cancelled:
      case DeleteJobResult.duplicate:
      case DeleteJobResult.failed:
        break;
    }
  }

  void _duplicateJob() {
    _showMessage('Job duplicated as draft.');
    Navigator.of(context).pop(JobDetailsResult.duplicated);
  }

  void _shareJob() {
    _showMessage('Share link copied for ${_job.title}');
  }

  Future<void> _openApplicantProfile(String name) async {
    final record = ApplicantsData.findByName(name, jobId: _job.id);
    if (record == null) {
      _showMessage('Profile not found for $name.');
      return;
    }
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ApplicantDetailsScreen(applicant: record),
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

  void _viewApplicants() {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ApplicantsScreen(job: _job),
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

  void _openRecruitmentPipeline() {
    Navigator.of(context).push(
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

  Future<void> _handleMenuAction(JobDetailsMenuAction action) async {
    switch (action) {
      case JobDetailsMenuAction.edit:
        await _openEditJob();
      case JobDetailsMenuAction.duplicate:
        _duplicateJob();
      case JobDetailsMenuAction.share:
        _shareJob();
      case JobDetailsMenuAction.close:
        await _closeJob();
      case JobDetailsMenuAction.archive:
        _showMessage('${_job.title} archived.');
      case JobDetailsMenuAction.delete:
        await _deleteJob();
      case JobDetailsMenuAction.cancel:
        break;
    }
  }

  Future<void> _showMoreMenu() async {
    final action = await JobDetailsMoreSheet.show(context);
    if (action != null) await _handleMenuAction(action);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            JobDetailsAppBar(
              onBack: () => Navigator.of(context).pop(),
              onShare: _shareJob,
              onBookmark: () => setState(() => _bookmarked = !_bookmarked),
              onMore: _showMoreMenu,
              isBookmarked: _bookmarked,
            ),
            Expanded(
              child: _loading
                  ? const JobDetailsSkeleton()
                  : FadeTransition(
                      opacity: _fadeAnimation,
                      child: CustomScrollView(
                        physics: const BouncingScrollPhysics(),
                        slivers: [
                          SliverToBoxAdapter(
                            child: Hero(
                              tag: 'job-header-${_job.id}',
                              child: JobDetailsHeader(job: _viewModel),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: JobDetailsQuickActions(
                              onEdit: _openEditJob,
                              onViewApplicants: _viewApplicants,
                              onViewPipeline: _openRecruitmentPipeline,
                              onShare: _shareJob,
                              onClose: _closeJob,
                              onDuplicate: _duplicateJob,
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.summaryTitle,
                              child: JobDetailsSummarySection(
                                rows: _viewModel.summaryRows,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.descriptionTitle,
                              child: JobDetailsDescriptionSection(
                                description: _viewModel.description,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.responsibilitiesTitle,
                              child: JobDetailsChecklistSection(
                                items: _viewModel.responsibilities,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.skillsTitle,
                              child: JobDetailsChipsSection(
                                items: _viewModel.skills,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.benefitsTitle,
                              child: JobDetailsBenefitChipsSection(
                                items: _viewModel.benefits,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.teamTitle,
                              child: JobDetailsTeamSection(
                                members: _viewModel.hiringTeam,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.statsTitle,
                              child: JobDetailsStatsGrid(
                                stats: _viewModel.applicationStats,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.pipelineTitle,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  JobDetailsPipelineSection(
                                    stages: _viewModel.pipeline,
                                  ),
                                  const SizedBox(height: 12),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton.icon(
                                      onPressed: _openRecruitmentPipeline,
                                      icon: const Icon(
                                        Icons.view_kanban_outlined,
                                        size: 18,
                                      ),
                                      label: const Text('Open Kanban Board'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: Text(
                                JobDetailsData.applicantsTitle,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textDark,
                                    ),
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: JobDetailsApplicantsSection(
                                applicants: _viewModel.topApplicants,
                                onViewProfile: (a) => _openApplicantProfile(a.name),
                                onShareJob: _shareJob,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.performanceTitle,
                              child: JobDetailsPerformanceSection(
                                job: _viewModel,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.activityTitle,
                              child: JobDetailsActivitySection(
                                entries: _viewModel.recentActivity,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: JobDetailsData.notesTitle,
                              subtitle: 'Private notes visible only to recruiters',
                              child: JobDetailsNotesSection(
                                initialNotes: _viewModel.defaultNotes,
                                onSave: (_) {},
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                              child: Column(
                                children: [
                                  GradientButton(
                                    label: JobDetailsData.viewApplicantsLabel,
                                    onPressed: _viewApplicants,
                                  ),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: OutlinedButton.icon(
                                      onPressed: _openEditJob,
                                      icon: const Icon(Icons.edit_outlined),
                                      label: Text(JobDetailsData.editJobLabel),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: AppColors.primary,
                                        side: const BorderSide(
                                          color: AppColors.primary,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: OutlinedButton.icon(
                                      onPressed: _closeJob,
                                      icon: const Icon(
                                        Icons.lock_outline_rounded,
                                      ),
                                      label: Text(JobDetailsData.closeJobLabel),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: AppColors.textGrey,
                                        side: const BorderSide(
                                          color: AppColors.borderLight,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
