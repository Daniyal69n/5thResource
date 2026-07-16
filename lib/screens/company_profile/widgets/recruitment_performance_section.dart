import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/data/dashboard_models.dart';
import '../../dashboard/widgets/dashboard_card.dart';
import '../../dashboard/widgets/dashboard_charts.dart';
import '../../dashboard/widgets/section_header.dart';
import '../data/company_profile_data.dart';
import '../data/company_profile_models.dart';

/// Recruitment performance analytics card.
class RecruitmentPerformanceSection extends StatelessWidget {
  const RecruitmentPerformanceSection({super.key});

  List<ChartPoint> get _growthPoints => List.generate(
        CompanyProfileData.applicationsGrowth.length,
        (i) => ChartPoint(
          label: 'M${i + 1}',
          value: CompanyProfileData.applicationsGrowth[i],
        ),
      );

  List<ChartPoint> get _trendPoints => List.generate(
        CompanyProfileData.hiringTrend.length,
        (i) => ChartPoint(
          label: '${i + 1}',
          value: CompanyProfileData.hiringTrend[i],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(title: CompanyProfileData.performanceTitle),
          DashboardCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Monthly Hiring Trend',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 12),
                LineChartWidget(
                  data: _trendPoints,
                  lineColor: AppColors.primary,
                ),
                const SizedBox(height: 20),
                Text(
                  'Applications Growth',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 12),
                BarChartWidget(
                  data: _growthPoints,
                  barColor: AppColors.primaryLight,
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _metricTile(
                        context,
                        label: 'Hiring Success Rate',
                        value:
                            '${(CompanyProfileData.hiringSuccessRate * 100).toInt()}%',
                        icon: Icons.check_circle_outline_rounded,
                        color: AppColors.success,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _metricTile(
                        context,
                        label: 'Avg. Time to Hire',
                        value: CompanyProfileData.avgTimeToHire,
                        icon: Icons.schedule_outlined,
                        color: AppColors.accentOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: CompanyProfileData.hiringSuccessRate,
                    minHeight: 8,
                    backgroundColor: AppColors.borderLight,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _metricTile(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
