import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gradient_button.dart';
import '../applicants/data/applicants_models.dart';
import '../create_job/widgets/create_job_section_card.dart';
import 'data/resume_pdf_generator.dart';
import 'data/resume_viewer_data.dart';
import 'data/resume_viewer_models.dart';
import 'widgets/resume_pdf_viewer_section.dart';
import 'widgets/resume_viewer_app_bar.dart';
import 'widgets/resume_viewer_empty_state.dart';
import 'widgets/resume_viewer_header.dart';
import 'widgets/resume_viewer_more_sheet.dart';
import 'widgets/resume_viewer_notes_section.dart';
import 'widgets/resume_viewer_quick_actions.dart';
import 'widgets/resume_viewer_sections.dart';
import 'widgets/resume_viewer_skeleton.dart';

/// Premium resume viewer with PDF preview and AI analysis.
class ResumeViewerScreen extends StatefulWidget {
  const ResumeViewerScreen({
    super.key,
    required this.applicant,
    this.hasResume = true,
  });

  final ApplicantRecord applicant;
  final bool hasResume;

  @override
  State<ResumeViewerScreen> createState() => _ResumeViewerScreenState();
}

class _ResumeViewerScreenState extends State<ResumeViewerScreen>
    with SingleTickerProviderStateMixin {
  late ResumeViewerViewModel _viewModel;
  PdfControllerPinch? _pdfController;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  bool _loading = true;
  bool _pdfReady = false;
  String? _pdfError;
  ResumePdfFitMode _fitMode = ResumePdfFitMode.page;

  @override
  void initState() {
    super.initState();
    _viewModel = ResumeViewerData.fromApplicantRecord(
      widget.applicant,
      hasResume: widget.hasResume,
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );

    _bootstrap();
  }

  Future<void> _bootstrap() async {
    if (_viewModel.hasResume) {
      await _loadPdf();
    }
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() => _loading = false);
    _fadeController.forward();
  }

  Future<void> _loadPdf() async {
    try {
      final bytes = await ResumePdfGenerator.generate(_viewModel);
      _pdfController = PdfControllerPinch(
        document: PdfDocument.openData(bytes),
      );
      if (mounted) {
        setState(() {
          _pdfReady = true;
          _pdfError = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _pdfError = e.toString();
          _pdfReady = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _pdfController?.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _showMoreMenu() async {
    final action = await ResumeViewerMoreSheet.show(context);
    if (action == null || action == ResumeViewerMenuAction.cancel) return;

    switch (action) {
      case ResumeViewerMenuAction.fullscreen:
        _openFullscreen();
      case ResumeViewerMenuAction.exportPdf:
        _showMessage('Exporting ${_viewModel.file.fileName}...');
      case ResumeViewerMenuAction.emailResume:
        _showMessage('Opening email with resume attached...');
      case ResumeViewerMenuAction.saveOffline:
        _showMessage('Resume saved for offline access.');
      case ResumeViewerMenuAction.archive:
        _showMessage('Resume archived.');
      case ResumeViewerMenuAction.delete:
        _showMessage('Resume deleted.');
      case ResumeViewerMenuAction.cancel:
        break;
    }
  }

  void _openFullscreen() {
    final controller = _pdfController;
    if (controller == null) return;
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => ResumePdfFullscreen(
          controller: controller,
          pageCount: _viewModel.file.pageCount,
        ),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = _viewModel;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            ResumeViewerAppBar(
              onBack: () => Navigator.of(context).pop(),
              onDownload: () => _showMessage('Downloading ${vm.file.fileName}...'),
              onShare: () => _showMessage('Sharing ${vm.file.fileName}...'),
              onPrint: () => _showMessage('Sending ${vm.file.fileName} to printer...'),
              onMore: _showMoreMenu,
            ),
            Expanded(
              child: _loading
                  ? const ResumeViewerSkeleton()
                  : !vm.hasResume
                      ? ResumeViewerEmptyState(
                          onRequestResume: () =>
                              _showMessage('Resume request sent to ${vm.name}.'),
                        )
                      : FadeTransition(
                          opacity: _fadeAnimation,
                          child: CustomScrollView(
                            physics: const BouncingScrollPhysics(),
                            slivers: [
                              SliverToBoxAdapter(
                                child: ResumeViewerHeader(viewModel: vm),
                              ),
                              SliverToBoxAdapter(
                                child: ResumeViewerQuickActions(
                                  onDownload: () =>
                                      _showMessage('Downloading ${vm.file.fileName}...'),
                                  onShare: () =>
                                      _showMessage('Sharing ${vm.file.fileName}...'),
                                  onPrint: () =>
                                      _showMessage('Printing ${vm.file.fileName}...'),
                                  onSaveOffline: () =>
                                      _showMessage('Resume saved offline.'),
                                ),
                              ),
                              SliverToBoxAdapter(child: _buildPdfSection()),
                              SliverToBoxAdapter(
                                child: CreateJobSectionCard(
                                  title: ResumeViewerData.infoTitle,
                                  child: ResumeInfoSection(
                                    rows: ResumeViewerData.infoRows(vm),
                                  ),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: CreateJobSectionCard(
                                  title: ResumeViewerData.aiTitle,
                                  child: ResumeAiAnalysisSection(scores: vm.aiScores),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: CreateJobSectionCard(
                                  title: ResumeViewerData.skillsTitle,
                                  child: ResumeSkillsSection(skills: vm.skills),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: CreateJobSectionCard(
                                  title: ResumeViewerData.experienceTitle,
                                  child: ResumeExperienceSection(
                                    entries: vm.workExperience,
                                  ),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: CreateJobSectionCard(
                                  title: ResumeViewerData.educationTitle,
                                  child: ResumeEducationSection(education: vm.education),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: CreateJobSectionCard(
                                  title: ResumeViewerData.certificationsTitle,
                                  child: ResumeCertificationsSection(
                                    items: vm.certifications,
                                  ),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: CreateJobSectionCard(
                                  title: ResumeViewerData.notesTitle,
                                  subtitle: 'Private notes visible only to recruiters',
                                  child: ResumeViewerNotesSection(
                                    initialNotes: vm.defaultNotes,
                                    onSave: (_) {},
                                  ),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: CreateJobSectionCard(
                                  title: ResumeViewerData.activityTitle,
                                  child: ResumeActivitySection(entries: vm.activity),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                                  child: Column(
                                    children: [
                                      GradientButton(
                                        label: ResumeViewerData.downloadLabel,
                                        onPressed: () => _showMessage(
                                          'Downloading ${vm.file.fileName}...',
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      SizedBox(
                                        width: double.infinity,
                                        height: 50,
                                        child: OutlinedButton(
                                          onPressed: () => _showMessage(
                                            'Sharing ${vm.file.fileName}...',
                                          ),
                                          style: OutlinedButton.styleFrom(
                                            foregroundColor: AppColors.primary,
                                            side: const BorderSide(
                                              color: AppColors.primary,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(14),
                                            ),
                                          ),
                                          child: Text(ResumeViewerData.shareLabel),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        width: double.infinity,
                                        height: 50,
                                        child: OutlinedButton(
                                          onPressed: () => _showMessage(
                                            'Printing ${vm.file.fileName}...',
                                          ),
                                          style: OutlinedButton.styleFrom(
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(14),
                                            ),
                                          ),
                                          child: Text(ResumeViewerData.printLabel),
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

  Widget _buildPdfSection() {
    if (_pdfError != null) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          height: 200,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Text(
            'PDF preview unavailable.\n$_pdfError',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      );
    }

    if (!_pdfReady || _pdfController == null) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: SizedBox(
          height: 420,
          child: Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
        ),
      );
    }

    return ResumePdfViewerSection(
      controller: _pdfController!,
      pageCount: _viewModel.file.pageCount,
      fitMode: _fitMode,
      onFitModeChanged: (mode) => setState(() => _fitMode = mode),
      onFullscreen: _openFullscreen,
    );
  }
}
