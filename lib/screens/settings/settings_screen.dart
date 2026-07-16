import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../notification_settings/notification_settings_screen.dart';
import '../change_password/change_password_screen.dart';
import '../edit_company_profile/edit_company_profile_screen.dart';
import '../logout_confirmation/logout_confirmation.dart';
import '../logout_confirmation/data/logout_confirmation_models.dart';
import '../login/login_screen.dart';
import 'data/settings_data.dart';
import 'data/settings_models.dart';
import 'widgets/settings_app_bar.dart';
import 'widgets/settings_dialogs.dart';
import 'widgets/settings_profile_header.dart';
import 'widgets/settings_sections.dart';
import 'widgets/settings_shared.dart';

/// Premium settings screen for company administrators.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    this.onBack,
    this.onNavigateToTab,
    this.onEditProfile,
  });

  final VoidCallback? onBack;
  final ValueChanged<int>? onNavigateToTab;
  final VoidCallback? onEditProfile;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  late Map<String, bool> _notificationValues;
  late Map<String, bool> _securityValues;

  AppThemePreference _themeMode = AppThemePreference.system;
  AppLanguage _language = AppLanguage.english;
  String _timeZone = 'Pakistan Standard Time';
  String _dateFormat = 'DD/MM/YYYY';
  String _currency = 'PKR';

  static const int _bottomNavIndex = 4;

  @override
  void initState() {
    super.initState();
    _notificationValues = {
      for (final item in SettingsData.notificationToggles)
        item.id: item.defaultValue,
    };
    _securityValues = {
      for (final item in SettingsData.securityToggles)
        item.id: item.defaultValue,
    };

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
    super.dispose();
  }

  void _openEditProfile() {
    if (widget.onEditProfile != null) {
      widget.onEditProfile!();
      return;
    }
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, animation, __) => const EditCompanyProfileScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
          child: child,
        ),
      ),
    );
  }

  void _openNotificationSettings() {
    Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, animation, __) => NotificationSettingsScreen(
          onBack: () => Navigator.of(context, rootNavigator: true).pop(),
          onNavigateToTab: widget.onNavigateToTab,
        ),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
          child: child,
        ),
      ),
    );
  }

  void _openChangePassword() {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, animation, __) => ChangePasswordScreen(
          onBack: () => Navigator.of(context).pop(),
        ),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
          child: child,
        ),
      ),
    );
  }

  Future<void> _handleAccountTap(SettingsNavItem item) async {
    if (item.title == 'Company Profile') {
      _openEditProfile();
      return;
    }
    if (item.title == 'Change Password') {
      _openChangePassword();
      return;
    }
    await SettingsDialogs.showSaveSuccess(context);
  }

  Future<void> _handleDataTap(SettingsNavItem item) async {
    if (item.title == 'Clear Cache') {
      final confirmed = await SettingsDialogs.showClearCacheConfirm(context);
      if (confirmed == true && mounted) {
        await SettingsDialogs.showSuccessDialog(
          context: context,
          title: 'Cache Cleared',
          message: 'Temporary files have been removed successfully.',
          icon: Icons.cleaning_services_outlined,
        );
      }
      return;
    }
    _showSnackBar('${item.title} — coming soon');
  }

  Future<void> _handleSecurityToggle(String id, bool value) async {
    if (id == 'two_factor' && value) {
      final confirmed = await SettingsDialogs.showTwoFactorConfirm(context);
      if (confirmed != true) return;
      if (!mounted) return;
      await SettingsDialogs.showSuccessDialog(
        context: context,
        title: '2FA Enabled',
        message: 'Two-factor authentication has been enabled for your account.',
        icon: Icons.verified_user_outlined,
        iconColor: AppColors.primary,
      );
    }
    setState(() => _securityValues[id] = value);
  }

  void _handleNotificationToggle(String id, bool value) {
    setState(() => _notificationValues[id] = value);
  }

  Future<void> _savePreferences() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;
    await SettingsDialogs.showSaveSuccess(context);
  }

  Future<void> _handleDangerAction(DangerZoneAction action) async {
    final confirmed = await SettingsDialogs.showConfirmDialog(
      context: context,
      title: action.confirmTitle,
      message: action.confirmMessage,
      confirmLabel: action.confirmLabel,
      isDestructive: true,
      icon: action.icon,
    );
    if (confirmed != true || !mounted) return;

    if (action.id == 'logout_all') {
      await _performLogout();
      return;
    }
    if (action.id == 'delete') {
      await SettingsDialogs.showSuccessDialog(
        context: context,
        title: 'Request Submitted',
        message: 'Your account deletion request has been submitted for review.',
        icon: Icons.delete_forever_outlined,
        iconColor: AppColors.error,
      );
      return;
    }
    await SettingsDialogs.showSuccessDialog(
      context: context,
      title: 'Account Deactivated',
      message: 'Your company account has been temporarily deactivated.',
      icon: Icons.pause_circle_outline_rounded,
      iconColor: AppColors.warning,
    );
  }

  Future<void> _performLogout() async {
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
      ),
      (_) => false,
    );
  }

  Future<void> _handleLogout() async {
    final result = await LogoutConfirmation.show(context);
    if (result == LogoutConfirmationResult.signedOut && mounted) {
      await _performLogout();
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text(message),
      ),
    );
  }

  void _showSearch() {
    _showSnackBar('Search settings — coming soon');
  }

  Future<void> _pickTheme() async {
    final selected = await _showChoiceSheet<AppThemePreference>(
      title: 'Theme Mode',
      options: AppThemePreference.values,
      label: (v) => v.label,
      selected: _themeMode,
    );
    if (selected != null) {
      setState(() => _themeMode = selected);
      _savePreferences();
    }
  }

  Future<void> _pickLanguage() async {
    final selected = await _showChoiceSheet<AppLanguage>(
      title: 'Language',
      options: AppLanguage.values,
      label: (v) => v.label,
      selected: _language,
    );
    if (selected != null) {
      setState(() => _language = selected);
      _savePreferences();
    }
  }

  Future<void> _pickTimeZone() async {
    const options = [
      'Pakistan Standard Time',
      'UTC',
      'Gulf Standard Time',
      'India Standard Time',
    ];
    final selected = await _showChoiceSheet<String>(
      title: 'Time Zone',
      options: options,
      label: (v) => v,
      selected: _timeZone,
    );
    if (selected != null) {
      setState(() => _timeZone = selected);
      _savePreferences();
    }
  }

  Future<void> _pickDateFormat() async {
    const options = ['DD/MM/YYYY', 'MM/DD/YYYY', 'YYYY-MM-DD'];
    final selected = await _showChoiceSheet<String>(
      title: 'Date Format',
      options: options,
      label: (v) => v,
      selected: _dateFormat,
    );
    if (selected != null) {
      setState(() => _dateFormat = selected);
      _savePreferences();
    }
  }

  Future<void> _pickCurrency() async {
    const options = ['PKR', 'USD', 'EUR', 'GBP', 'AED'];
    final selected = await _showChoiceSheet<String>(
      title: 'Currency',
      options: options,
      label: (v) => v,
      selected: _currency,
    );
    if (selected != null) {
      setState(() => _currency = selected);
      _savePreferences();
    }
  }

  Future<T?> _showChoiceSheet<T>({
    required String title,
    required List<T> options,
    required String Function(T) label,
    required T selected,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 12),
                ...options.map((option) {
                  final isSelected = option == selected;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(label(option)),
                    trailing: isSelected
                        ? const Icon(Icons.check_circle_rounded,
                            color: AppColors.primary)
                        : null,
                    onTap: () => Navigator.pop(context, option),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _onBottomNavTap(int index) {
    if (index == _bottomNavIndex) return;
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      Navigator.of(context).maybePop();
      return;
    }
    if (index != 4) {
      _showSnackBar(
        'Navigate to ${SettingsData.bottomNavLabels[index]} from dashboard',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: SettingsAppBar(
                  onBack: widget.onBack,
                  onSearch: _showSearch,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 0,
                  animation: _fadeAnimation,
                  child: SettingsProfileHeader(onEditProfile: _openEditProfile),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 1,
                  animation: _fadeAnimation,
                  child: SettingsNavSection(
                    title: SettingsData.accountTitle,
                    items: SettingsData.accountSettings,
                    onItemTap: _handleAccountTap,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 2,
                  animation: _fadeAnimation,
                  child: SettingsToggleSection(
                    title: SettingsData.notificationsTitle,
                    items: SettingsData.notificationToggles,
                    values: _notificationValues,
                    onChanged: _handleNotificationToggle,
                    actionLabel: 'Manage All',
                    onAction: _openNotificationSettings,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 3,
                  animation: _fadeAnimation,
                  child: Column(
                    children: [
                      SettingsToggleSection(
                        title: SettingsData.securityTitle,
                        items: SettingsData.securityToggles,
                        values: _securityValues,
                        onChanged: _handleSecurityToggle,
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: SettingsCard(
                          child: Column(
                            children: [
                              for (var i = 0;
                                  i < SettingsData.securityNavItems.length;
                                  i++)
                                SettingsNavTile(
                                  title: SettingsData.securityNavItems[i].title,
                                  subtitle:
                                      SettingsData.securityNavItems[i].subtitle,
                                  icon: SettingsData.securityNavItems[i].icon,
                                  iconColor:
                                      SettingsData.securityNavItems[i].color,
                                  showDivider: i <
                                      SettingsData.securityNavItems.length - 1,
                                  onTap: () => _showSnackBar(
                                    '${SettingsData.securityNavItems[i].title} — coming soon',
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
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 4,
                  animation: _fadeAnimation,
                  child: SettingsPreferencesSection(
                    themeMode: _themeMode,
                    language: _language,
                    timeZone: _timeZone,
                    dateFormat: _dateFormat,
                    currency: _currency,
                    onThemeTap: _pickTheme,
                    onLanguageTap: _pickLanguage,
                    onTimeZoneTap: _pickTimeZone,
                    onDateFormatTap: _pickDateFormat,
                    onCurrencyTap: _pickCurrency,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 5,
                  animation: _fadeAnimation,
                  child: SettingsNavSection(
                    title: SettingsData.privacyTitle,
                    items: SettingsData.privacyNavItems,
                    onItemTap: (_) => _showSnackBar('Privacy settings updated'),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 6,
                  animation: _fadeAnimation,
                  child: SettingsNavSection(
                    title: SettingsData.dataTitle,
                    items: SettingsData.dataManagementItems,
                    onItemTap: _handleDataTap,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 7,
                  animation: _fadeAnimation,
                  child: SettingsNavSection(
                    title: SettingsData.supportTitle,
                    items: SettingsData.supportItems,
                    onItemTap: (item) =>
                        _showSnackBar('${item.title} — coming soon'),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 8,
                  animation: _fadeAnimation,
                  child: const SettingsAboutSection(),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 9,
                  animation: _fadeAnimation,
                  child: SettingsDangerZoneSection(
                    onAction: _handleDangerAction,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: SettingsEntrance(
                  index: 10,
                  animation: _fadeAnimation,
                  child: SettingsLogoutButton(
                    onPressed: _handleLogout,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 32)),
            ],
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
