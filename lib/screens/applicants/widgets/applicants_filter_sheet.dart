import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/applicants_data.dart';
import '../data/applicants_models.dart';

abstract final class ApplicantsFilterSheet {
  static Future<ApplicantAdvancedFilters?> show(
    BuildContext context, {
    required ApplicantAdvancedFilters initial,
  }) {
    return showModalBottomSheet<ApplicantAdvancedFilters>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _FilterSheetBody(initial: initial),
    );
  }
}

class _FilterSheetBody extends StatefulWidget {
  const _FilterSheetBody({required this.initial});

  final ApplicantAdvancedFilters initial;

  @override
  State<_FilterSheetBody> createState() => _FilterSheetBodyState();
}

class _FilterSheetBodyState extends State<_FilterSheetBody> {
  late ApplicantSortOption _sort;
  String? _experience;
  String? _location;
  String? _education;
  String? _skill;
  String? _salary;
  String? _availability;
  String? _applicationDate;
  int? _minMatch;

  @override
  void initState() {
    super.initState();
    final i = widget.initial;
    _sort = i.sort;
    _experience = i.experience;
    _location = i.location;
    _education = i.education;
    _skill = i.skill;
    _salary = i.salary;
    _availability = i.availability;
    _applicationDate = i.applicationDate;
    _minMatch = i.minMatchScore;
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.82,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return DecoratedBox(
          decoration: const BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.borderLight,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                ApplicantsData.advancedFilterLabel,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 20),
              _sectionTitle('Sort By'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ApplicantSortOption.values.map((option) {
                  final selected = _sort == option;
                  return ChoiceChip(
                    label: Text(option.label),
                    selected: selected,
                    onSelected: (_) => setState(() => _sort = option),
                    selectedColor: AppColors.primary.withValues(alpha: 0.14),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              _dropdown('Experience', _experience, const [
                '1-2 Years',
                '3-5 Years',
                '5+ Years',
              ], (v) => setState(() => _experience = v)),
              _dropdown('Location', _location, const [
                'Islamabad',
                'Lahore',
                'Karachi',
                'Remote',
              ], (v) => setState(() => _location = v)),
              _dropdown('Education', _education, const [
                "Bachelor's Degree",
                "Master's Degree",
              ], (v) => setState(() => _education = v)),
              _dropdown('Skills', _skill, const [
                'Flutter',
                'Dart',
                'Firebase',
                'AWS',
              ], (v) => setState(() => _skill = v)),
              _dropdown('Expected Salary', _salary, const [
                'Below PKR 250,000',
                'PKR 250,000 – 350,000',
                'Above PKR 350,000',
              ], (v) => setState(() => _salary = v)),
              _dropdown('Availability', _availability, const [
                'Immediate',
                '2 Weeks',
                '1 Month',
              ], (v) => setState(() => _availability = v)),
              _dropdown('Application Date', _applicationDate, const [
                'Today',
                'This Week',
                'This Month',
              ], (v) => setState(() => _applicationDate = v)),
              const SizedBox(height: 12),
              Text('Match Score (min $_minMatch%)',
                  style: Theme.of(context).textTheme.bodySmall),
              Slider(
                value: (_minMatch ?? 0).toDouble(),
                min: 0,
                max: 100,
                divisions: 20,
                activeColor: AppColors.primary,
                label: '${_minMatch ?? 0}%',
                onChanged: (v) => setState(() => _minMatch = v.round()),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _experience = null;
                          _location = null;
                          _education = null;
                          _skill = null;
                          _salary = null;
                          _availability = null;
                          _applicationDate = null;
                          _minMatch = null;
                          _sort = ApplicantSortOption.newest;
                        });
                      },
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          ApplicantAdvancedFilters(
                            experience: _experience,
                            location: _location,
                            education: _education,
                            skill: _skill,
                            salary: _salary,
                            availability: _availability,
                            applicationDate: _applicationDate,
                            minMatchScore: _minMatch,
                            sort: _sort,
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                      ),
                      child: const Text('Apply Filters'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }

  Widget _dropdown(
    String label,
    String? value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownMenu<String>(
        label: Text(label),
        width: double.infinity,
        initialSelection: value ?? '',
        dropdownMenuEntries: [
          const DropdownMenuEntry(value: '', label: 'Any'),
          ...options.map((o) => DropdownMenuEntry(value: o, label: o)),
        ],
        onSelected: (v) => onChanged(v == '' ? null : v),
      ),
    );
  }
}
