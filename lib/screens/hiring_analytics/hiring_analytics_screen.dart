import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'data/hiring_analytics_data.dart';
import 'data/hiring_analytics_models.dart';
import 'widgets/analytics_app_bar.dart';
import 'widgets/analytics_charts.dart';
import 'widgets/analytics_date_filter.dart';
import 'widgets/analytics_detail_sections.dart';
import 'widgets/analytics_header_card.dart';
import 'widgets/analytics_kpi_grid.dart';
import 'widgets/analytics_pipeline_section.dart';
import 'widgets/analytics_support_sections.dart';

/// Premium executive hiring analytics dashboard for recruiters and HR managers.
class HiringAnalyticsScreen extends StatefulWidget {
  const HiringAnalyticsScreen({
    super.key,
    this.onBack,
    this.onNavigateToTab,
    this.showEmptyState = false,
  });

  final VoidCallback? onBack;
  final ValueChanged<int>? onNavigateToTab;
  final bool showEmptyState;

  @override
  State<HiringAnalyticsScreen> createState() => _HiringAnalyticsScreenState();
}

class _HiringAnalyticsScreenState extends State<HiringAnalyticsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  AnalyticsDateRange _selectedRange = AnalyticsDateRange.last30Days;
  bool _isLoading = true;
  int _bottomNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _loadAnalytics();
  }

  Future<void> _loadAnalytics() async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _isLoading = false);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _onBottomNavTap(int index) {
    if (index == _bottomNavIndex) return;

    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      Navigator.of(context).maybePop();
      return;
    }

    setState(() => _bottomNavIndex = index);
    if (index != 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          content: Text(
            'Navigate to ${HiringAnalyticsData.bottomNavLabels[index]} from dashboard',
          ),
        ),
      );
    }
  }

  void _showDownloadSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: const Text('Preparing analytics report download…'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: _isLoading
            ? Column(
                children: [
                  AnalyticsAppBar(onBack: widget.onBack),
                  const Expanded(
                    child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      child: AnalyticsSkeleton(),
                    ),
                  ),
                ],
              )
            : widget.showEmptyState
                ? Column(
                    children: [
                      AnalyticsAppBar(onBack: widget.onBack),
                      const Expanded(child: AnalyticsEmptyState()),
                    ],
                  )
                : FadeTransition(
                    opacity: _fadeAnimation,
                    child: CustomScrollView(
                      physics: const BouncingScrollPhysics(),
                      slivers: [
                        SliverToBoxAdapter(
                          child: AnalyticsAppBar(
                            onBack: widget.onBack,
                            onDownload: _showDownloadSnackBar,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 12)),
                        const SliverToBoxAdapter(child: AnalyticsHeaderCard()),
                        const SliverToBoxAdapter(child: SizedBox(height: 16)),
                        SliverToBoxAdapter(
                          child: AnalyticsDateFilter(
                            selected: _selectedRange,
                            onChanged: (range) =>
                                setState(() => _selectedRange = range),
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 20)),
                        SliverToBoxAdapter(
                          child: AnalyticsKpiGrid(
                            kpis: HiringAnalyticsData.kpis,
                            animation: _fadeAnimation,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: ApplicationsLineChart(
                              data: HiringAnalyticsData.monthlyApplications,
                            ),
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 16)),
                        SliverToBoxAdapter(
                          child: _ChartRow(
                            isWide: isWide,
                            left: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: CandidateSourcesChart(
                                sources: HiringAnalyticsData.candidateSources,
                              ),
                            ),
                            right: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: ApplicationStatusChart(
                                segments: HiringAnalyticsData.applicationStatus,
                              ),
                            ),
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 8)),
                        const SliverToBoxAdapter(
                          child: AnalyticsPipelineSection(
                            stages: HiringAnalyticsData.hiringFunnel,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                        const SliverToBoxAdapter(
                          child: AnalyticsTopJobsSection(
                            jobs: HiringAnalyticsData.topJobs,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 8)),
                        SliverToBoxAdapter(
                          child: _ChartRow(
                            isWide: isWide,
                            left: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: DepartmentPerformanceChart(
                                departments:
                                    HiringAnalyticsData.departmentPerformance,
                              ),
                            ),
                            right: const AnalyticsTimeToHireCard(
                              summary: HiringAnalyticsData.timeToHire,
                            ),
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 8)),
                        const SliverToBoxAdapter(
                          child: AnalyticsRecruiterSection(
                            recruiters: HiringAnalyticsData.recruiters,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 8)),
                        const SliverToBoxAdapter(
                          child: AnalyticsMatchSection(
                            metrics: HiringAnalyticsData.matchMetrics,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 8)),
                        const SliverToBoxAdapter(
                          child: AnalyticsInterviewSection(
                            analytics: HiringAnalyticsData.interviewAnalytics,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 16)),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: HiringSuccessChart(
                              outcomes: HiringAnalyticsData.hiringOutcomes,
                            ),
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                        const SliverToBoxAdapter(
                          child: AnalyticsJobTable(
                            rows: HiringAnalyticsData.jobPerformanceTable,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                        const SliverToBoxAdapter(
                          child: AnalyticsActivityTimeline(
                            activities: HiringAnalyticsData.recentActivity,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                        const SliverToBoxAdapter(
                          child: AnalyticsAiInsightsCard(
                            insights: HiringAnalyticsData.aiInsights,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                        const SliverToBoxAdapter(
                          child: AnalyticsExportSection(
                            actions: HiringAnalyticsData.exportActions,
                          ),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 32)),
                      ],
                    ),
                  ),
      ),
      bottomNavigationBar: _isLoading
          ? null
          : NavigationBar(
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
                  selectedIcon: Icon(
                    Icons.dashboard_rounded,
                    color: AppColors.primary,
                  ),
                  label: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Icon(Icons.work_outline_rounded),
                  selectedIcon: Icon(
                    Icons.work_rounded,
                    color: AppColors.primary,
                  ),
                  label: 'Jobs',
                ),
                NavigationDestination(
                  icon: Icon(Icons.people_outline_rounded),
                  selectedIcon: Icon(
                    Icons.people_rounded,
                    color: AppColors.primary,
                  ),
                  label: 'Applicants',
                ),
                NavigationDestination(
                  icon: Icon(Icons.chat_bubble_outline_rounded),
                  selectedIcon: Icon(
                    Icons.chat_bubble_rounded,
                    color: AppColors.primary,
                  ),
                  label: 'Messages',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline_rounded),
                  selectedIcon: Icon(
                    Icons.person_rounded,
                    color: AppColors.primary,
                  ),
                  label: 'Profile',
                ),
              ],
            ),
    );
  }
}

class _ChartRow extends StatelessWidget {
  const _ChartRow({
    required this.isWide,
    required this.left,
    required this.right,
  });

  final bool isWide;
  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: left),
          Expanded(child: right),
        ],
      );
    }

    return Column(
      children: [
        left,
        const SizedBox(height: 12),
        right,
      ],
    );
  }
}
