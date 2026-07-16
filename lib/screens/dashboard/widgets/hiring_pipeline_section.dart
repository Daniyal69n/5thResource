import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/dashboard_data.dart';
import '../data/dashboard_models.dart';
import 'dashboard_card.dart';
import 'section_header.dart';

/// Hiring funnel with animated progress bars.
class HiringPipelineSection extends StatefulWidget {
  const HiringPipelineSection({super.key});

  @override
  State<HiringPipelineSection> createState() => _HiringPipelineSectionState();
}

class _HiringPipelineSectionState extends State<HiringPipelineSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Column(
        children: [
          const SectionHeader(title: DashboardData.pipelineTitle),
          DashboardCard(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return Column(
                  children: [
                    for (var i = 0; i < DashboardData.pipelineStages.length; i++)
                      _StageRow(
                        stage: DashboardData.pipelineStages[i],
                        progress: _controller.value,
                        showArrow: i < DashboardData.pipelineStages.length - 1,
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StageRow extends StatelessWidget {
  const _StageRow({
    required this.stage,
    required this.progress,
    required this.showArrow,
  });

  final PipelineStage stage;
  final double progress;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final animatedPercent = stage.percentage * progress;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                stage.label,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              '${stage.count}',
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textGrey,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 44,
              child: Text(
                '${animatedPercent.toStringAsFixed(1)}%',
                textAlign: TextAlign.right,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: animatedPercent / 100,
            minHeight: 8,
            backgroundColor: AppColors.borderLight,
            color: AppColors.primary,
          ),
        ),
        if (showArrow) ...[
          const SizedBox(height: 6),
          Icon(
            Icons.arrow_downward_rounded,
            size: 18,
            color: AppColors.textGrey.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 6),
        ] else
          const SizedBox(height: 4),
      ],
    );
  }
}
