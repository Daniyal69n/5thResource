import 'package:flutter/material.dart';

import '../data/dashboard_data.dart';
import 'stat_card.dart';

/// Responsive grid of quick stats.
class QuickStatsSection extends StatelessWidget {
  const QuickStatsSection({super.key});

  int _columns(double width) {
    if (width >= 1100) return 4;
    if (width >= 700) return 2;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = _columns(width);
    const spacing = 12.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth =
              (constraints.maxWidth - spacing * (columns - 1)) / columns;

          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: DashboardData.stats
                .map(
                  (stat) => SizedBox(
                    width: itemWidth,
                    child: StatCard(stat: stat),
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}
