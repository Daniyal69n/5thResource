import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/job_listing_models.dart';

/// Four summary statistic cards for job listings.
class JobSummaryCards extends StatelessWidget {
  const JobSummaryCards({super.key, required this.stats});

  final List<JobSummaryStat> stats;

  int _columns(double width) {
    if (width >= 900) return 4;
    if (width >= 500) return 2;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = _columns(constraints.maxWidth);
          const spacing = 12.0;
          final itemWidth =
              (constraints.maxWidth - spacing * (columns - 1)) / columns;

          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: stats
                .map(
                  (stat) => SizedBox(
                    width: itemWidth,
                    child: _SummaryCard(stat: stat),
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.stat});

  final JobSummaryStat stat;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: stat.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(stat.icon, color: stat.color, size: 22),
            ),
            const SizedBox(height: 14),
            Text(
              '${stat.value}',
              style: textTheme.headlineSmall?.copyWith(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AppColors.textDark,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              stat.title,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
