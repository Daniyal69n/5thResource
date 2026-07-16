import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/search_filter_data.dart';

class SearchFilterAppBar extends StatelessWidget {
  const SearchFilterAppBar({
    super.key,
    required this.onBack,
    required this.onReset,
    required this.onSavedSearches,
  });

  final VoidCallback onBack;
  final VoidCallback onReset;
  final VoidCallback onSavedSearches;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 8, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_rounded),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          Expanded(
            child: Text(
              SearchFilterData.screenTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          TextButton(
            onPressed: onReset,
            child: const Text('Reset', style: TextStyle(fontSize: 12)),
          ),
          IconButton(
            onPressed: onSavedSearches,
            icon: const Icon(Icons.bookmark_outline_rounded),
            tooltip: 'Saved Searches',
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
