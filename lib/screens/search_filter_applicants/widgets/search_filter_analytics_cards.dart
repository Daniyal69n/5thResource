import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/search_filter_models.dart';

class SearchFilterAnalyticsCards extends StatelessWidget {
  const SearchFilterAnalyticsCards({super.key, required this.summary});

  final SearchAnalyticsSummary summary;

  @override
  Widget build(BuildContext context) {
    final items = [
      _Item('Candidates Found', '${summary.candidatesFound}', Icons.people_outline_rounded, AppColors.primary),
      _Item('Average Match', '${summary.averageMatch}%', Icons.insights_outlined, AppColors.info),
      _Item('Immediate Joiners', '${summary.immediateJoiners}', Icons.flash_on_outlined, AppColors.success),
      _Item('Shortlisted', '${summary.shortlisted}', Icons.star_outline_rounded, AppColors.warning),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = (constraints.maxWidth - 12) / 2;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: items
                .map((item) => SizedBox(width: w, child: _Card(item: item)))
                .toList(),
          );
        },
      ),
    );
  }
}

class _Item {
  const _Item(this.title, this.value, this.icon, this.color);
  final String title;
  final String value;
  final IconData icon;
  final Color color;
}

class _Card extends StatelessWidget {
  const _Card({required this.item});
  final _Item item;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: AppColors.shadow, blurRadius: 16, offset: Offset(0, 6)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(item.icon, color: item.color, size: 22),
            const SizedBox(height: 10),
            Text(
              item.value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                  ),
            ),
            Text(item.title, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class SearchFilterSavedSearches extends StatelessWidget {
  const SearchFilterSavedSearches({
    super.key,
    required this.presets,
    required this.onApply,
  });

  final List<SavedSearchPreset> presets;
  final ValueChanged<SavedSearchPreset> onApply;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: presets.map((preset) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.borderLight),
                boxShadow: const [
                  BoxShadow(color: AppColors.shadow, blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.bookmark_rounded, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          preset.name,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        Text(
                          'Updated ${preset.lastUpdated}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  FilledButton(
                    onPressed: () => onApply(preset),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: const Size(64, 36),
                    ),
                    child: const Text('Apply'),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
