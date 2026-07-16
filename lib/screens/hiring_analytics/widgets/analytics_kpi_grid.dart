import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/hiring_analytics_models.dart';
import 'analytics_shared.dart';

class AnalyticsKpiGrid extends StatelessWidget {
  const AnalyticsKpiGrid({
    super.key,
    required this.kpis,
    this.animation,
  });

  final List<AnalyticsKpi> kpis;
  final Animation<double>? animation;

  int _columns(double width) {
    if (width >= 1100) return 3;
    if (width >= 700) return 2;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = _columns(width);
    const spacing = 12.0;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth =
              (constraints.maxWidth - spacing * (columns - 1)) / columns;

          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: List.generate(kpis.length, (index) {
              final kpi = kpis[index];
              return SizedBox(
                width: itemWidth,
                child: AnalyticsEntrance(
                  index: index,
                  controller: animation,
                  child: AnalyticsCard(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: kpi.color.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(kpi.icon, color: kpi.color, size: 22),
                            ),
                            const Spacer(),
                            _TrendBadge(
                              trend: kpi.trend,
                              isPositive: kpi.isPositive,
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        AnimatedCounter(
                          value: kpi.numericValue,
                          suffix: kpi.suffix,
                          style: textTheme.headlineSmall?.copyWith(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textDark,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          kpi.title,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textGrey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}

class _TrendBadge extends StatelessWidget {
  const _TrendBadge({
    required this.trend,
    required this.isPositive,
  });

  final String trend;
  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final color = isPositive ? AppColors.success : AppColors.error;
    final icon = isPositive
        ? Icons.trending_up_rounded
        : Icons.trending_down_rounded;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 2),
          Text(
            trend,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
          ),
        ],
      ),
    );
  }
}
