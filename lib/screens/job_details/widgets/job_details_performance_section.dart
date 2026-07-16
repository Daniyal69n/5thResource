import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/data/dashboard_models.dart';
import '../../dashboard/widgets/dashboard_charts.dart';
import '../data/job_details_models.dart';

/// Job performance analytics with charts and conversion metrics.
class JobDetailsPerformanceSection extends StatelessWidget {
  const JobDetailsPerformanceSection({super.key, required this.job});

  final JobDetailsViewModel job;

  List<ChartPoint> _points(List<double> values) => List.generate(
        values.length,
        (i) => ChartPoint(label: 'D${i + 1}', value: values[i]),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Applications Over Time',
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        BarChartWidget(
          data: _points(job.applicationsChart),
          barColor: AppColors.primary,
        ),
        const SizedBox(height: 20),
        Text(
          'Daily Views',
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        BarChartWidget(
          data: _points(job.viewsChart),
          barColor: AppColors.info,
        ),
        const SizedBox(height: 20),
        Text(
          'Hiring Trend',
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        LineChartWidget(
          data: _points(job.hiringTrendChart),
          lineColor: AppColors.primaryLight,
        ),
        const SizedBox(height: 20),
        Text(
          'Source of Applicants',
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        ...job.applicantSources.entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(entry.key, style: textTheme.bodySmall)),
                    Text(
                      '${(entry.value * 100).toInt()}%',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: entry.value,
                    minHeight: 8,
                    backgroundColor: AppColors.borderLight,
                    color: AppColors.primaryLight,
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _metricTile(
                context,
                label: 'Application Conversion Rate',
                value: '${(job.conversionRate * 100).toInt()}%',
                icon: Icons.trending_up_rounded,
                color: AppColors.success,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _metricTile(
                context,
                label: 'Interview Success Rate',
                value: '${(job.interviewSuccessRate * 100).toInt()}%',
                icon: Icons.check_circle_outline_rounded,
                color: AppColors.accentOrange,
              ),
            ),
          ],
        ),
      ],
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
      padding: const EdgeInsets.all(14),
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
                  color: color,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }
}
