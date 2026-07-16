import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gradient_button.dart';
import '../schedule_interview/schedule_interview_screen.dart';
import '../resume_viewer/resume_viewer_screen.dart';
import '../applicants/data/applicants_models.dart';
import '../create_job/widgets/create_job_section_card.dart';
import '../dashboard/data/dashboard_models.dart';
import 'data/applicant_details_data.dart';
import 'data/applicant_details_models.dart';
import 'widgets/applicant_details_analytics_sections.dart';
import 'widgets/applicant_details_app_bar.dart';
import 'widgets/applicant_details_documents_sections.dart';
import 'widgets/applicant_details_header.dart';
import 'widgets/applicant_details_more_sheet.dart';
import 'widgets/applicant_details_notes_section.dart';
import 'widgets/applicant_details_profile_sections.dart';
import 'widgets/applicant_details_quick_actions.dart';
import 'widgets/applicant_details_skeleton.dart';

/// Result returned when leaving applicant details.
enum ApplicantDetailsResult {
  shortlisted,
  rejected,
  hired,
  deleted,
}

/// Premium 360-degree applicant profile screen.
class ApplicantDetailsScreen extends StatefulWidget {
  const ApplicantDetailsScreen({super.key, required this.applicant});

  final ApplicantRecord applicant;

  @override
  State<ApplicantDetailsScreen> createState() => _ApplicantDetailsScreenState();
}

