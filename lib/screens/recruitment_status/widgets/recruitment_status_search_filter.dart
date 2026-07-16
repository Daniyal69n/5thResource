import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/recruitment_status_data.dart';
import '../data/recruitment_status_models.dart';

class RecruitmentStatusSearchFilter extends StatelessWidget {
  const RecruitmentStatusSearchFilter({
    super.key,
    required this.controller,
    required this.filters,
    required this.onChanged,
    required this.onFiltersChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final RecruitmentFilterState filters;
  final ValueChanged<String> onChanged;
  final ValueChanged<RecruitmentFilterState> onFiltersChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        children: [
          TextField(
            controller: controller,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: RecruitmentStatusData.searchHint,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: filters.hasActiveFilters
                  ? IconButton(
                      onPressed: onClear,
                      icon: const Icon(Icons.close_rounded),
                    )
                  : const Icon(Icons.tune_rounded, color: AppColors.textGrey),
              filled: true,
              fillColor: AppColors.surfaceLight,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: AppColors.borderLight),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: AppColors.borderLight),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _filterChip(
                  context,
                  label: 'Experience',
                  value: filters.experience,
                  options: RecruitmentStatusData.experienceFilters,
                  onSelected: (v) => onFiltersChanged(
                    filters.copyWith(
                      experience: v,
                      clearExperience: v == null,
                    ),
                  ),
                ),
                _filterChip(
                  context,
                  label: 'Location',
                  value: filters.location,
                  options: RecruitmentStatusData.locationFilters,
                  onSelected: (v) => onFiltersChanged(
                    filters.copyWith(location: v, clearLocation: v == null),
                  ),
                ),
                _filterChip(
                  context,
                  label: 'Skills',
                  value: filters.skill,
                  options: RecruitmentStatusData.skillFilters,
                  onSelected: (v) => onFiltersChanged(
                    filters.copyWith(skill: v, clearSkill: v == null),
                  ),
                ),
                _stageChip(context),
                _filterChip(
                  context,
                  label: 'Education',
                  value: filters.education,
                  options: RecruitmentStatusData.educationFilters,
                  onSelected: (v) => onFiltersChanged(
                    filters.copyWith(education: v, clearEducation: v == null),
                  ),
                ),
                _matchChip(context),
                _filterChip(
                  context,
                  label: 'Availability',
                  value: filters.availability,
                  options: RecruitmentStatusData.availabilityFilters,
                  onSelected: (v) => onFiltersChanged(
                    filters.copyWith(
                      availability: v,
                      clearAvailability: v == null,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(
    BuildContext context, {
    required String label,
    required String? value,
    required List<String> options,
    required ValueChanged<String?> onSelected,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(value ?? label),
        selected: value != null,
        onSelected: (_) async {
          final picked = await showModalBottomSheet<String>(
            context: context,
            showDragHandle: true,
            builder: (ctx) => SafeArea(
              child: ListView(
                shrinkWrap: true,
                children: [
                  ListTile(
                    title: const Text('All'),
                    onTap: () => Navigator.pop(ctx),
                  ),
                  ...options.map(
                    (o) => ListTile(
                      title: Text(o),
                      trailing: value == o
                          ? const Icon(Icons.check_rounded, color: AppColors.primary)
                          : null,
                      onTap: () => Navigator.pop(ctx, o),
                    ),
                  ),
                ],
              ),
            ),
          );
          onSelected(picked);
        },
        selectedColor: AppColors.primary.withValues(alpha: 0.12),
        checkmarkColor: AppColors.primary,
      ),
    );
  }

  Widget _stageChip(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(filters.stage?.label ?? 'Stage'),
        selected: filters.stage != null,
        onSelected: (_) async {
          final picked = await showModalBottomSheet<PipelineKanbanStage>(
            context: context,
            showDragHandle: true,
            builder: (ctx) => SafeArea(
              child: ListView(
                shrinkWrap: true,
                children: [
                  ListTile(
                    title: const Text('All Stages'),
                    onTap: () => Navigator.pop(ctx),
                  ),
                  ...PipelineKanbanStage.values.map(
                    (s) => ListTile(
                      title: Text(s.label),
                      trailing: filters.stage == s
                          ? const Icon(Icons.check_rounded, color: AppColors.primary)
                          : null,
                      onTap: () => Navigator.pop(ctx, s),
                    ),
                  ),
                ],
              ),
            ),
          );
          onFiltersChanged(
            filters.copyWith(stage: picked, clearStage: picked == null),
          );
        },
        selectedColor: AppColors.primary.withValues(alpha: 0.12),
        checkmarkColor: AppColors.primary,
      ),
    );
  }

  Widget _matchChip(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(
          filters.minMatchScore > 0
              ? 'Match ${filters.minMatchScore}%+'
              : 'Match Score',
        ),
        selected: filters.minMatchScore > 0,
        onSelected: (_) async {
          final picked = await showModalBottomSheet<int>(
            context: context,
            showDragHandle: true,
            builder: (ctx) => SafeArea(
              child: ListView(
                shrinkWrap: true,
                children: [
                  ListTile(
                    title: const Text('Any'),
                    onTap: () => Navigator.pop(ctx, 0),
                  ),
                  for (final score in [50, 60, 70, 80, 90])
                    ListTile(
                      title: Text('$score%+'),
                      onTap: () => Navigator.pop(ctx, score),
                    ),
                ],
              ),
            ),
          );
          if (picked != null) {
            onFiltersChanged(filters.copyWith(minMatchScore: picked));
          }
        },
        selectedColor: AppColors.primary.withValues(alpha: 0.12),
        checkmarkColor: AppColors.primary,
      ),
    );
  }
}
