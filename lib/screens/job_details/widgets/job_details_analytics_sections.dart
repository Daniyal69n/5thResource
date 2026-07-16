import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/job_details_models.dart';

class JobDetailsTeamSection extends StatelessWidget {
  const JobDetailsTeamSection({super.key, required this.members});

  final List<HiringTeamMember> members;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: members.map((m) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: m.color.withValues(alpha: 0.15),
                child: Text(
                  m.initials,
                  style: TextStyle(
                    color: m.color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      m.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text(m.role, style: Theme.of(context).textTheme.bodySmall),
                    Text(
                      m.email,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.primary,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class JobDetailsStatsGrid extends StatelessWidget {
  const JobDetailsStatsGrid({super.key, required this.stats});

  final List<ApplicationStat> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 10) / 2;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: stats.map((stat) {
            return SizedBox(
              width: itemWidth,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(stat.icon, size: 20, color: stat.color),
                    const SizedBox(height: 8),
                    Text(
                      '${stat.value}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    Text(stat.label, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class JobDetailsPipelineSection extends StatelessWidget {
  const JobDetailsPipelineSection({super.key, required this.stages});

  final List<PipelineStageDetail> stages;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(stages.length, (i) {
        final stage = stages[i];
        final isLast = i == stages.length - 1;
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    stage.label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                Expanded(
                  child: Text(
                    '${stage.count}',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                Expanded(
                  child: Text(
                    '${(stage.percentage * 100).toInt()}%',
                    textAlign: TextAlign.end,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: stage.percentage,
                minHeight: 6,
                backgroundColor: AppColors.borderLight,
                color: AppColors.primary,
              ),
            ),
            if (!isLast) ...[
              const SizedBox(height: 4),
              const Icon(Icons.arrow_downward_rounded,
                  size: 16, color: AppColors.textGrey),
              const SizedBox(height: 4),
            ],
          ],
        );
      }),
    );
  }
}
