import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/gradient_button.dart';
import 'data/registration_data.dart';
import 'data/registration_validators.dart';
import 'widgets/app_dropdown_field.dart';
import 'widgets/app_form_field.dart';
import 'widgets/password_strength_indicator.dart';

/// Premium company registration form for 5TH Resource Recruit.
class CompanyRegistrationScreen extends StatefulWidget {
  const CompanyRegistrationScreen({super.key});

  @override
  State<CompanyRegistrationScreen> createState() =>
      _CompanyRegistrationScreenState();
}

class _CompanyRegistrationScreenState extends State<CompanyRegistrationScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final _companyNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _websiteController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _industry;
  String? _companySize;
  bool _agreedToTerms = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  bool _showSuccess = false;
  String _passwordValue = '';

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.backgroundLight,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _companyNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _websiteController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool get _canSubmit => _agreedToTerms && !_isLoading;

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid || !_agreedToTerms) return;

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;

    setState(() {
      _isLoading = false;
      _showSuccess = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  void _goToLogin() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.sizeOf(context);
    final horizontalPad = (size.width * 0.06).clamp(20.0, 32.0);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Stack(
            children: [
              Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: _goToLogin,
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: AppColors.textDark,
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPad,
                        0,
                        horizontalPad,
                        32,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Center(child: BrandLogo(size: 88)),
                            const SizedBox(height: 24),
                            Text(
                              RegistrationData.title,
                              textAlign: TextAlign.center,
                              style: textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              RegistrationData.subtitle,
                              textAlign: TextAlign.center,
                              style: textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 28),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: AppColors.surfaceLight,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: const [
                                  BoxShadow(
                                    color: AppColors.shadow,
                                    blurRadius: 24,
                                    offset: Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  18,
                                  22,
                                  18,
                                  22,
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    AppFormField(
                                      label: RegistrationData.companyNameLabel,
                                      hint: RegistrationData.companyNameHint,
                                      controller: _companyNameController,
                                      prefixIcon: Icons.business_rounded,
                                      validator:
                                          RegistrationValidators.companyName,
                                    ),
                                    const SizedBox(height: 18),
                                    AppFormField(
                                      label: RegistrationData.emailLabel,
                                      hint: RegistrationData.emailHint,
                                      controller: _emailController,
                                      prefixIcon: Icons.mail_outline_rounded,
                                      keyboardType: TextInputType.emailAddress,
                                      validator: RegistrationValidators.email,
                                    ),
                                    const SizedBox(height: 18),
                                    AppFormField(
                                      label: RegistrationData.phoneLabel,
                                      hint: RegistrationData.phoneHint,
                                      controller: _phoneController,
                                      prefixIcon: Icons.phone_outlined,
                                      keyboardType: TextInputType.phone,
                                      validator: RegistrationValidators.phone,
                                    ),
                                    const SizedBox(height: 18),
                                    AppFormField(
                                      label: RegistrationData.websiteLabel,
                                      hint: RegistrationData.websiteHint,
                                      controller: _websiteController,
                                      prefixIcon: Icons.language_rounded,
                                      keyboardType: TextInputType.url,
                                      validator: RegistrationValidators.website,
                                    ),
                                    const SizedBox(height: 18),
                                    AppDropdownField(
                                      label: RegistrationData.industryLabel,
                                      hint: RegistrationData.industryHint,
                                      items: RegistrationData.industries,
                                      value: _industry,
                                      prefixIcon: Icons.category_outlined,
                                      onChanged: (value) =>
                                          setState(() => _industry = value),
                                      validator: (value) =>
                                          RegistrationValidators.dropdown(
                                        value,
                                        'industry',
                                      ),
                                    ),
                                    const SizedBox(height: 18),
                                    AppDropdownField(
                                      label: RegistrationData.companySizeLabel,
                                      hint: RegistrationData.companySizeHint,
                                      items: RegistrationData.companySizes,
                                      value: _companySize,
                                      prefixIcon: Icons.groups_outlined,
                                      onChanged: (value) =>
                                          setState(() => _companySize = value),
                                      validator: (value) =>
                                          RegistrationValidators.dropdown(
                                        value,
                                        'company size',
                                      ),
                                    ),
                                    const SizedBox(height: 18),
                                    AppFormField(
                                      label: RegistrationData.addressLabel,
                                      hint: RegistrationData.addressHint,
                                      controller: _addressController,
                                      prefixIcon: Icons.location_on_outlined,
                                      maxLines: 2,
                                      textInputAction: TextInputAction.next,
                                      validator: RegistrationValidators.address,
                                    ),
                                    const SizedBox(height: 18),
                                    AppFormField(
                                      label: RegistrationData.passwordLabel,
                                      hint: RegistrationData.passwordHint,
                                      controller: _passwordController,
                                      prefixIcon: Icons.lock_outline_rounded,
                                      obscureText: _obscurePassword,
                                      onToggleObscure: () {
                                        setState(
                                          () => _obscurePassword =
                                              !_obscurePassword,
                                        );
                                      },
                                      validator:
                                          RegistrationValidators.password,
                                      onChanged: (value) {
                                        setState(() => _passwordValue = value);
                                      },
                                    ),
                                    PasswordStrengthIndicator(
                                      password: _passwordValue,
                                    ),
                                    const SizedBox(height: 18),
                                    AppFormField(
                                      label:
                                          RegistrationData.confirmPasswordLabel,
                                      hint:
                                          RegistrationData.confirmPasswordHint,
                                      controller: _confirmPasswordController,
                                      prefixIcon: Icons.lock_outline_rounded,
                                      obscureText: _obscureConfirm,
                                      textInputAction: TextInputAction.done,
                                      onToggleObscure: () {
                                        setState(
                                          () =>
                                              _obscureConfirm = !_obscureConfirm,
                                        );
                                      },
                                      validator: (value) =>
                                          RegistrationValidators
                                              .confirmPassword(
                                        value,
                                        _passwordController.text,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            _TermsCheckbox(
                              value: _agreedToTerms,
                              onChanged: (value) {
                                setState(() => _agreedToTerms = value ?? false);
                              },
                            ),
                            const SizedBox(height: 22),
                            GradientButton(
                              label: RegistrationData.createAccountLabel,
                              isLoading: _isLoading,
                              onPressed: _canSubmit ? _submit : null,
                            ),
                            const SizedBox(height: 24),
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  RegistrationData.haveAccountPrompt,
                                  style: textTheme.bodyMedium,
                                ),
                                TextButton(
                                  onPressed: _goToLogin,
                                  child: Text(
                                    RegistrationData.signInLabel,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (_showSuccess) const _SuccessOverlay(),
            ],
          ),
        ),
      ),
    );
  }
}

class _TermsCheckbox extends StatelessWidget {
  const _TermsCheckbox({
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            side: const BorderSide(color: AppColors.borderLight, width: 1.5),
            fillColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.primary;
              }
              return AppColors.surfaceLight;
            }),
            checkColor: AppColors.onPrimary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: RichText(
              text: TextSpan(
                style: textTheme.bodyMedium?.copyWith(height: 1.45),
                children: const [
                  TextSpan(text: RegistrationData.termsPrefix),
                  TextSpan(
                    text: RegistrationData.termsLink,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(text: RegistrationData.termsMiddle),
                  TextSpan(
                    text: RegistrationData.privacyLink,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(text: RegistrationData.termsSuffix),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SuccessOverlay extends StatelessWidget {
  const _SuccessOverlay();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ColoredBox(
        color: AppColors.backgroundLight.withValues(alpha: 0.92),
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.85, end: 1.0),
            duration: const Duration(milliseconds: 420),
            curve: Curves.easeOutBack,
            builder: (context, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 36),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 28,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: AppColors.success,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    RegistrationData.successTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    RegistrationData.successMessage,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
