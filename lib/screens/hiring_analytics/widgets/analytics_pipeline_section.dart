import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/hiring_analytics_models.dart';
import 'analytics_shared.dart';

class AnalyticsPipelineSection extends StatefulWidget {
  const AnalyticsPipelineSection({
    super.key,
    required this.stages,
  });

  final List<FunnelStage> stages;

  @override
  State<AnalyticsPipelineSection> createState() =>
      _AnalyticsPipelineSectionState();
}

class _AnalyticsPipelineSectionState extends State<AnalyticsPipelineSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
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
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AnalyticsSectionHeader(title: 'Hiring Pipeline'),
          AnalyticsCard(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return Column(
                  children: [
                    for (var i = 0; i < widget.stages.length; i++)
                      _FunnelRow(
                        stage: widget.stages[i],
                        nextConversion: i < widget.stages.length - 1
                            ? widget.stages[i + 1].conversionFromPrevious
                            : null,
                        progress: _controller.value,
                        isLast: i == widget.stages.length - 1,
                        maxCount: widget.stages.first.count,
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

class _FunnelRow extends StatelessWidget {
  const _FunnelRow({
    required this.stage,
    required this.nextConversion,
    required this.progress,
    required this.isLast,
    required this.maxCount,
  });

  final FunnelStage stage;
  final double? nextConversion;
  final double progress;
  final bool isLast;
  final int maxCount;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final widthFraction = (stage.count / maxCount) * progress;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                stage.label,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
            ),
            Text(
              stage.count.toString(),
              style: textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            return Align(
              alignment: Alignment.centerLeft,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                width: constraints.maxWidth * widthFraction.clamp(0.15, 1.0),
                height: 36,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.85),
                      AppColors.primaryLight,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 10),
                child: Text(
                  '${(stage.count / maxCount * 100).toStringAsFixed(1)}%',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                ),
              ),
            );
          },
        ),
        if (!isLast) ...[
          const SizedBox(height: 6),
          if (nextConversion != null)
            Text(
              '↓ ${nextConversion!.toStringAsFixed(1)}% conversion',
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textGrey,
                fontWeight: FontWeight.w500,
                fontSize: 11,
              ),
            ),
          const SizedBox(height: 6),
          Icon(
            Icons.arrow_downward_rounded,
            size: 18,
            color: AppColors.textGrey.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 6),
        ],
      ],
    );
  }
}
