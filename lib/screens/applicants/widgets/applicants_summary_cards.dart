import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/applicants_models.dart';

class ApplicantsSummaryCards extends StatelessWidget {
  const ApplicantsSummaryCards({super.key, required this.stats});

  final List<ApplicantSummaryStat> stats;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const spacing = 12.0;
          final itemWidth = (constraints.maxWidth - spacing) / 2;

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

  final ApplicantSummaryStat stat;

  @override
  Widget build(BuildContext context) {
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
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            Text(stat.title, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
