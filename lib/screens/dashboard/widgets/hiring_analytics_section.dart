import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../hiring_analytics/hiring_analytics_screen.dart';
import '../data/dashboard_data.dart';
import 'dashboard_card.dart';
import 'dashboard_charts.dart';
import 'section_header.dart';

/// Analytics charts section with responsive layout.
class HiringAnalyticsSection extends StatelessWidget {
  const HiringAnalyticsSection({super.key});

  void _openFullAnalytics(BuildContext context) {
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

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: DashboardData.analyticsTitle,
            actionLabel: 'View All',
            onAction: () => _openFullAnalytics(context),
          ),
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _leftColumn()),
                const SizedBox(width: 12),
                Expanded(child: _rightColumn()),
              ],
            )
          else ...[
            _leftColumn(),
            const SizedBox(height: 12),
            _rightColumn(),
          ],
          const SizedBox(height: 12),
          _successCard(),
        ],
      ),
    );
  }

  Widget _leftColumn() {
    return Column(
      children: [
        DashboardCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _chartTitle('Monthly Applications'),
              const SizedBox(height: 16),
              BarChartWidget(
                data: DashboardData.monthlyApplications,
                barColor: AppColors.primary,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        DashboardCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _chartTitle('Applications by Department'),
              const SizedBox(height: 16),
              DepartmentBarsWidget(
                slices: DashboardData.departmentApplications,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _rightColumn() {
    return Column(
      children: [
        DashboardCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _chartTitle('Hiring Trend'),
              const SizedBox(height: 16),
              LineChartWidget(
                data: DashboardData.hiringTrend,
                lineColor: AppColors.success,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        DashboardCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _chartTitle('Top Performing Jobs'),
              const SizedBox(height: 12),
              TopJobsWidget(jobs: DashboardData.topPerformingJobs),
            ],
          ),
        ),
      ],
    );
  }

  Widget _successCard() {
    return DashboardCard(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.celebration_outlined,
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recent Hiring Success',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '19 successful hires this quarter — up 18% from last quarter. '
                  'AI & Software Engineering roles leading growth.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textGrey,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chartTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.textDark,
      ),
    );
  }
}
