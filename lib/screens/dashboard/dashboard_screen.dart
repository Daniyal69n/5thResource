import 'package:flutter/material.dart';

import '../hiring_analytics/hiring_analytics_screen.dart';
import 'widgets/active_jobs_section.dart';
import 'widgets/ai_insights_card.dart';
import 'widgets/dashboard_app_bar.dart';
import 'widgets/hiring_analytics_section.dart';
import 'widgets/hiring_pipeline_section.dart';
import 'widgets/latest_applicants_section.dart';
import 'widgets/quick_actions_section.dart';
import 'widgets/quick_stats_section.dart';
import 'widgets/recent_activity_section.dart';
import 'widgets/welcome_card.dart';

/// Main dashboard home tab for company users.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  void _openHiringAnalytics() {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HiringAnalyticsScreen(),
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

  void _onQuickAction(String title) {
    if (title == 'Analytics') {
      _openHiringAnalytics();
    }
  }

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
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: DashboardAppBar()),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),
          const SliverToBoxAdapter(child: WelcomeCard()),
          const SliverToBoxAdapter(child: QuickStatsSection()),
          SliverToBoxAdapter(
            child: QuickActionsSection(onActionTap: _onQuickAction),
          ),
          const SliverToBoxAdapter(child: ActiveJobsSection()),
          const SliverToBoxAdapter(child: LatestApplicantsSection()),
          const SliverToBoxAdapter(child: HiringPipelineSection()),
          const SliverToBoxAdapter(child: HiringAnalyticsSection()),
          const SliverToBoxAdapter(child: AiInsightsCard()),
          const SliverToBoxAdapter(child: RecentActivitySection()),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}
