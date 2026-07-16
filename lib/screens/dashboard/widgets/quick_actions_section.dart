import 'package:flutter/material.dart';

import '../data/dashboard_data.dart';
import 'quick_action_tile.dart';
import 'section_header.dart';

/// Grid of quick action shortcuts.
class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({
    super.key,
    this.onActionTap,
  });

  final void Function(String title)? onActionTap;

  int _columns(double width) {
    if (width >= 1100) return 6;
    if (width >= 800) return 4;
    if (width >= 500) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = _columns(width);
    const spacing = 12.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Quick Actions'),
          LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: DashboardData.quickActions
                    .map(
                      (action) => SizedBox(
                        width: itemWidth,
                        child: QuickActionTile(
                          action: action,
                          onTap: onActionTap != null
                              ? () => onActionTap!(action.title)
                              : null,
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
