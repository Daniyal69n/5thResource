import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Editable chip list for skills or benefits.
class ChipTagEditor extends StatelessWidget {
  const ChipTagEditor({
    super.key,
    required this.title,
    required this.selected,
    required this.suggestions,
    required this.onToggle,
    required this.onAddCustom,
  });

  final String title;
  final Set<String> selected;
  final List<String> suggestions;
  final ValueChanged<String> onToggle;
  final ValueChanged<String> onAddCustom;

  Future<void> _showAddDialog(BuildContext context) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add $title'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: 'Enter $title'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      onAddCustom(result);
    }
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allTags = {
      ...suggestions,
      ...selected,
    }.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...allTags.map((tag) {
              final isSelected = selected.contains(tag);
              return FilterChip(
                label: Text(tag),
                selected: isSelected,
                onSelected: (_) => onToggle(tag),
                showCheckmark: true,
                selectedColor: AppColors.primary.withValues(alpha: 0.14),
                checkmarkColor: AppColors.primary,
                labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: isSelected ? AppColors.primary : AppColors.textDark,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
                side: BorderSide(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.4)
                      : AppColors.borderLight,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              );
            }),
            ActionChip(
              avatar: const Icon(Icons.add, size: 18, color: AppColors.primary),
              label: Text(
                'Add $title',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              onPressed: () => _showAddDialog(context),
              backgroundColor: AppColors.primary.withValues(alpha: 0.08),
              side: BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ],
        ),
        if (selected.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Select at least one $title',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.error,
                  ),
            ),
          ),
      ],
    );
  }
}
