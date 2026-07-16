import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gradient_button.dart';
import '../registration/widgets/app_dropdown_field.dart';
import '../registration/widgets/app_form_field.dart';
import 'data/edit_profile_data.dart';
import 'data/edit_profile_models.dart';
import 'data/edit_profile_validators.dart';
import 'widgets/edit_documents_section.dart';
import 'widgets/edit_expertise_section.dart';
import 'widgets/edit_form_section_card.dart';
import 'widgets/edit_profile_app_bar.dart';
import 'widgets/edit_profile_header.dart';
import 'widgets/edit_social_links_section.dart';
import 'widgets/profile_update_success_dialog.dart';

/// Premium edit company profile screen for company administrators.
class EditCompanyProfileScreen extends StatefulWidget {
  const EditCompanyProfileScreen({super.key});

  @override
  State<EditCompanyProfileScreen> createState() =>
      _EditCompanyProfileScreenState();
}

class _EditCompanyProfileScreenState extends State<EditCompanyProfileScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  late final TextEditingController _companyNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _websiteController;
  late final TextEditingController _addressController;
  late final TextEditingController _cityController;
  late final TextEditingController _countryController;
  late final TextEditingController _postalCodeController;
  late final TextEditingController _registrationController;
  late final TextEditingController _taxIdController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _contactNameController;
  late final TextEditingController _designationController;
  late final TextEditingController _contactEmailController;
  late final TextEditingController _contactPhoneController;
  late final TextEditingController _foundedYearController;
  late final Map<String, TextEditingController> _socialControllers;

  String? _industry;
  String? _companySize;
  String? _businessType;
  DateTime? _foundedDate;
  Set<String> _selectedExpertise = {};
  List<DocumentUploadState> _documents = [];
  String? _coverFileName;
  String? _logoFileName;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _fadeController.forward();

    _companyNameController =
        TextEditingController(text: EditProfileData.defaultCompanyName);
    _emailController =
        TextEditingController(text: EditProfileData.defaultEmail);
    _phoneController =
        TextEditingController(text: EditProfileData.defaultPhone);
    _websiteController =
        TextEditingController(text: EditProfileData.defaultWebsite);
    _addressController =
        TextEditingController(text: EditProfileData.defaultAddress);
    _cityController = TextEditingController(text: EditProfileData.defaultCity);
    _countryController =
        TextEditingController(text: EditProfileData.defaultCountry);
    _postalCodeController =
        TextEditingController(text: EditProfileData.defaultPostalCode);
    _registrationController =
        TextEditingController(text: EditProfileData.defaultRegistrationNumber);
    _taxIdController =
        TextEditingController(text: EditProfileData.defaultTaxId);
    _descriptionController =
        TextEditingController(text: EditProfileData.defaultDescription);
    _contactNameController =
        TextEditingController(text: EditProfileData.defaultContactName);
    _designationController =
        TextEditingController(text: EditProfileData.defaultDesignation);
    _contactEmailController =
        TextEditingController(text: EditProfileData.defaultContactEmail);
    _contactPhoneController =
        TextEditingController(text: EditProfileData.defaultContactPhone);

    _foundedDate = DateTime(2017, 1, 1);
    _foundedYearController = TextEditingController(text: '2017');

    _industry = EditProfileData.defaultIndustry;
    _companySize = EditProfileData.defaultCompanySize;
    _businessType = EditProfileData.defaultBusinessType;
    _selectedExpertise = EditProfileData.defaultExpertise();
    _documents = EditProfileData.defaultDocuments();
    _coverFileName = 'cover_banner.png';
    _logoFileName = 'logo.png';

    _socialControllers = {
      for (final field in EditProfileData.socialFields)
        field.label: TextEditingController(
          text: EditProfileData.defaultSocialValues[field.label] ?? '',
        ),
    };

    _descriptionController.addListener(() => setState(() {}));
    _companyNameController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scrollController.dispose();
    _companyNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _websiteController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _countryController.dispose();
    _postalCodeController.dispose();
    _registrationController.dispose();
    _taxIdController.dispose();
    _descriptionController.dispose();
    _contactNameController.dispose();
    _designationController.dispose();
    _contactEmailController.dispose();
    _contactPhoneController.dispose();
    _foundedYearController.dispose();
    for (final controller in _socialControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _toggleExpertise(String area) {
    setState(() {
      if (_selectedExpertise.contains(area)) {
        _selectedExpertise.remove(area);
      } else {
        _selectedExpertise.add(area);
      }
    });
  }

  Future<void> _pickFoundedYear() async {
    FocusScope.of(context).unfocus();
    final picked = await showDatePicker(
      context: context,
      initialDate: _foundedDate ?? DateTime(2017),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: 'Select Founded Year',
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
    if (picked != null) {
      setState(() {
        _foundedDate = picked;
        _foundedYearController.text = '${picked.year}';
      });
    }
  }

  void _uploadDocument(int index) {
    setState(() {
      final doc = _documents[index];
      final ext = doc.label.contains('PDF') ? 'pdf' : 'png';
      _documents[index] = doc.copyWith(
        fileName: '${doc.label.split(' ').first.toLowerCase()}.$ext',
      );
    });
    _showSnackBar('${_documents[index].label} uploaded successfully.');
  }

  void _replaceDocument(int index) => _uploadDocument(index);

  void _deleteDocument(int index) {
    setState(() {
      _documents[index] = _documents[index].copyWith(clearFile: true);
    });
    _showSnackBar('${_documents[index].label} removed.');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _handleCancel() async {
    final shouldLeave = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Discard changes?'),
            content: const Text(
              'Your unsaved changes will be lost if you leave this screen.',
            ),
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

    if (shouldLeave && mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _handleSave() async {
    FocusScope.of(context).unfocus();

    if (_selectedExpertise.isEmpty) {
      _showSnackBar('Please select at least one area of expertise.');
      return;
    }

    if (!(_formKey.currentState?.validate() ?? false)) {
      _showSnackBar('Please fix the highlighted fields.');
      return;
    }

    setState(() => _isSaving = true);

    await Future<void>.delayed(const Duration(milliseconds: 1200));

    if (!mounted) return;
    setState(() => _isSaving = false);

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => ProfileUpdateSuccessDialog(
        onBackToProfile: () {
          Navigator.of(context).pop();
          Navigator.of(context).pop(true);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final descriptionLength = _descriptionController.text.length;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            children: [
              EditProfileAppBar(
                onBack: _handleCancel,
                onPreview: () => Navigator.of(context).pop(),
                onSave: _handleSave,
                isSaving: _isSaving,
              ),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 32),
                    children: [
                      EditProfileHeader(
                        companyName: _companyNameController.text,
                        coverFileName: _coverFileName,
                        logoFileName: _logoFileName,
                        onCoverChanged: (name) =>
                            setState(() => _coverFileName = name),
                        onLogoChanged: (name) =>
                            setState(() => _logoFileName = name),
                      ),
                      EditFormSectionCard(
                        title: EditProfileData.companyInfoTitle,
                        child: Column(
                          children: [
                            AppFormField(
                              label: 'Company Name',
                              controller: _companyNameController,
                              hint: 'Enter company name',
                              prefixIcon: Icons.business_outlined,
                              validator: EditProfileValidators.companyName,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Business Email',
                              controller: _emailController,
                              hint: 'hello@company.com',
                              prefixIcon: Icons.mail_outline_rounded,
                              keyboardType: TextInputType.emailAddress,
                              validator: EditProfileValidators.email,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Phone Number',
                              controller: _phoneController,
                              hint: '+92 300 1234567',
                              prefixIcon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                              validator: EditProfileValidators.phone,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Website',
                              controller: _websiteController,
                              hint: 'https://www.company.com',
                              prefixIcon: Icons.language_outlined,
                              keyboardType: TextInputType.url,
                              validator: EditProfileValidators.requiredWebsite,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Company Address',
                              controller: _addressController,
                              hint: 'Street address',
                              prefixIcon: Icons.location_on_outlined,
                              validator: EditProfileValidators.address,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'City',
                              controller: _cityController,
                              hint: 'City',
                              prefixIcon: Icons.location_city_outlined,
                              validator: EditProfileValidators.city,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Country',
                              controller: _countryController,
                              hint: 'Country',
                              prefixIcon: Icons.public_outlined,
                              validator: EditProfileValidators.country,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Postal Code',
                              controller: _postalCodeController,
                              hint: 'Postal / ZIP code',
                              prefixIcon: Icons.markunread_mailbox_outlined,
                              validator: EditProfileValidators.postalCode,
                            ),
                          ],
                        ),
                      ),
                      EditFormSectionCard(
                        title: EditProfileData.companyDetailsTitle,
                        child: Column(
                          children: [
                            AppDropdownField(
                              label: 'Industry',
                              hint: 'Select industry',
                              items: EditProfileData.industries,
                              value: _industry,
                              prefixIcon: Icons.apartment_outlined,
                              onChanged: (value) =>
                                  setState(() => _industry = value),
                              validator: (v) =>
                                  EditProfileValidators.dropdown(v, 'industry'),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Company Size',
                              hint: 'Select company size',
                              items: EditProfileData.companySizes,
                              value: _companySize,
                              prefixIcon: Icons.groups_outlined,
                              onChanged: (value) =>
                                  setState(() => _companySize = value),
                              validator: (v) => EditProfileValidators.dropdown(
                                v,
                                'company size',
                              ),
                            ),
                            const SizedBox(height: 16),
                            GestureDetector(
                              onTap: _pickFoundedYear,
                              child: AbsorbPointer(
                                child: AppFormField(
                                  label: 'Founded Year',
                                  controller: _foundedYearController,
                                  hint: 'Select year',
                                  prefixIcon: Icons.calendar_today_outlined,
                                  validator: (v) => EditProfileValidators.requiredField(
                                    v,
                                    'Founded year',
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppDropdownField(
                              label: 'Business Type',
                              hint: 'Select business type',
                              items: EditProfileData.businessTypes,
                              value: _businessType,
                              prefixIcon: Icons.account_balance_outlined,
                              onChanged: (value) =>
                                  setState(() => _businessType = value),
                              validator: (v) => EditProfileValidators.dropdown(
                                v,
                                'business type',
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Company Registration Number',
                              controller: _registrationController,
                              hint: 'REG-XXXX-YYYY',
                              prefixIcon: Icons.badge_outlined,
                              validator:
                                  EditProfileValidators.registrationNumber,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Tax ID (Optional)',
                              controller: _taxIdController,
                              hint: 'Tax identification number',
                              prefixIcon: Icons.receipt_long_outlined,
                            ),
                          ],
                        ),
                      ),
                      EditFormSectionCard(
                        title: EditProfileData.aboutTitle,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppFormField(
                              label: 'Company Description',
                              controller: _descriptionController,
                              hint: EditProfileData.aboutHint,
                              prefixIcon: Icons.description_outlined,
                              maxLines: 6,
                              textInputAction: TextInputAction.newline,
                              validator: (v) => EditProfileValidators.description(
                                v,
                                maxLength: EditProfileData.descriptionMaxLength,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                '$descriptionLength / ${EditProfileData.descriptionMaxLength}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: descriptionLength >
                                              EditProfileData
                                                  .descriptionMaxLength
                                          ? AppColors.error
                                          : AppColors.textGrey,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      EditFormSectionCard(
                        title: EditProfileData.expertiseTitle,
                        subtitle: 'Select all areas that apply to your company.',
                        child: EditExpertiseSection(
                          selected: _selectedExpertise,
                          onToggle: _toggleExpertise,
                        ),
                      ),
                      EditFormSectionCard(
                        title: EditProfileData.socialTitle,
                        child: EditSocialLinksSection(
                          controllers: _socialControllers,
                        ),
                      ),
                      EditFormSectionCard(
                        title: EditProfileData.documentsTitle,
                        child: EditDocumentsSection(
                          documents: _documents,
                          onUpload: _uploadDocument,
                          onReplace: _replaceDocument,
                          onDelete: _deleteDocument,
                        ),
                      ),
                      EditFormSectionCard(
                        title: EditProfileData.contactTitle,
                        child: Column(
                          children: [
                            AppFormField(
                              label: 'Contact Name',
                              controller: _contactNameController,
                              hint: 'Full name',
                              prefixIcon: Icons.person_outline_rounded,
                              validator: EditProfileValidators.contactName,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Designation',
                              controller: _designationController,
                              hint: 'Job title',
                              prefixIcon: Icons.work_outline_rounded,
                              validator: EditProfileValidators.designation,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Business Email',
                              controller: _contactEmailController,
                              hint: 'contact@company.com',
                              prefixIcon: Icons.alternate_email_rounded,
                              keyboardType: TextInputType.emailAddress,
                              validator: EditProfileValidators.email,
                            ),
                            const SizedBox(height: 16),
                            AppFormField(
                              label: 'Phone Number',
                              controller: _contactPhoneController,
                              hint: '+92 300 1234567',
                              prefixIcon: Icons.phone_in_talk_outlined,
                              keyboardType: TextInputType.phone,
                              validator: EditProfileValidators.phone,
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                        child: Column(
                          children: [
                            GradientButton(
                              label: EditProfileData.saveButtonLabel,
                              isLoading: _isSaving,
                              onPressed: _isSaving ? null : _handleSave,
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: OutlinedButton(
                                onPressed: _isSaving ? null : _handleCancel,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.textDark,
                                  side: const BorderSide(
                                    color: AppColors.borderLight,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(EditProfileData.cancelButtonLabel),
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
