import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/search_filter_models.dart';

abstract final class SearchFilterBottomSheet {
  static Future<SearchFilterSheetAction?> show(BuildContext context) {
    return showModalBottomSheet<SearchFilterSheetAction>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DecoratedBox(
          decoration: const BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.borderLight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Advanced Filters',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 16),
                  _actionTile(
                    context,
                    'Apply Filters',
                    Icons.check_rounded,
                    SearchFilterSheetAction.apply,
                  ),
                  _actionTile(
                    context,
                    'Clear All',
                    Icons.clear_all_rounded,
                    SearchFilterSheetAction.clearAll,
                  ),
                  _actionTile(
                    context,
                    'Save Search',
                    Icons.bookmark_add_outlined,
                    SearchFilterSheetAction.saveSearch,
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.pop(context, SearchFilterSheetAction.cancel),
                      child: const Text('Cancel'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static Widget _actionTile(
    BuildContext context,
    String label,
    IconData icon,
    SearchFilterSheetAction action,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(14),
        child: ListTile(
          leading: Icon(icon, color: AppColors.primary),
          title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          onTap: () => Navigator.pop(context, action),
        ),
      ),
    );
  }
}
