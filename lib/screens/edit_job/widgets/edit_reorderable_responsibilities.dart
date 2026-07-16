import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Reorderable responsibilities list for edit job.
class EditReorderableResponsibilities extends StatelessWidget {
  const EditReorderableResponsibilities({
    super.key,
    required this.controllers,
    required this.onReorder,
    required this.onAdd,
    required this.onRemove,
  });

  final List<TextEditingController> controllers;
  final void Function(int oldIndex, int newIndex) onReorder;
  final VoidCallback onAdd;
  final void Function(int index) onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controllers.length,
          onReorder: onReorder,
          buildDefaultDragHandles: false,
          itemBuilder: (context, index) {
            return _ResponsibilityRow(
              key: ValueKey('resp-$index-${controllers[index].hashCode}'),
              index: index,
              controller: controllers[index],
              onRemove: controllers.length > 1 ? () => onRemove(index) : null,
            );
          },
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add New Responsibility'),
            style: TextButton.styleFrom(foregroundColor: AppColors.primary),
          ),
        ),
      ],
    );
  }
}

class _ResponsibilityRow extends StatelessWidget {
  const _ResponsibilityRow({
    super.key,
    required this.index,
    required this.controller,
    this.onRemove,
  });

  final int index;
  final TextEditingController controller;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReorderableDragStartListener(
            index: index,
            child: Container(
              width: 32,
              height: 48,
              alignment: Alignment.center,
              child: const Icon(Icons.drag_handle_rounded, color: AppColors.textGrey),
            ),
          ),
          Expanded(
            child: TextFormField(
              controller: controller,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: 'Responsibility ${index + 1}',
                suffixIcon: onRemove != null
                    ? IconButton(
                        onPressed: onRemove,
                        icon: const Icon(Icons.delete_outline, color: AppColors.error),
                      )
                    : null,
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Cannot be empty';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }
}