class _ApplicantDetailsScreenState extends State<ApplicantDetailsScreen>
    with SingleTickerProviderStateMixin {
  late ApplicantDetailsViewModel _viewModel;
  late ApplicantStatus _status;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  bool _loading = true;
  bool _bookmarked = false;

  @override
  void initState() {
    super.initState();
    _viewModel = ApplicantDetailsData.fromRecord(widget.applicant);
    _status = _viewModel.status;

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

  Future<void> _openScheduleInterview() async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) =>
            ScheduleInterviewScreen(candidate: widget.applicant),
        transitionsBuilder: (_, animation, __, child) {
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

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _openResumeViewer() async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ResumeViewerScreen(applicant: widget.applicant),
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

  Future<void> _showMoreMenu() async {
    final action = await ApplicantDetailsMoreSheet.show(context);
    if (action == null || action == ApplicantDetailsMenuAction.cancel) return;

    switch (action) {
      case ApplicantDetailsMenuAction.share:
        _showMessage('Share link copied for ${_viewModel.name}.');
      case ApplicantDetailsMenuAction.downloadResume:
        _showMessage('Downloading ${_viewModel.resume.name}...');
      case ApplicantDetailsMenuAction.exportProfile:
        _showMessage('Exporting profile for ${_viewModel.name}...');
      case ApplicantDetailsMenuAction.archive:
        _showMessage('${_viewModel.name} archived.');
      case ApplicantDetailsMenuAction.delete:
        final confirm = await _confirmDelete();
        if (confirm && mounted) {
          Navigator.of(context).pop(ApplicantDetailsResult.deleted);
        }
      case ApplicantDetailsMenuAction.cancel:
        break;
    }
  }

  Future<bool> _confirmDelete() async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete Application'),
            content: Text(
              'Permanently delete ${_viewModel.name}\'s application?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                style: TextButton.styleFrom(foregroundColor: AppColors.error),
                child: const Text('Delete'),
              ),
            ],
          ),
        ) ??
        false;
  }

  void _shortlist() {
    setState(() => _status = ApplicantStatus.shortlisted);
    _showMessage('${_viewModel.name} shortlisted.');
    Navigator.of(context).pop(ApplicantDetailsResult.shortlisted);
  }

  void _reject() {
    setState(() => _status = ApplicantStatus.rejected);
    _showMessage('${_viewModel.name} rejected.');
    Navigator.of(context).pop(ApplicantDetailsResult.rejected);
  }

  void _hire() {
    setState(() => _status = ApplicantStatus.hired);
    _showMessage('${_viewModel.name} marked as hired.');
    Navigator.of(context).pop(ApplicantDetailsResult.hired);
  }

  @override
  Widget build(BuildContext context) {
    final vm = _viewModel;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            ApplicantDetailsAppBar(
              onBack: () => Navigator.of(context).pop(),
              onBookmark: () => setState(() => _bookmarked = !_bookmarked),
              onShare: () => _showMessage('Share link copied.'),
              onMore: _showMoreMenu,
              isBookmarked: _bookmarked,
            ),
            Expanded(
              child: _loading
                  ? const ApplicantDetailsSkeleton()
                  : FadeTransition(
                      opacity: _fadeAnimation,
                      child: CustomScrollView(
                        physics: const BouncingScrollPhysics(),
                        slivers: [
                          SliverToBoxAdapter(
                            child: ApplicantDetailsHeader(
                              applicant: vm.copyWithStatus(_status),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: ApplicantDetailsQuickActions(
                              onMessage: () =>
                                  _showMessage('Opening chat with ${vm.name}.'),
                              onCall: () => _showMessage('Calling ${vm.phone}...'),
                              onDownloadResume: _openResumeViewer,
                              onScheduleInterview: () => _showMessage(
                                'Scheduling interview for ${vm.name}.',
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.profileInfoTitle,
                              child: ApplicantProfileInfoSection(
                                rows: ApplicantDetailsData.infoRows(vm),
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.summaryTitle,
                              child: ApplicantSummarySection(
                                summary: vm.professionalSummary,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.experienceTitle,
                              child: ApplicantWorkExperienceSection(
                                entries: vm.workExperience,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.educationTitle,
                              child: ApplicantEducationSection(
                                education: vm.education,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.skillsTitle,
                              child: ApplicantSkillsSection(skills: vm.skills),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.certificationsTitle,
                              child: ApplicantCertificationsSection(
                                items: vm.certifications,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.projectsTitle,
                              child: ApplicantProjectsSection(
                                projects: vm.projects,
                                onGithub: (p) =>
                                    _showMessage('Opening ${p.githubUrl}'),
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.resumeTitle,
                              child: ApplicantResumeSection(
                                resume: vm.resume,
                                onPreview: _openResumeViewer,
                                onDownload: () =>
                                    _showMessage('Downloading ${vm.resume.name}'),
                                onShare: () =>
                                    _showMessage('Sharing ${vm.resume.name}'),
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.matchTitle,
                              child: ApplicantMatchAnalysisSection(
                                match: vm.matchAnalysis,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.pipelineTitle,
                              child: ApplicantPipelineSection(
                                stages: ApplicantDetailsData.pipelineForStatus(
                                  _status,
                                ),
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.interviewsTitle,
                              child: ApplicantInterviewSection(
                                interviews: vm.interviews,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.notesTitle,
                              subtitle: 'Private notes visible only to recruiters',
                              child: ApplicantDetailsNotesSection(
                                initialNotes: vm.defaultNotes,
                                onSave: (_) {},
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.attachmentsTitle,
                              child: ApplicantAttachmentsSection(
                                files: vm.attachments,
                                onPreview: (f) =>
                                    _showMessage('Previewing ${f.name}'),
                                onDownload: (f) =>
                                    _showMessage('Downloading ${f.name}'),
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: CreateJobSectionCard(
                              title: ApplicantDetailsData.activityTitle,
                              child: ApplicantTimelineSection(
                                entries: vm.timeline,
                              ),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                              child: Column(
                                children: [
                                  GradientButton(
                                    label: ApplicantDetailsData.scheduleInterviewLabel,
                                    onPressed: _openScheduleInterview,
                                  ),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: OutlinedButton(
                                      onPressed: _shortlist,
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: AppColors.primary,
                                        side: const BorderSide(
                                          color: AppColors.primary,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                      ),
                                      child: Text(ApplicantDetailsData.shortlistLabel),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: OutlinedButton(
                                      onPressed: _reject,
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: AppColors.error,
                                        side: const BorderSide(color: AppColors.error),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                      ),
                                      child: Text(ApplicantDetailsData.rejectLabel),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: FilledButton(
                                      onPressed: _hire,
                                      style: FilledButton.styleFrom(
                                        backgroundColor: AppColors.success,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                      ),
                                      child: Text(ApplicantDetailsData.hireLabel),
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

extension on ApplicantDetailsViewModel {
  ApplicantDetailsViewModel copyWithStatus(ApplicantStatus status) {
    return ApplicantDetailsViewModel(
      id: id,
      name: name,
      initials: initials,
      position: position,
      company: company,
      location: location,
      experience: experience,
      expectedSalary: expectedSalary,
      availability: availability,
      matchScore: matchScore,
      status: status,
      avatarColor: avatarColor,
      email: email,
      phone: phone,
      linkedIn: linkedIn,
      portfolio: portfolio,
      github: github,
      nationality: nationality,
      address: address,
      languages: languages,
      dateApplied: dateApplied,
      professionalSummary: professionalSummary,
      workExperience: workExperience,
      education: education,
      skills: skills,
      certifications: certifications,
      projects: projects,
      resume: resume,
      matchAnalysis: matchAnalysis,
      pipeline: pipeline,
      interviews: interviews,
      defaultNotes: defaultNotes,
      attachments: attachments,
      timeline: timeline,
    );
  }
}
