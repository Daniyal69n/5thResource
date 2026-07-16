import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/edit_job_models.dart';

/// Performance analytics card for edit job screen.
class EditJobPerformanceSection extends StatelessWidget {
  const EditJobPerformanceSection({super.key, required this.metrics});

  final JobPerformanceMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _statTile(
                context,
                label: 'Applications',
                value: '${metrics.applications}',
                progress: metrics.progress(metrics.applications),
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _statTile(
                context,
                label: 'Profile Views',
                value: _formatCount(metrics.profileViews),
                progress: (metrics.profileViews / 2000).clamp(0.0, 1.0),
                color: AppColors.info,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _statTile(
                context,
                label: 'Shortlisted',
                value: '${metrics.shortlisted}',
                progress: metrics.progress(metrics.shortlisted),
                color: AppColors.accentOrange,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _statTile(
                context,
                label: 'Interviewed',
                value: '${metrics.interviewed}',
                progress: metrics.progress(metrics.interviewed),
                color: AppColors.primaryLight,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _statTile(
          context,
          label: 'Hired',
          value: '${metrics.hired}',
          progress: metrics.progress(metrics.hired),
          color: AppColors.success,
          fullWidth: true,
        ),
        const SizedBox(height: 4),
        Text(
          'Pipeline conversion based on ${metrics.maxApplicants} max applicants',
          style: textTheme.bodySmall,
        ),
      ],
    );
  }

  String _formatCount(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }

  Widget _statTile(
    BuildContext context, {
    required String label,
    required String value,
    required double progress,
    required Color color,
    bool fullWidth = false,
  }) {
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
          ),
          const SizedBox(height: 2),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: color.withValues(alpha: 0.12),
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
