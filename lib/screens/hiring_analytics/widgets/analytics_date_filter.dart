import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/hiring_analytics_data.dart';
import '../data/hiring_analytics_models.dart';
import 'analytics_shared.dart';

class AnalyticsDateFilter extends StatelessWidget {
  const AnalyticsDateFilter({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final AnalyticsDateRange selected;
  final ValueChanged<AnalyticsDateRange> onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: AnalyticsCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<AnalyticsDateRange>(
            value: selected,
            isExpanded: true,
            borderRadius: BorderRadius.circular(16),
            icon: const Icon(Icons.keyboard_arrow_down_rounded),
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textDark,
              fontWeight: FontWeight.w600,
            ),
            items: HiringAnalyticsData.dateRanges
                .map(
                  (range) => DropdownMenuItem(
                    value: range,
                    child: Row(
                      children: [
                        Icon(
                          range == AnalyticsDateRange.custom
                              ? Icons.date_range_outlined
                              : Icons.filter_list_rounded,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 10),
                        Text(range.label),
                      ],
                    ),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value == null) return;
              if (value == AnalyticsDateRange.custom) {
                _showCustomRangePicker(context);
                return;
              }
              onChanged(value);
            },
          ),
        ),
      ),
    );
  }

  Future<void> _showCustomRangePicker(BuildContext context) async {
    final now = DateTime.now();
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: now,
      initialDateRange: DateTimeRange(
        start: now.subtract(const Duration(days: 30)),
        end: now,
      ),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppColors.primary,
                ),
          ),
          child: child!,
        );
      },
    );
    if (range != null && context.mounted) {
      onChanged(AnalyticsDateRange.custom);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          content: Text(
            'Custom range: ${_format(range.start)} – ${_format(range.end)}',
          ),
        ),
      );
    }
  }

  String _format(DateTime date) =>
      '${date.day}/${date.month}/${date.year}';
}
