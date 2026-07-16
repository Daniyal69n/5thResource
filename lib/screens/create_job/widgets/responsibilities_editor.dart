import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Dynamic list editor for job responsibilities.
class ResponsibilitiesEditor extends StatelessWidget {
  const ResponsibilitiesEditor({
    super.key,
    required this.controllers,
    required this.onAdd,
    required this.onRemove,
    this.addLabel = '+ Add Responsibility',
  });

  final List<TextEditingController> controllers;
  final VoidCallback onAdd;
  final void Function(int index) onRemove;
  final String addLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...List.generate(controllers.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  margin: const EdgeInsets.only(top: 14),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: controllers[index],
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: 'Enter a key responsibility',
                      suffixIcon: controllers.length > 1
                          ? IconButton(
                              onPressed: () => onRemove(index),
                              icon: const Icon(
                                Icons.remove_circle_outline,
                                color: AppColors.error,
                              ),
                            )
                          : null,
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Responsibility cannot be empty';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
          );
        }),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add_rounded),
            label: Text(addLabel.replaceFirst('+ ', '')),
            style: TextButton.styleFrom(foregroundColor: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
