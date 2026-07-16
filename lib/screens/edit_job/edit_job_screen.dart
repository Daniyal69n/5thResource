import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gradient_button.dart';
import '../create_job/data/create_job_data.dart';
import '../create_job/data/create_job_validators.dart';
import '../create_job/widgets/chip_tag_editor.dart';
import '../create_job/widgets/create_job_section_card.dart';
import '../create_job/widgets/job_preview_card.dart';
import '../delete_job/delete_job_confirmation.dart';
import '../delete_job/data/delete_job_models.dart';
import '../job_listings/data/job_listing_models.dart';
import '../registration/widgets/app_dropdown_field.dart';
import '../registration/widgets/app_form_field.dart';
import 'data/edit_job_data.dart';
import 'data/edit_job_models.dart';
import 'widgets/edit_job_app_bar.dart';
import 'widgets/edit_job_change_history_section.dart';
import 'widgets/edit_job_header_banner.dart';
import 'widgets/edit_job_more_sheet.dart';
import 'widgets/edit_job_performance_section.dart';
import 'widgets/edit_job_success_dialog.dart';
import 'widgets/edit_reorderable_responsibilities.dart';
import 'widgets/edit_skill_search_editor.dart';

/// Result returned when leaving edit job screen.
enum EditJobResult { updated, deleted, draftSaved }

/// Premium edit job screen with pre-filled data.
class EditJobScreen extends StatefulWidget {
  const EditJobScreen({super.key, required this.job});

  final JobListing job;

  @override
  State<EditJobScreen> createState() => _EditJobScreenState();
}

