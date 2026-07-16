import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Skills editor with search filter.
class EditSkillSearchEditor extends StatefulWidget {
  const EditSkillSearchEditor({
    super.key,
    required this.selected,
    required this.suggestions,
    required this.onToggle,
    required this.onAddCustom,
  });

  final Set<String> selected;
  final List<String> suggestions;
  final ValueChanged<String> onToggle;
  final ValueChanged<String> onAddCustom;

  @override
  State<EditSkillSearchEditor> createState() => _EditSkillSearchEditorState();
}

class _EditSkillSearchEditorState extends State<EditSkillSearchEditor> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _addSkill() async {
    final controller = TextEditingController(text: _query);
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Skill'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Skill name'),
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
    if (result != null && result.isNotEmpty) widget.onAddCustom(result);
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final all = {...widget.suggestions, ...widget.selected}.toList();
    final filtered = _query.isEmpty
        ? all
        : all
            .where((s) => s.toLowerCase().contains(_query.toLowerCase()))
            .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _searchController,
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            hintText: 'Search skills...',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _query.isNotEmpty
                ? IconButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                    icon: const Icon(Icons.close_rounded),
                  )
                : null,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...filtered.map((skill) {
              final isSelected = widget.selected.contains(skill);
              return FilterChip(
                label: Text(skill),
                selected: isSelected,
                onSelected: (_) => widget.onToggle(skill),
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
              );
            }),
            ActionChip(
              avatar: const Icon(Icons.add, size: 18, color: AppColors.primary),
              label: const Text('Add Skill'),
              onPressed: _addSkill,
              backgroundColor: AppColors.primary.withValues(alpha: 0.08),
            ),
          ],
        ),
        if (widget.selected.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Select at least one required skill',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.error,
                  ),
            ),
          ),
      ],
    );
  }
}
