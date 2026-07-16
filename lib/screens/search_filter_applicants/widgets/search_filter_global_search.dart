import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/search_filter_data.dart';

class SearchFilterGlobalSearch extends StatelessWidget {
  const SearchFilterGlobalSearch({
    super.key,
    required this.controller,
    required this.suggestions,
    required this.onChanged,
    required this.onSuggestionTap,
    required this.onVoiceSearch,
  });

  final TextEditingController controller;
  final List<String> suggestions;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSuggestionTap;
  final VoidCallback onVoiceSearch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 20,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                hintText: SearchFilterData.searchHint,
                hintStyle: const TextStyle(fontSize: 13),
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textGrey),
                suffixIcon: IconButton(
                  onPressed: onVoiceSearch,
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.mic_none_rounded, color: AppColors.primary),
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: AppColors.surfaceLight,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          if (suggestions.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 6),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.borderLight),
                boxShadow: const [
                  BoxShadow(color: AppColors.shadow, blurRadius: 12, offset: Offset(0, 4)),
                ],
              ),
              child: Column(
                children: suggestions.map((s) {
                  return ListTile(
                    dense: true,
                    leading: const Icon(Icons.search, size: 18, color: AppColors.textGrey),
                    title: Text(s, style: const TextStyle(fontSize: 13)),
                    onTap: () => onSuggestionTap(s),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}
