import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../applicants/applicants_screen.dart';
import '../company_profile/company_profile_screen.dart';
import '../edit_company_profile/edit_company_profile_screen.dart';
import 'dashboard_screen.dart';
import '../job_listings/job_listings_screen.dart';
import '../messages/messages_screen.dart';

/// Shell with bottom navigation for the company dashboard.
class DashboardShell extends StatefulWidget {
  const DashboardShell({super.key});

  @override
  State<DashboardShell> createState() => _DashboardShellState();
}

class _DashboardShellState extends State<DashboardShell> {
  int _currentIndex = 0;

  static const _icons = [
    Icons.dashboard_outlined,
    Icons.work_outline_rounded,
    Icons.people_outline_rounded,
    Icons.chat_bubble_outline_rounded,
    Icons.person_outline_rounded,
  ];

  static const _selectedIcons = [
    Icons.dashboard_rounded,
    Icons.work_rounded,
    Icons.people_rounded,
    Icons.chat_bubble_rounded,
    Icons.person_rounded,
  ];

  static const _labels = [
    'Dashboard',
    'Jobs',
    'Applicants',
    'Messages',
    'Profile',
  ];

  void _goToTab(int index) => setState(() => _currentIndex = index);

  void _openEditProfile() {
    Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const EditCompanyProfileScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  List<Widget> _buildTabs() {
    return [
      const DashboardScreen(key: ValueKey('dashboard-tab')),
      JobListingsScreen(
        key: const ValueKey('job-listings-tab'),
        onBack: () => _goToTab(0),
        onProfile: () => _goToTab(4),
      ),
      ApplicantsScreen(
        key: const ValueKey('applicants-tab'),
        onBack: () => _goToTab(0),
        onProfile: () => _goToTab(4),
      ),
      MessagesScreen(
        key: const ValueKey('messages-tab'),
        onBack: () => _goToTab(0),
        onProfile: () => _goToTab(4),
      ),
      CompanyProfileScreen(
        key: const ValueKey('company-profile-tab'),
        onBack: () => _goToTab(0),
        onEdit: _openEditProfile,
        onNavigateToTab: _goToTab,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: IndexedStack(
        index: _currentIndex,
        children: _buildTabs(),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _goToTab,
        backgroundColor: AppColors.surfaceLight,
        indicatorColor: AppColors.primary.withValues(alpha: 0.14),
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: AppColors.shadow,
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: List.generate(5, (index) {
          return NavigationDestination(
            icon: Icon(_icons[index]),
            selectedIcon: Icon(
              _selectedIcons[index],
              color: AppColors.primary,
            ),
            label: _labels[index],
          );
        }),
      ),
    );
  }
}
