import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/search_filter_models.dart';

class SearchFilterQuickChips extends StatelessWidget {
  const SearchFilterQuickChips({
    super.key,
    required this.filters,
    required this.selected,
    required this.onSelected,
  });

  final List<SearchQuickFilter> filters;
  final SearchQuickFilter selected;
  final ValueChanged<SearchQuickFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = selected == filter;
          return FilterChip(
            label: Text(filter.label),
            selected: isSelected,
            showCheckmark: false,
            onSelected: (_) => onSelected(filter),
            selectedColor: AppColors.primary.withValues(alpha: 0.14),
            backgroundColor: AppColors.surfaceLight,
            side: BorderSide(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.4)
                  : AppColors.borderLight,
            ),
            labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected ? AppColors.primary : AppColors.textDark,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          );
        },
      ),
    );
  }
}
