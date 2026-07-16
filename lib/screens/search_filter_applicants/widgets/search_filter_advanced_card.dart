import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/search_filter_data.dart';
import '../data/search_filter_models.dart';

class SearchFilterAdvancedCard extends StatelessWidget {
  const SearchFilterAdvancedCard({
    super.key,
    required this.state,
    required this.onChanged,
  });

  final SearchFilterState state;
  final ValueChanged<SearchFilterState> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(color: AppColors.shadow, blurRadius: 20, offset: Offset(0, 8)),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                SearchFilterData.advancedFiltersTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 16),
              _sectionTitle(context, 'Experience'),
              _chipGroup(
                SearchFilterData.experienceOptions,
                state.experienceRanges,
                (v) => onChanged(state.copyWith(
                  experienceRanges: _toggle(state.experienceRanges, v),
                )),
              ),
              _sectionTitle(context, 'Education'),
              _chipGroup(
                SearchFilterData.educationOptions,
                state.educationLevels,
                (v) => onChanged(state.copyWith(
                  educationLevels: _toggle(state.educationLevels, v),
                )),
              ),
              _sectionTitle(context, 'Skills'),
              _chipGroup(
                SearchFilterData.skillOptions,
                state.skills,
                (v) => onChanged(state.copyWith(skills: _toggle(state.skills, v))),
              ),
              _sectionTitle(context, 'Location'),
              _chipGroup(
                SearchFilterData.locationOptions,
                state.locations,
                (v) => onChanged(state.copyWith(locations: _toggle(state.locations, v))),
              ),
              _sectionTitle(context, 'Current Company'),
              DropdownMenu<String>(
                width: double.infinity,
                label: const Text('Select company'),
                initialSelection: state.company,
                dropdownMenuEntries: [
                  const DropdownMenuEntry(value: '', label: 'Any'),
                  ...SearchFilterData.companyOptions.map(
                    (c) => DropdownMenuEntry(value: c, label: c),
                  ),
                ],
                onSelected: (v) => onChanged(
                  v == null || v.isEmpty
                      ? state.copyWith(clearCompany: true)
                      : state.copyWith(company: v),
                ),
              ),
              const SizedBox(height: 14),
              _sectionTitle(context, 'Expected Salary'),
              Text(
                'PKR ${state.minSalary.toInt().toString()} — PKR ${state.maxSalary.toInt().toString()}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              RangeSlider(
                values: RangeValues(state.minSalary, state.maxSalary),
                min: 100000,
                max: 600000,
                divisions: 50,
                activeColor: AppColors.primary,
                onChanged: (v) => onChanged(
                  state.copyWith(minSalary: v.start, maxSalary: v.end),
                ),
              ),
              _sectionTitle(context, 'Availability'),
              _chipGroup(
                SearchFilterData.availabilityOptions,
                state.availability,
                (v) => onChanged(state.copyWith(
                  availability: _toggle(state.availability, v),
                )),
              ),
              _sectionTitle(context, 'Application Date'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: SearchFilterData.applicationDateOptions.map((opt) {
                  final selected = state.applicationDate == opt;
                  return ChoiceChip(
                    label: Text(opt, style: const TextStyle(fontSize: 11)),
                    selected: selected,
                    onSelected: (_) {
                      if (selected) {
                        onChanged(state.copyWith(clearApplicationDate: true));
                      } else {
                        onChanged(state.copyWith(applicationDate: opt));
                      }
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              _sectionTitle(context, 'Job Applied For'),
              DropdownMenu<String>(
                width: double.infinity,
                label: const Text('Select job'),
                initialSelection: state.jobAppliedFor,
                dropdownMenuEntries: [
                  const DropdownMenuEntry(value: '', label: 'Any'),
                  ...SearchFilterData.jobOptions.map(
                    (j) => DropdownMenuEntry(value: j, label: j),
                  ),
                ],
                onSelected: (v) => onChanged(
                  v == null || v.isEmpty
                      ? state.copyWith(clearJobAppliedFor: true)
                      : state.copyWith(jobAppliedFor: v),
                ),
              ),
              const SizedBox(height: 14),
              _sectionTitle(context, 'Sort By'),
              DropdownMenu<SearchSortOption>(
                width: double.infinity,
                initialSelection: state.sort,
                dropdownMenuEntries: SearchSortOption.values
                    .map((s) => DropdownMenuEntry(value: s, label: s.label))
                    .toList(),
                onSelected: (v) {
                  if (v != null) onChanged(state.copyWith(sort: v));
                },
              ),
              const SizedBox(height: 14),
              _sectionTitle(context, 'Minimum Match'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: SearchFilterData.matchMarkers.map((m) {
                  final selected = state.minMatchScore.round() == m;
                  return ChoiceChip(
                    label: Text('$m%', style: const TextStyle(fontSize: 10)),
                    selected: selected,
                    onSelected: (_) => onChanged(state.copyWith(minMatchScore: m.toDouble())),
                  );
                }).toList(),
              ),
              Slider(
                value: state.minMatchScore,
                min: 50,
                max: 100,
                divisions: 10,
                label: '${state.minMatchScore.round()}%',
                activeColor: AppColors.primary,
                onChanged: (v) => onChanged(state.copyWith(minMatchScore: v)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }

  Widget _chipGroup(
    List<String> options,
    Set<String> selected,
    ValueChanged<String> onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: options.map((opt) {
          final isSelected = selected.contains(opt);
          return FilterChip(
            label: Text(opt, style: const TextStyle(fontSize: 11)),
            selected: isSelected,
            showCheckmark: false,
            onSelected: (_) => onTap(opt),
            selectedColor: AppColors.primary.withValues(alpha: 0.14),
          );
        }).toList(),
      ),
    );
  }

  Set<String> _toggle(Set<String> set, String value) {
    final next = Set<String>.from(set);
    if (next.contains(value)) {
      next.remove(value);
    } else {
      next.add(value);
    }
    return next;
  }
}
