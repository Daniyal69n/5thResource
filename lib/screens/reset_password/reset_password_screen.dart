import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../widgets/auth_scaffold.dart';
import '../../widgets/gradient_button.dart';
import '../registration/data/registration_validators.dart';
import '../registration/widgets/app_form_field.dart';
import 'data/reset_password_data.dart';
import 'widgets/password_requirements_checklist.dart';
import 'widgets/password_strength_meter.dart';
import 'widgets/reset_password_success_dialog.dart';

/// Premium create new password screen after OTP verification.
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  String _passwordValue = '';

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  bool get _allRequirementsMet =>
      RegistrationValidators.password(_passwordValue) == null;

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
      duration: const Duration(milliseconds: 700),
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
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_allRequirementsMet) return;

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;

    setState(() => _isLoading = false);
    await _showSuccessDialog();
  }

  Future<void> _showSuccessDialog() {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: AppColors.textDark.withValues(alpha: 0.45),
      builder: (context) {
        return ResetPasswordSuccessDialog(
          onContinue: () {
            Navigator.of(context).pop();
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: AuthScaffold(
        onBack: () => Navigator.of(context).pop(),
        title: ResetPasswordData.title,
        subtitle: ResetPasswordData.subtitle,
        logoSize: 72,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.15),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: 20,
                      color: AppColors.primary.withValues(alpha: 0.85),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        ResetPasswordData.securityTip,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.primaryDark,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              DecoratedBox(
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
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppFormField(
                        label: ResetPasswordData.newPasswordLabel,
                        hint: ResetPasswordData.newPasswordHint,
                        controller: _passwordController,
                        prefixIcon: Icons.lock_outline_rounded,
                        obscureText: _obscurePassword,
                        onToggleObscure: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                        validator: RegistrationValidators.password,
                        onChanged: (value) {
                          setState(() => _passwordValue = value);
                        },
                      ),
                      PasswordStrengthMeter(password: _passwordValue),
                      PasswordRequirementsChecklist(password: _passwordValue),
                      const SizedBox(height: 20),
                      AppFormField(
                        label: ResetPasswordData.confirmPasswordLabel,
                        hint: ResetPasswordData.confirmPasswordHint,
                        controller: _confirmController,
                        prefixIcon: Icons.lock_reset_rounded,
                        obscureText: _obscureConfirm,
                        textInputAction: TextInputAction.done,
                        onToggleObscure: () {
                          setState(() => _obscureConfirm = !_obscureConfirm);
                        },
                        validator: (value) =>
                            RegistrationValidators.confirmPassword(
                          value,
                          _passwordController.text,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              AnimatedOpacity(
                opacity: _allRequirementsMet || _isLoading ? 1.0 : 0.55,
                duration: const Duration(milliseconds: 220),
                child: GradientButton(
                  label: ResetPasswordData.resetLabel,
                  isLoading: _isLoading,
                  onPressed: _isLoading || !_allRequirementsMet
                      ? null
                      : _resetPassword,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
