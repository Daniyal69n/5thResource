import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/data/dashboard_models.dart';
import '../../dashboard/widgets/dashboard_charts.dart';
import '../../job_listings/data/job_listing_models.dart';
import '../data/recruitment_status_data.dart';

class RecruitmentStatusPerformanceSection extends StatelessWidget {
  const RecruitmentStatusPerformanceSection({super.key, required this.job});

  final JobListing job;

  List<ChartPoint> _points(List<double> values, List<String> labels) =>
      List.generate(
        values.length,
        (i) => ChartPoint(label: labels[i], value: values[i]),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final funnel = RecruitmentStatusData.hiringFunnelChart(job);
    final monthly = RecruitmentStatusData.monthlyHiringProgress(job);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.borderLight),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                RecruitmentStatusData.performanceTitle,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Hiring Funnel',
                style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              BarChartWidget(
                data: _points(
                  funnel,
                  ['Apps', 'Review', 'Interview', 'Offer', 'Hired'],
                ),
                barColor: AppColors.primary,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _metricTile(
                      context,
                      label: 'Interview Conversion',
                      value: '62%',
                      icon: Icons.trending_up_rounded,
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _metricTile(
                      context,
                      label: 'Avg. Time to Hire',
                      value: '18 days',
                      icon: Icons.schedule_rounded,
                      color: AppColors.info,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _metricTile(
                      context,
                      label: 'Offer Acceptance',
                      value: '80%',
                      icon: Icons.check_circle_outline_rounded,
                      color: AppColors.warning,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _metricTile(
                      context,
                      label: 'Pipeline Health',
                      value: 'Good',
                      icon: Icons.insights_outlined,
                      color: AppColors.primaryLight,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Monthly Hiring Progress',
                style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              LineChartWidget(
                data: _points(
                  monthly,
                  List.generate(12, (i) => 'M${i + 1}'),
                ),
                lineColor: AppColors.primaryLight,
              ),
            ],
          ),
        ),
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
          Icon(icon, size: 18, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textGrey,
                  fontSize: 11,
                ),
          ),
        ],
      ),
    );
  }
}
