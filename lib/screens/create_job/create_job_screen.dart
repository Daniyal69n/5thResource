import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gradient_button.dart';
import '../registration/widgets/app_dropdown_field.dart';
import '../registration/widgets/app_form_field.dart';
import 'data/create_job_data.dart';
import 'data/create_job_models.dart';
import 'data/create_job_validators.dart';
import 'widgets/chip_tag_editor.dart';
import 'widgets/create_job_app_bar.dart';
import 'widgets/create_job_attachments_section.dart';
import 'widgets/create_job_header.dart';
import 'widgets/create_job_section_card.dart';
import 'widgets/job_preview_card.dart';
import 'widgets/job_published_success_dialog.dart';
import 'widgets/responsibilities_editor.dart';

/// Premium create job screen for company users.
class CreateJobScreen extends StatefulWidget {
  const CreateJobScreen({super.key});

  @override
  State<CreateJobScreen> createState() => _CreateJobScreenState();
}

class _CreateJobScreenState extends State<CreateJobScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  late final TextEditingController _titleController;
  late final TextEditingController _locationController;
  late final TextEditingController _minSalaryController;
  late final TextEditingController _maxSalaryController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _maxApplicantsController;
  late final TextEditingController _referenceController;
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
  List<JobAttachmentState> _attachments = [];
  DateTime? _deadline;
  bool _salaryNegotiable = false;
  bool _isPublishing = false;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _fadeController.forward();

    _titleController = TextEditingController();
    _locationController = TextEditingController(text: 'Islamabad, Pakistan');
    _minSalaryController = TextEditingController(text: '250000');
    _maxSalaryController = TextEditingController(text: '350000');
    _descriptionController = TextEditingController();
    _maxApplicantsController = TextEditingController(text: '100');
    _referenceController = TextEditingController(text: 'JOB-5TH-2026');
    _deadlineController = TextEditingController();

    _category = 'Software Development';
    _department = 'Software Engineering';
    _employmentType = 'Full-Time';
    _workMode = 'Hybrid';
    _currency = 'PKR';
    _salaryPeriod = 'Monthly';
    _minExperience = '3–5 Years';
    _maxExperience = '5–8 Years';
    _education = "Bachelor's";
    _visibility = 'Public';
    _recruiter = CreateJobData.recruiters.first;
    _hiringManager = CreateJobData.hiringManagers.first;
    _skills = {'Flutter', 'Dart', 'REST API', 'Git'};
    _benefits = {'Health Insurance', 'Paid Leave', 'Remote Work', 'Laptop'};
    _attachments = CreateJobData.defaultAttachments();

    _responsibilityControllers = CreateJobData.defaultResponsibilities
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
    _minSalaryController.dispose();
    _maxSalaryController.dispose();
    _descriptionController.dispose();
    _maxApplicantsController.dispose();
    _referenceController.dispose();
    _deadlineController.dispose();
    for (final c in _responsibilityControllers) {
      c.dispose();
    }
    super.dispose();
  }

  String get _salaryPreview {
    if (_salaryNegotiable &&
        _minSalaryController.text.isEmpty &&
        _maxSalaryController.text.isEmpty) {
      return 'Negotiable';
    }
    final min = _minSalaryController.text.trim();
    final max = _maxSalaryController.text.trim();
    if (min.isEmpty && max.isEmpty) return '';
    return '$_currency $min – $max ($_salaryPeriod)';
  }

  void _addResponsibility() {
    setState(() {
      _responsibilityControllers.add(TextEditingController());
    });
  }

  void _removeResponsibility(int index) {
    setState(() {
      _responsibilityControllers[index].dispose();
      _responsibilityControllers.removeAt(index);
    });
  }

  void _toggleSkill(String skill) {
    setState(() {
      if (_skills.contains(skill)) {
        _skills.remove(skill);
      } else {
        _skills.add(skill);
      }
    });
  }

  void _toggleBenefit(String benefit) {
    setState(() {
      if (_benefits.contains(benefit)) {
        _benefits.remove(benefit);
      } else {
        _benefits.add(benefit);
      }
    });
  }

  Future<void> _pickDeadline() async {
    FocusScope.of(context).unfocus();
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline ?? DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      helpText: 'Application Deadline',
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
        _deadlineController.text =
            '${picked.day} ${_monthName(picked.month)} ${picked.year}';
      });
    }
  }

  String _monthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return months[month - 1];
  }

  void _uploadAttachment(int index) {
    setState(() {
      final att = _attachments[index];
      _attachments[index] = att.copyWith(
        fileName: '${att.label.split(' ').first.toLowerCase()}.pdf',
      );
    });
    _showSnackBar('${_attachments[index].label} uploaded.');
  }

  void _deleteAttachment(int index) {
    setState(() {
      _attachments[index] = _attachments[index].copyWith(clearFile: true);
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  Future<void> _showInterviewPanelPicker() async {
    final temp = Set<String>.from(_interviewPanel);
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceLight,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Interview Panel',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: CreateJobData.interviewPanelOptions.map((name) {
                        final selected = temp.contains(name);
                        return FilterChip(
                          label: Text(name),
                          selected: selected,
                          onSelected: (_) {
                            setModalState(() {
                              if (selected) {
                                temp.remove(name);
                              } else {
                                temp.add(name);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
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
            );
          },
        );
      },
    );
  }

  bool _validateForm({required bool publish}) {
    if (_skills.isEmpty) {
      _showSnackBar('Please add at least one required skill.');
      return false;
    }

    final deadlineError = CreateJobValidators.deadline(_deadline);
    if (deadlineError != null) {
      _showSnackBar(deadlineError);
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

    if (!(_formKey.currentState?.validate() ?? false)) {
      _showSnackBar('Please fix the highlighted fields.');
      return false;
    }

    return true;
  }

  Future<void> _saveDraft() async {
    if (!_validateForm(publish: false)) return;
    _showSnackBar('Job saved as draft.');
    if (mounted) Navigator.of(context).pop(true);
  }

  Future<void> _publishJob() async {
    if (!_validateForm(publish: true)) return;

    setState(() => _isPublishing = true);
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() => _isPublishing = false);

    final result = await showDialog<JobPublishResult>(
      context: context,
      barrierDismissible: false,
      builder: (context) => JobPublishedSuccessDialog(
        onViewJob: () => Navigator.pop(context, JobPublishResult.viewJob),
        onCreateAnother: () =>
            Navigator.pop(context, JobPublishResult.createAnother),
      ),
    );

    if (!mounted) return;

    if (result == JobPublishResult.viewJob) {
      Navigator.of(context).pop(true);
    } else if (result == JobPublishResult.createAnother) {
      Navigator.of(context).pop(true);
    }
  }

  Future<void> _handleBack() async {
    final leave = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Discard job?'),
            content: const Text('Unsaved changes will be lost.'),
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
              CreateJobAppBar(
                onBack: _handleBack,
                onSaveDraft: _saveDraft,
                onSave: _saveDraft,
                isSaving: _isPublishing,
              ),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 32),
                    children: [
                      const CreateJobHeader(),
                      CreateJobSectionCard(
                        title: CreateJobData.jobDetailsTitle,
                        child: Column(
                          children: [
                            AppFormField(
                              label: 'Job Title',
                              controller: _titleController,
                              hint: 'e.g. Senior Flutter Developer',
                              prefixIcon: Icons.work_outline_rounded,
                              validator: CreateJobValidators.jobTitle,
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Job Category',
                              hint: 'Select category',
                              items: CreateJobData.jobCategories,
                              value: _category,
                              prefixIcon: Icons.category_outlined,
                              onChanged: (v) => setState(() => _category = v),
                              validator: (v) =>
                                  CreateJobValidators.dropdown(v, 'category'),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Department',
                              hint: 'Select department',
                              items: CreateJobData.departments,
                              value: _department,
                              prefixIcon: Icons.apartment_outlined,
                              onChanged: (v) => setState(() => _department = v),
                              validator: (v) =>
                                  CreateJobValidators.dropdown(v, 'department'),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Employment Type',
                              hint: 'Select type',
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
                              hint: 'Select work mode',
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
                              hint: 'City, Country',
                              prefixIcon: Icons.location_on_outlined,
                              validator: CreateJobValidators.location,
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.salaryTitle,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: AppFormField(
                                    label: 'Minimum Salary',
                                    controller: _minSalaryController,
                                    hint: '250000',
                                    prefixIcon: Icons.payments_outlined,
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
                                    hint: '350000',
                                    prefixIcon: Icons.payments_outlined,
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
                            const SizedBox(height: 8),
                            CheckboxListTile(
                              value: _salaryNegotiable,
                              onChanged: (v) =>
                                  setState(() => _salaryNegotiable = v ?? false),
                              title: const Text('Salary Negotiable'),
                              controlAffinity: ListTileControlAffinity.leading,
                              contentPadding: EdgeInsets.zero,
                              activeColor: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.experienceTitle,
                        child: Column(
                          children: [
                            AppDropdownField(
                              label: 'Minimum Experience',
                              hint: 'Select',
                              items: CreateJobData.experienceOptions,
                              value: _minExperience,
                              prefixIcon: Icons.trending_up_outlined,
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
                              prefixIcon: Icons.trending_up_outlined,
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
                              hint: 'Select education',
                              items: CreateJobData.educationOptions,
                              value: _education,
                              prefixIcon: Icons.school_outlined,
                              onChanged: (v) => setState(() => _education = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'education',
                              ),
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.descriptionTitle,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppFormField(
                              label: 'Job Description',
                              controller: _descriptionController,
                              hint: CreateJobData.descriptionHint,
                              prefixIcon: Icons.description_outlined,
                              maxLines: 8,
                              textInputAction: TextInputAction.newline,
                              validator: (v) => CreateJobValidators.description(
                                v,
                                minLength: CreateJobData.descriptionMinLength,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                '$descLen / ${CreateJobData.descriptionMinLength}+ chars',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: descLen <
                                              CreateJobData.descriptionMinLength
                                          ? AppColors.textGrey
                                          : AppColors.success,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.responsibilitiesTitle,
                        child: ResponsibilitiesEditor(
                          controllers: _responsibilityControllers,
                          onAdd: _addResponsibility,
                          onRemove: _removeResponsibility,
                          addLabel: CreateJobData.addResponsibilityLabel,
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.skillsTitle,
                        child: ChipTagEditor(
                          title: 'Skill',
                          selected: _skills,
                          suggestions: CreateJobData.suggestedSkills,
                          onToggle: _toggleSkill,
                          onAddCustom: (s) => _toggleSkill(s),
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.benefitsTitle,
                        child: ChipTagEditor(
                          title: 'Benefit',
                          selected: _benefits,
                          suggestions: CreateJobData.suggestedBenefits,
                          onToggle: _toggleBenefit,
                          onAddCustom: (b) => _toggleBenefit(b),
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.applicationTitle,
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: _pickDeadline,
                              child: AbsorbPointer(
                                child: AppFormField(
                                  label: 'Application Deadline',
                                  controller: _deadlineController,
                                  hint: 'Select deadline',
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
                              prefixIcon: Icons.people_outline_rounded,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              validator: CreateJobValidators.maxApplicants,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Reference Number',
                              controller: _referenceController,
                              hint: 'JOB-REF-001',
                              prefixIcon: Icons.tag_outlined,
                              validator: (v) =>
                                  CreateJobValidators.requiredField(
                                    v,
                                    'reference number',
                                  ),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Job Visibility',
                              hint: 'Select visibility',
                              items: CreateJobData.visibilityOptions,
                              value: _visibility,
                              prefixIcon: Icons.visibility_outlined,
                              onChanged: (v) => setState(() => _visibility = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'visibility',
                              ),
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.hiringTeamTitle,
                        child: Column(
                          children: [
                            AppDropdownField(
                              label: 'Assign Recruiter',
                              hint: 'Select recruiter',
                              items: CreateJobData.recruiters,
                              value: _recruiter,
                              prefixIcon: Icons.person_search_outlined,
                              onChanged: (v) => setState(() => _recruiter = v),
                              validator: (v) => CreateJobValidators.dropdown(
                                v,
                                'recruiter',
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Assign Hiring Manager',
                              hint: 'Select manager',
                              items: CreateJobData.hiringManagers,
                              value: _hiringManager,
                              prefixIcon: Icons.manage_accounts_outlined,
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
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: _interviewPanel.isEmpty
                                            ? AppColors.textGrey
                                            : AppColors.textDark,
                                      ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.attachmentsTitle,
                        child: CreateJobAttachmentsSection(
                          attachments: _attachments,
                          onUpload: _uploadAttachment,
                          onReplace: _uploadAttachment,
                          onDelete: _deleteAttachment,
                        ),
                      ),
                      CreateJobSectionCard(
                        title: CreateJobData.previewTitle,
                        subtitle: 'Live preview of your job posting.',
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
                              label: CreateJobData.publishLabel,
                              isLoading: _isPublishing,
                              onPressed: _isPublishing ? null : _publishJob,
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: OutlinedButton(
                                onPressed:
                                    _isPublishing ? null : _saveDraft,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.textDark,
                                  side: const BorderSide(
                                    color: AppColors.borderLight,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(CreateJobData.saveDraftLabel),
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
