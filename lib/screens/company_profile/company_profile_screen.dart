import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gradient_button.dart';
import '../hiring_analytics/hiring_analytics_screen.dart';
import '../notifications/notifications_screen.dart';
import '../settings/settings_screen.dart';
import 'data/company_profile_data.dart';
import 'widgets/about_company_section.dart';
import 'widgets/expertise_chips_section.dart';
import 'widgets/profile_app_bar.dart';
import 'widgets/profile_header_banner.dart';
import 'widgets/profile_info_section.dart';
import 'widgets/profile_quick_actions_section.dart';
import 'widgets/profile_stats_section.dart';
import 'widgets/recruitment_performance_section.dart';
import 'widgets/social_links_section.dart';

/// Premium company profile screen for company users.
class CompanyProfileScreen extends StatefulWidget {
  const CompanyProfileScreen({
    super.key,
    this.onBack,
    this.onEdit,
    this.onNavigateToTab,
  });

  final VoidCallback? onBack;
  final VoidCallback? onEdit;
  final ValueChanged<int>? onNavigateToTab;

  @override
  State<CompanyProfileScreen> createState() => _CompanyProfileScreenState();
}

class _CompanyProfileScreenState extends State<CompanyProfileScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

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

  void _handleQuickAction(String title) {
    switch (title) {
      case 'Edit Profile':
        widget.onEdit?.call();
        return;
      case 'Manage Jobs':
        widget.onNavigateToTab?.call(1);
        return;
      case 'Applicants':
        widget.onNavigateToTab?.call(2);
        return;
      case 'Messages':
        widget.onNavigateToTab?.call(3);
        return;
      case 'Analytics':
        _openHiringAnalytics();
        return;
      case 'Settings':
        _openSettings();
        return;
    }
  }

  void _pushScreen(Widget screen) {
    Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, animation, __) => screen,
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

  void _openSettings() {
    _pushScreen(
      SettingsScreen(
        onBack: () => Navigator.of(context, rootNavigator: true).pop(),
        onEditProfile: widget.onEdit,
        onNavigateToTab: widget.onNavigateToTab,
      ),
    );
  }

  void _openHiringAnalytics() {
    _pushScreen(
      HiringAnalyticsScreen(
        onNavigateToTab: widget.onNavigateToTab,
      ),
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ColoredBox(
        color: AppColors.backgroundLight,
        child: SafeArea(
          child: Column(
            children: [
              ProfileAppBar(
                onBack: widget.onBack,
                onEdit: widget.onEdit,
                onNotifications: () => openNotificationsScreen(context),
              ),
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    const SliverToBoxAdapter(child: ProfileHeaderBanner()),
                    const SliverToBoxAdapter(child: ProfileInfoSection()),
                    const SliverToBoxAdapter(child: AboutCompanySection()),
                    const SliverToBoxAdapter(child: ExpertiseChipsSection()),
                    const SliverToBoxAdapter(child: ProfileStatsSection()),
                    const SliverToBoxAdapter(
                      child: RecruitmentPerformanceSection(),
                    ),
                    const SliverToBoxAdapter(child: SocialLinksSection()),
                    SliverToBoxAdapter(
                      child: ProfileQuickActionsSection(
                        onQuickAction: _handleQuickAction,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
                        child: GradientButton(
                          label: CompanyProfileData.editButtonLabel,
                          onPressed: widget.onEdit,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
