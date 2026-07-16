import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../applicants/data/applicants_models.dart';
import '../create_job/widgets/create_job_section_card.dart';
import 'data/schedule_interview_data.dart';
import 'data/schedule_interview_models.dart';
import 'widgets/schedule_interview_agenda_section.dart';
import 'widgets/schedule_interview_app_bar.dart';
import 'widgets/schedule_interview_attachments_section.dart';
import 'widgets/schedule_interview_bottom_actions.dart';
import 'widgets/schedule_interview_calendar_reminders.dart';
import 'widgets/schedule_interview_candidate_card.dart';
import 'widgets/schedule_interview_checklist_section.dart';
import 'widgets/schedule_interview_details_section.dart';
import 'widgets/schedule_interview_email_section.dart';
import 'widgets/schedule_interview_location_section.dart';
import 'widgets/schedule_interview_more_sheet.dart';
import 'widgets/schedule_interview_panel_section.dart';
import 'widgets/schedule_interview_success_dialog.dart';
import 'widgets/schedule_interview_summary_card.dart';

/// Premium interview scheduling screen for recruiters.
class ScheduleInterviewScreen extends StatefulWidget {
  const ScheduleInterviewScreen({
    super.key,
    this.candidate,
  });

  final ApplicantRecord? candidate;

  @override
  State<ScheduleInterviewScreen> createState() => _ScheduleInterviewScreenState();
}