class _EditJobScreenState extends State<EditJobScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  late final EditJobDraft _draft;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  late final TextEditingController _titleController;
  late final TextEditingController _locationController;
  late final TextEditingController _referenceController;
  late final TextEditingController _minSalaryController;
  late final TextEditingController _maxSalaryController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _vacanciesController;
  late final TextEditingController _maxApplicantsController;
  late final TextEditingController _deadlineController;
  late final List<TextEditingController> _responsibilityControllers;

  String? _category;
  String? _department;
  String? _employmentType;
  String? _workMode;
  String? _currency;
  String? _salaryPeriod;
  String? _minExperience;
  String? _maxExperience;
  String? _education;
  String? _visibility;
  String? _recruiter;
  String? _hiringManager;
  Set<String> _skills = {};
  Set<String> _benefits = {};
  Set<String> _interviewPanel = {};
  DateTime? _deadline;
  bool _salaryNegotiable = false;
  bool _autoCloseJob = false;
  bool _emailNotifications = false;
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _draft = EditJobData.fromListing(widget.job);

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _fadeController.forward();

    _titleController = TextEditingController(text: _draft.title);
    _locationController = TextEditingController(text: _draft.location);
    _referenceController = TextEditingController(text: _draft.referenceNumber);
    _minSalaryController =
        TextEditingController(text: '${_draft.minSalary}');
    _maxSalaryController =
        TextEditingController(text: '${_draft.maxSalary}');
    _descriptionController = TextEditingController(text: _draft.description);
    _vacanciesController =
        TextEditingController(text: '${_draft.vacancies}');
    _maxApplicantsController =
        TextEditingController(text: '${_draft.maxApplicants}');
    _deadline = _draft.deadline;
    _deadlineController = TextEditingController(text: _formatDate(_deadline!));

    _category = _draft.category;
    _department = _draft.department;
    _employmentType = _draft.employmentType;
    _workMode = _draft.workMode;
    _currency = _draft.currency;
    _salaryPeriod = _draft.salaryPeriod;
    _minExperience = _draft.minExperience;
    _maxExperience = _draft.maxExperience;
    _education = _draft.education;
    _visibility = _draft.visibility;
    _recruiter = _draft.recruiter;
    _hiringManager = _draft.hiringManager;
    _skills = Set.from(_draft.skills);
    _benefits = Set.from(_draft.benefits);
    _interviewPanel = Set.from(_draft.interviewPanel);
    _salaryNegotiable = _draft.salaryNegotiable;
    _autoCloseJob = _draft.autoCloseJob;
    _emailNotifications = _draft.emailNotifications;

    _responsibilityControllers = _draft.responsibilities
        .map((r) => TextEditingController(text: r))
        .toList();

    _descriptionController.addListener(() => setState(() {}));
    _titleController.addListener(() => setState(() {}));
    _minSalaryController.addListener(() => setState(() {}));
    _maxSalaryController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scrollController.dispose();
    _titleController.dispose();
    _locationController.dispose();
    _referenceController.dispose();
    _minSalaryController.dispose();
    _maxSalaryController.dispose();
    _descriptionController.dispose();
    _vacanciesController.dispose();
    _maxApplicantsController.dispose();
    _deadlineController.dispose();
    for (final c in _responsibilityControllers) {
      c.dispose();
    }
    super.dispose();
  }

  String _formatDate(DateTime date) =>
      '${date.day} ${_monthName(date.month)} ${date.year}';

  String _monthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return months[month - 1];
  }

  String get _salaryPreview {
    if (_salaryNegotiable) return 'Negotiable';
    return '$_currency ${_minSalaryController.text} – ${_maxSalaryController.text} ($_salaryPeriod)';
  }

  void _reorderResponsibility(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final controller = _responsibilityControllers.removeAt(oldIndex);
      _responsibilityControllers.insert(newIndex, controller);
    });
  }

  void _addResponsibility() {
    setState(() => _responsibilityControllers.add(TextEditingController()));
  }

  void _removeResponsibility(int index) {
    setState(() {
      _responsibilityControllers[index].dispose();
      _responsibilityControllers.removeAt(index);
    });
  }

  void _toggleSkill(String s) {
    setState(() {
      if (_skills.contains(s)) {
        _skills.remove(s);
      } else {
        _skills.add(s);
      }
    });
  }

  void _toggleBenefit(String b) {
    setState(() {
      if (_benefits.contains(b)) {
        _benefits.remove(b);
      } else {
        _benefits.add(b);
      }
    });
  }

  Future<void> _pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline ?? DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(
                primary: AppColors.primary,
              ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _deadline = picked;
        _deadlineController.text = _formatDate(picked);
      });
    }
  }

  Future<void> _showInterviewPanelPicker() async {
    final temp = Set<String>.from(_interviewPanel);
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceLight,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModal) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Interview Panel',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: CreateJobData.interviewPanelOptions.map((name) {
                    final selected = temp.contains(name);
                    return FilterChip(
                      label: Text(name),
                      selected: selected,
                      onSelected: (_) => setModal(() {
                        if (selected) {
                          temp.remove(name);
                        } else {
                          temp.add(name);
                        }
                      }),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      setState(() => _interviewPanel = temp);
                      Navigator.pop(context);
                    },
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating));
  }

  bool _validate() {
    if (_skills.isEmpty) {
      _showSnackBar('Please select at least one required skill.');
      return false;
    }
    final salaryError = CreateJobValidators.salaryRange(
      min: _minSalaryController.text,
      max: _maxSalaryController.text,
      negotiable: _salaryNegotiable,
    );
    if (salaryError != null) {
      _showSnackBar(salaryError);
      return false;
    }
    final expError = CreateJobValidators.experienceRange(
      _minExperience,
      _maxExperience,
    );
    if (expError != null) {
      _showSnackBar(expError);
      return false;
    }
    final deadlineError = CreateJobValidators.deadline(_deadline);
    if (deadlineError != null) {
      _showSnackBar(deadlineError);
      return false;
    }
    if (!(_formKey.currentState?.validate() ?? false)) {
      _showSnackBar('Please fix the highlighted fields.');
      return false;
    }
    return true;
  }

  Future<void> _updateJob() async {
    if (!_validate()) return;
    setState(() => _isUpdating = true);
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    if (!mounted) return;
    setState(() => _isUpdating = false);

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => EditJobSuccessDialog(
        onViewJob: () => Navigator.pop(context, EditJobSuccessAction.viewJob),
        onBackToListings: () =>
            Navigator.pop(context, EditJobSuccessAction.backToListings),
      ),
    );

    if (!mounted) return;
    Navigator.of(context).pop(EditJobResult.updated);
  }

  Future<void> _saveDraft() async {
    if (!_validate()) return;
    _showSnackBar('Draft saved successfully.');
    Navigator.of(context).pop(EditJobResult.draftSaved);
  }

  Future<void> _deleteJob() async {
    final result = await DeleteJobConfirmation.show(
      context,
      job: widget.job,
    );
    if (!mounted) return;
    switch (result) {
      case DeleteJobResult.deleted:
        Navigator.of(context).pop(EditJobResult.deleted);
      case DeleteJobResult.archived:
        _showSnackBar('Job archived successfully.');
      case DeleteJobResult.closed:
        _showSnackBar('Job closed successfully.');
      case DeleteJobResult.cancelled:
      case DeleteJobResult.duplicate:
      case DeleteJobResult.failed:
        break;
    }
  }

  Future<void> _handleMore() async {
    final action = await EditJobMoreSheet.show(context);
    if (action == null || action == EditJobMenuAction.cancel) return;
    switch (action) {
      case EditJobMenuAction.duplicate:
        _showSnackBar('Job duplicated as draft.');
      case EditJobMenuAction.close:
        _showSnackBar('Job closed.');
      case EditJobMenuAction.archive:
        _showSnackBar('Job archived.');
      case EditJobMenuAction.delete:
        await _deleteJob();
      case EditJobMenuAction.share:
        _showSnackBar('Share link copied.');
      case EditJobMenuAction.cancel:
        break;
    }
  }

  Future<void> _handleBack() async {
    final leave = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Discard changes?'),
            content: const Text('Unsaved edits will be lost.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Keep Editing'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Discard'),
              ),
            ],
          ),
        ) ??
        false;
    if (leave && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final descLen = _descriptionController.text.length;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            children: [
              EditJobAppBar(
                onBack: _handleBack,
                onPreview: () => _showSnackBar('Previewing ${_titleController.text}'),
                onMore: _handleMore,
                isSaving: _isUpdating,
              ),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 32),
                    children: [
                      EditJobHeaderBanner(
                        lastUpdated: _draft.lastUpdated,
                        status: _draft.status,
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.jobInfoTitle,
                        child: Column(
                          children: [
                            AppFormField(
                              label: 'Job Title',
                              controller: _titleController,
                              hint: 'Job title',
                              prefixIcon: Icons.work_outline_rounded,
                              validator: CreateJobValidators.jobTitle,
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Department',
                              hint: 'Select',
                              items: CreateJobData.departments,
                              value: _department,
                              prefixIcon: Icons.apartment_outlined,
                              onChanged: (v) => setState(() => _department = v),
                              validator: (v) =>
                                  CreateJobValidators.dropdown(v, 'department'),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Job Category',
                              hint: 'Select',
                              items: CreateJobData.jobCategories,
                              value: _category,
                              prefixIcon: Icons.category_outlined,
                              onChanged: (v) => setState(() => _category = v),
                              validator: (v) =>
                                  CreateJobValidators.dropdown(v, 'category'),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Employment Type',
                              hint: 'Select',
                              items: CreateJobData.employmentTypes,
                              value: _employmentType,
                              prefixIcon: Icons.schedule_outlined,
                              onChanged: (v) =>
                                  setState(() => _employmentType = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'employment type',
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Work Mode',
                              hint: 'Select',
                              items: CreateJobData.workModes,
                              value: _workMode,
                              prefixIcon: Icons.laptop_mac_outlined,
                              onChanged: (v) => setState(() => _workMode = v),
                              validator: (v) =>
                                  CreateJobValidators.dropdown(v, 'work mode'),
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Office Location',
                              controller: _locationController,
                              hint: 'Location',
                              prefixIcon: Icons.location_on_outlined,
                              validator: CreateJobValidators.location,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Reference Number',
                              controller: _referenceController,
                              hint: 'REF-001',
                              prefixIcon: Icons.tag_outlined,
                              validator: (v) => CreateJobValidators.requiredField(
                                v,
                                'reference number',
                              ),
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.salaryTitle,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: AppFormField(
                                    label: 'Minimum Salary',
                                    controller: _minSalaryController,
                                    hint: 'Min',
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    validator: (v) => _salaryNegotiable
                                        ? null
                                        : CreateJobValidators.salary(
                                            v,
                                            'minimum salary',
                                          ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: AppFormField(
                                    label: 'Maximum Salary',
                                    controller: _maxSalaryController,
                                    hint: 'Max',
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    validator: (v) => _salaryNegotiable
                                        ? null
                                        : CreateJobValidators.salary(
                                            v,
                                            'maximum salary',
                                          ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: AppDropdownField(
                                    label: 'Currency',
                                    hint: 'Currency',
                                    items: CreateJobData.currencies,
                                    value: _currency,
                                    onChanged: (v) =>
                                        setState(() => _currency = v),
                                    validator: (v) => CreateJobValidators.dropdown(
                                      v,
                                      'currency',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: AppDropdownField(
                                    label: 'Salary Period',
                                    hint: 'Period',
                                    items: CreateJobData.salaryPeriods,
                                    value: _salaryPeriod,
                                    onChanged: (v) =>
                                        setState(() => _salaryPeriod = v),
                                    validator: (v) => CreateJobValidators.dropdown(
                                      v,
                                      'salary period',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SwitchListTile(
                              value: _salaryNegotiable,
                              onChanged: (v) =>
                                  setState(() => _salaryNegotiable = v),
                              title: const Text('Salary Negotiable'),
                              contentPadding: EdgeInsets.zero,
                              activeThumbColor: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.experienceTitle,
                        child: Column(
                          children: [
                            AppDropdownField(
                              label: 'Minimum Experience',
                              hint: 'Select',
                              items: CreateJobData.experienceOptions,
                              value: _minExperience,
                              onChanged: (v) =>
                                  setState(() => _minExperience = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'minimum experience',
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Maximum Experience',
                              hint: 'Select',
                              items: CreateJobData.experienceOptions,
                              value: _maxExperience,
                              onChanged: (v) =>
                                  setState(() => _maxExperience = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'maximum experience',
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Education Required',
                              hint: 'Select',
                              items: CreateJobData.educationOptions,
                              value: _education,
                              onChanged: (v) => setState(() => _education = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'education',
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Number of Vacancies',
                              controller: _vacanciesController,
                              hint: '1',
                              prefixIcon: Icons.people_outline_rounded,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              validator: (v) => CreateJobValidators.requiredField(
                                v,
                                'vacancies',
                              ),
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.descriptionTitle,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppFormField(
                              label: 'Job Description',
                              controller: _descriptionController,
                              hint: 'Description',
                              maxLines: 8,
                              validator: (v) => CreateJobValidators.description(
                                v,
                                minLength: EditJobData.descriptionMinLength,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                '$descLen / ${EditJobData.descriptionMinLength}+',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: descLen <
                                              EditJobData.descriptionMinLength
                                          ? AppColors.textGrey
                                          : AppColors.success,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.responsibilitiesTitle,
                        child: EditReorderableResponsibilities(
                          controllers: _responsibilityControllers,
                          onReorder: _reorderResponsibility,
                          onAdd: _addResponsibility,
                          onRemove: _removeResponsibility,
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.skillsTitle,
                        child: EditSkillSearchEditor(
                          selected: _skills,
                          suggestions: CreateJobData.suggestedSkills,
                          onToggle: _toggleSkill,
                          onAddCustom: _toggleSkill,
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.benefitsTitle,
                        child: ChipTagEditor(
                          title: 'Benefit',
                          selected: _benefits,
                          suggestions: CreateJobData.suggestedBenefits,
                          onToggle: _toggleBenefit,
                          onAddCustom: _toggleBenefit,
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.applicationTitle,
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: _pickDeadline,
                              child: AbsorbPointer(
                                child: AppFormField(
                                  label: 'Application Deadline',
                                  controller: _deadlineController,
                                  hint: 'Select date',
                                  prefixIcon: Icons.event_outlined,
                                  validator: (_) =>
                                      CreateJobValidators.deadline(_deadline),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Maximum Applicants',
                              controller: _maxApplicantsController,
                              hint: '100',
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              validator: CreateJobValidators.maxApplicants,
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Job Visibility',
                              hint: 'Select',
                              items: CreateJobData.visibilityOptions,
                              value: _visibility,
                              prefixIcon: Icons.visibility_outlined,
                              onChanged: (v) => setState(() => _visibility = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'visibility',
                              ),
                            ),
                            SwitchListTile(
                              value: _autoCloseJob,
                              onChanged: (v) =>
                                  setState(() => _autoCloseJob = v),
                              title: const Text('Auto Close Job'),
                              contentPadding: EdgeInsets.zero,
                              activeThumbColor: AppColors.primary,
                            ),
                            SwitchListTile(
                              value: _emailNotifications,
                              onChanged: (v) =>
                                  setState(() => _emailNotifications = v),
                              title: const Text('Receive Email Notifications'),
                              contentPadding: EdgeInsets.zero,
                              activeThumbColor: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.hiringTeamTitle,
                        child: Column(
                          children: [
                            AppDropdownField(
                              label: 'Assign Recruiter',
                              hint: 'Select',
                              items: CreateJobData.recruiters,
                              value: _recruiter,
                              onChanged: (v) => setState(() => _recruiter = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'recruiter',
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Assign Hiring Manager',
                              hint: 'Select',
                              items: CreateJobData.hiringManagers,
                              value: _hiringManager,
                              onChanged: (v) =>
                                  setState(() => _hiringManager = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'hiring manager',
                              ),
                            ),
                            const SizedBox(height: 16),
                            InkWell(
                              onTap: _showInterviewPanelPicker,
                              borderRadius: BorderRadius.circular(16),
                              child: InputDecorator(
                                decoration: const InputDecoration(
                                  labelText: 'Interview Panel',
                                  prefixIcon: Icon(Icons.groups_outlined),
                                ),
                                child: Text(
                                  _interviewPanel.isEmpty
                                      ? 'Select panel members'
                                      : _interviewPanel.join(', '),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.performanceTitle,
                        child: EditJobPerformanceSection(
                          metrics: _draft.performance,
                        ),
                      ),
                      CreateJobSectionCard(
                        title: EditJobData.historyTitle,
                        child: EditJobChangeHistorySection(
                          entries: _draft.changeHistory,
                        ),
                      ),
                      CreateJobSectionCard(
                        title: 'Live Preview',
                        child: JobPreviewCard(
                          jobTitle: _titleController.text,
                          location: _locationController.text,
                          employmentType: _employmentType ?? '',
                          salary: _salaryPreview,
                          experience:
                              '$_minExperience – $_maxExperience',
                          deadline: _deadlineController.text,
                          skills: _skills,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                        child: Column(
                          children: [
                            GradientButton(
                              label: EditJobData.updateLabel,
                              isLoading: _isUpdating,
                              onPressed: _isUpdating ? null : _updateJob,
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: OutlinedButton(
                                onPressed:
                                    _isUpdating ? null : _saveDraft,
                                style: OutlinedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  side: const BorderSide(
                                    color: AppColors.borderLight,
                                  ),
                                ),
                                child: Text(EditJobData.saveDraftLabel),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: OutlinedButton(
                                onPressed:
                                    _isUpdating ? null : _deleteJob,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.error,
                                  side: const BorderSide(color: AppColors.error),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(EditJobData.deleteLabel),
                              ),
                            ),
                          ],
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
    );
  }
}
