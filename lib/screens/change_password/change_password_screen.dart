import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gradient_button.dart';
import '../login/login_screen.dart';
import '../registration/widgets/app_form_field.dart';
import 'data/change_password_data.dart';
import 'data/change_password_validators.dart';
import 'widgets/change_password_dialogs.dart';
import 'widgets/change_password_header.dart';
import 'widgets/change_password_sections.dart';
import 'widgets/change_password_shared.dart';

/// Premium change password screen for company administrators.
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({
    super.key,
    this.onBack,
    this.onNavigateToTab,
  });

  final VoidCallback? onBack;
  final ValueChanged<int>? onNavigateToTab;

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _logoutOthers = false;
  bool _isLoading = false;

  String _currentValue = '';
  String _newValue = '';

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  static const int _bottomNavIndex = 4;

  bool get _canSubmit =>
      ChangePasswordValidators.allRequirementsMet(
        newPassword: _newValue,
        currentPassword: _currentValue,
      ) &&
      _currentValue.isNotEmpty &&
      _confirmController.text == _newValue;

  @override
  void initState() {
    super.initState();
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
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _updatePassword() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_canSubmit) return;

    if (!ChangePasswordValidators.isCurrentPasswordCorrect(_currentValue)) {
      await ChangePasswordDialogs.showIncorrectPassword(context);
      return;
    }

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    setState(() => _isLoading = false);

    await ChangePasswordDialogs.showSuccess(
      context: context,
      onContinue: () {
        Navigator.of(context).pop();
        Navigator.of(context).maybePop();
      },
      onLoginAgain: _goToLogin,
    );
  }

  void _goToLogin() {
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
      (_) => false,
    );
  }

  void _onBottomNavTap(int index) {
    if (index == _bottomNavIndex) return;
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      Navigator.of(context).maybePop();
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text(
          'Navigate to ${ChangePasswordData.bottomNavLabels[index]} from dashboard',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Form(
            key: _formKey,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: ChangePasswordAppBar(onBack: widget.onBack),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
                SliverToBoxAdapter(
                  child: ChangePasswordEntrance(
                    index: 0,
                    animation: _fadeAnimation,
                    child: const ChangePasswordSecurityHeader(),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
                SliverToBoxAdapter(
                  child: ChangePasswordEntrance(
                    index: 1,
                    animation: _fadeAnimation,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ChangePasswordCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AppFormField(
                              label: ChangePasswordData.currentPasswordLabel,
                              hint: ChangePasswordData.currentPasswordHint,
                              controller: _currentController,
                              prefixIcon: Icons.lock_outline_rounded,
                              obscureText: _obscureCurrent,
                              onToggleObscure: () => setState(
                                () => _obscureCurrent = !_obscureCurrent,
                              ),
                              validator: ChangePasswordValidators.currentPassword,
                              onChanged: (v) =>
                                  setState(() => _currentValue = v),
                            ),
                            const SizedBox(height: 20),
                            AppFormField(
                              label: ChangePasswordData.newPasswordLabel,
                              hint: ChangePasswordData.newPasswordHint,
                              controller: _newController,
                              prefixIcon: Icons.lock_reset_rounded,
                              obscureText: _obscureNew,
                              onToggleObscure: () =>
                                  setState(() => _obscureNew = !_obscureNew),
                              validator: (v) => ChangePasswordValidators.newPassword(
                                v,
                                _currentValue,
                              ),
                              onChanged: (v) => setState(() => _newValue = v),
                            ),
                            ChangePasswordStrengthMeter(password: _newValue),
                            const SizedBox(height: 16),
                            ChangePasswordRequirements(
                              newPassword: _newValue,
                              currentPassword: _currentValue,
                            ),
                            const SizedBox(height: 20),
                            AppFormField(
                              label: ChangePasswordData.confirmPasswordLabel,
                              hint: ChangePasswordData.confirmPasswordHint,
                              controller: _confirmController,
                              prefixIcon: Icons.verified_user_outlined,
                              obscureText: _obscureConfirm,
                              textInputAction: TextInputAction.done,
                              onToggleObscure: () => setState(
                                () => _obscureConfirm = !_obscureConfirm,
                              ),
                              validator: (v) =>
                                  ChangePasswordValidators.confirmPassword(
                                v,
                                _newValue,
                              ),
                              onChanged: (_) => setState(() {}),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                SliverToBoxAdapter(
                  child: ChangePasswordEntrance(
                    index: 2,
                    animation: _fadeAnimation,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ChangePasswordCard(
                        child: const ChangePasswordSecurityTips(),
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                SliverToBoxAdapter(
                  child: ChangePasswordEntrance(
                    index: 3,
                    animation: _fadeAnimation,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ChangePasswordCard(
                        child: ChangePasswordActiveSessions(
                          logoutOthers: _logoutOthers,
                          onLogoutOthersChanged: (v) =>
                              setState(() => _logoutOthers = v),
                        ),
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
                SliverToBoxAdapter(
                  child: ChangePasswordEntrance(
                    index: 4,
                    animation: _fadeAnimation,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: AnimatedOpacity(
                        opacity: _canSubmit || _isLoading ? 1 : 0.55,
                        duration: const Duration(milliseconds: 220),
                        child: GradientButton(
                          label: ChangePasswordData.updateButtonLabel,
                          isLoading: _isLoading,
                          onPressed:
                              _isLoading || !_canSubmit ? null : _updatePassword,
                        ),
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: OutlinedButton(
                      onPressed: _isLoading
                          ? null
                          : () => Navigator.of(context).maybePop(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                      child: Text(
                        ChangePasswordData.cancelButtonLabel,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppColors.textDark,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 32)),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _bottomNavIndex,
        onDestinationSelected: _onBottomNavTap,
        backgroundColor: AppColors.surfaceLight,
        indicatorColor: AppColors.primary.withValues(alpha: 0.14),
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: AppColors.shadow,
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded, color: AppColors.primary),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.work_outline_rounded),
            selectedIcon: Icon(Icons.work_rounded, color: AppColors.primary),
            label: 'Jobs',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            selectedIcon: Icon(Icons.people_rounded, color: AppColors.primary),
            label: 'Applicants',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline_rounded),
            selectedIcon:
                Icon(Icons.chat_bubble_rounded, color: AppColors.primary),
            label: 'Messages',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded, color: AppColors.primary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