class _ScheduleInterviewScreenState extends State<ScheduleInterviewScreen>
    with SingleTickerProviderStateMixin {
  late final ApplicantRecord _candidate;
  late ScheduleInterviewFormState _form;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  late final TextEditingController _titleController;
  late final TextEditingController _agendaController;
  late final TextEditingController _meetingLinkController;
  late final TextEditingController _officeController;
  late final TextEditingController _roomController;
  late final TextEditingController _buildingController;
  late final TextEditingController _addressController;
  late final TextEditingController _subjectController;
  late final TextEditingController _messageController;

  bool _loading = true;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _candidate = widget.candidate ?? ScheduleInterviewData.defaultCandidate();
    _form = ScheduleInterviewData.initialForm(_candidate);

    _titleController = TextEditingController(text: _form.title);
    _agendaController = TextEditingController(text: _form.agenda);
    _meetingLinkController = TextEditingController(text: _form.meetingLink);
    _officeController = TextEditingController(text: _form.officeName);
    _roomController = TextEditingController(text: _form.roomNumber);
    _buildingController = TextEditingController(text: _form.building);
    _addressController = TextEditingController(text: _form.address);
    _subjectController = TextEditingController(text: _form.emailSubject);
    _messageController = TextEditingController(text: _form.emailMessage);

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
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _loading = false);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _agendaController.dispose();
    _meetingLinkController.dispose();
    _officeController.dispose();
    _roomController.dispose();
    _buildingController.dispose();
    _addressController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _updateForm(ScheduleInterviewFormState next) {
    setState(() => _form = next);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _form.date ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppColors.primary,
                ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) _updateForm(_form.copyWith(date: picked));
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _form.time ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppColors.primary,
                ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) _updateForm(_form.copyWith(time: picked));
  }

  Future<void> _openMoreMenu() async {
    final action = await ScheduleInterviewMoreSheet.show(context);
    switch (action) {
      case ScheduleInterviewMenuAction.duplicate:
        _showMessage('Interview schedule duplicated.');
      case ScheduleInterviewMenuAction.reschedule:
        await _pickDate();
      case ScheduleInterviewMenuAction.cancelInterview:
        if (!mounted) return;
        Navigator.of(context).pop(ScheduleInterviewResult.cancelled);
      case ScheduleInterviewMenuAction.share:
        _showMessage('Interview details shared.');
      case ScheduleInterviewMenuAction.print:
        _showMessage('Printing interview details.');
      case ScheduleInterviewMenuAction.dismiss:
      case null:
        break;
    }
  }

  void _previewEmail() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Email Preview'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Subject: ${_form.emailSubject}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              Text(_form.emailMessage),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _submit({required bool draft}) async {
    if (!draft) {
      if (_form.title.trim().isEmpty) {
        _showMessage('Please enter an interview title.');
        return;
      }
      if (_form.date == null || _form.time == null) {
        _showMessage('Please select interview date and time.');
        return;
      }
      if (_form.selectedInterviewerIds.isEmpty) {
        _showMessage('Please assign at least one interviewer.');
        return;
      }
    }

    setState(() => _submitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _submitting = false);

    if (draft) {
      _showMessage('Interview draft saved.');
      Navigator.of(context).pop(ScheduleInterviewResult.draftSaved);
      return;
    }

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => ScheduleInterviewSuccessDialog(
        onViewInterview: () {
          Navigator.pop(ctx);
          Navigator.of(context).pop(ScheduleInterviewResult.scheduled);
        },
        onBackToApplicants: () {
          Navigator.pop(ctx);
          Navigator.of(context).pop(ScheduleInterviewResult.scheduled);
        },
      ),
    );
  }

  void _toggleChecklist(String id, bool checked) {
    final next = _form.checklist
        .map((item) => item.id == id ? item.copyWith(checked: checked) : item)
        .toList();
    _updateForm(_form.copyWith(checklist: next));
  }

  void _deleteAttachment(InterviewAttachment file) {
    final next =
        _form.attachments.where((a) => a.id != file.id).toList(growable: false);
    _updateForm(_form.copyWith(attachments: next));
    _showMessage('${file.name} removed.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            ScheduleInterviewAppBar(
              onBack: () =>
                  Navigator.of(context).pop(ScheduleInterviewResult.cancelled),
              onNotifications: () => _showMessage('No new notifications.'),
              onMore: _openMoreMenu,
            ),
            Expanded(
              child: _loading
                  ? const ScheduleInterviewSkeleton()
                  : FadeTransition(
                      opacity: _fadeAnimation,
                      child: ListView(
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        children: [
                          ScheduleInterviewCandidateCard(
                            candidate: _candidate,
                          ),
                          CreateJobSectionCard(
                            title: ScheduleInterviewData.detailsTitle,
                            child: ScheduleInterviewDetailsSection(
                              state: _form,
                              titleController: _titleController,
                              onChanged: _updateForm,
                              onPickDate: _pickDate,
                              onPickTime: _pickTime,
                            ),
                          ),
                          CreateJobSectionCard(
                            title: ScheduleInterviewData.locationTitle,
                            child: ScheduleInterviewLocationSection(
                              state: _form,
                              meetingLinkController: _meetingLinkController,
                              officeController: _officeController,
                              roomController: _roomController,
                              buildingController: _buildingController,
                              addressController: _addressController,
                              onChanged: _updateForm,
                            ),
                          ),
                          CreateJobSectionCard(
                            title: ScheduleInterviewData.panelTitle,
                            subtitle: ScheduleInterviewData.panelSubtitle,
                            child: ScheduleInterviewPanelSection(
                              selectedIds: _form.selectedInterviewerIds,
                              onChanged: (ids) => _updateForm(
                                _form.copyWith(selectedInterviewerIds: ids),
                              ),
                            ),
                          ),
                          CreateJobSectionCard(
                            title: ScheduleInterviewData.agendaTitle,
                            child: ScheduleInterviewAgendaSection(
                              controller: _agendaController,
                              onChanged: (v) =>
                                  _updateForm(_form.copyWith(agenda: v)),
                            ),
                          ),
                          CreateJobSectionCard(
                            title: ScheduleInterviewData.checklistTitle,
                            child: ScheduleInterviewChecklistSection(
                              items: _form.checklist,
                              onToggle: _toggleChecklist,
                            ),
                          ),
                          CreateJobSectionCard(
                            title: ScheduleInterviewData.attachmentsTitle,
                            child: ScheduleInterviewAttachmentsSection(
                              attachments: _form.attachments,
                              onUpload: () =>
                                  _showMessage('Document upload opened.'),
                              onPreview: (f) =>
                                  _showMessage('Previewing ${f.name}.'),
                              onReplace: (f) =>
                                  _showMessage('Replacing ${f.name}.'),
                              onDelete: _deleteAttachment,
                            ),
                          ),
                          CreateJobSectionCard(
                            title: ScheduleInterviewData.emailTitle,
                            subtitle: ScheduleInterviewData.emailSubtitle,
                            child: ScheduleInterviewEmailSection(
                              state: _form,
                              subjectController: _subjectController,
                              messageController: _messageController,
                              onChanged: _updateForm,
                              onPreview: _previewEmail,
                            ),
                          ),
                          CreateJobSectionCard(
                            title: ScheduleInterviewData.calendarTitle,
                            child: ScheduleInterviewCalendarSection(
                              settings: _form.calendar,
                              onChanged: (v) =>
                                  _updateForm(_form.copyWith(calendar: v)),
                            ),
                          ),
                          CreateJobSectionCard(
                            title: ScheduleInterviewData.remindersTitle,
                            child: ScheduleInterviewRemindersSection(
                              settings: _form.reminders,
                              onChanged: (v) =>
                                  _updateForm(_form.copyWith(reminders: v)),
                            ),
                          ),
                          ScheduleInterviewSummaryCard(
                            candidate: _candidate,
                            state: _form,
                          ),
                          ScheduleInterviewBottomActions(
                            isLoading: _submitting,
                            onSchedule: () => _submit(draft: false),
                            onSaveDraft: () => _submit(draft: true),
                            onCancel: () => Navigator.of(context)
                                .pop(ScheduleInterviewResult.cancelled),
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
