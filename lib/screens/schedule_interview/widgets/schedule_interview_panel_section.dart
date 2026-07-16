import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_data.dart';

class ScheduleInterviewPanelSection extends StatelessWidget {
  const ScheduleInterviewPanelSection({
    super.key,
    required this.selectedIds,
    required this.onChanged,
  });

  final Set<String> selectedIds;
  final ValueChanged<Set<String>> onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OutlinedButton.icon(
          onPressed: () => _openPicker(context),
          icon: const Icon(Icons.person_add_outlined, size: 18),
          label: const Text('Assign Interviewers'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ...ScheduleInterviewData.interviewers.map((interviewer) {
          final selected = selectedIds.contains(interviewer.id);
          if (!selected) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      interviewer.avatarColor.withValues(alpha: 0.15),
                  child: Text(
                    interviewer.initials,
                    style: TextStyle(
                      color: interviewer.avatarColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                title: Text(
                  interviewer.name,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(interviewer.designation),
                    Text(
                      interviewer.email,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textGrey,
                      ),
                    ),
                  ],
                ),
                trailing: IconButton(
                  onPressed: () {
                    final next = Set<String>.from(selectedIds)
                      ..remove(interviewer.id);
                    onChanged(next);
                  },
                  icon: const Icon(Icons.close_rounded, size: 18),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Future<void> _openPicker(BuildContext context) async {
    final temp = Set<String>.from(selectedIds);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Select Interviewers',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 12),
                    ...ScheduleInterviewData.interviewers.map((i) {
                      final checked = temp.contains(i.id);
                      return CheckboxListTile(
                        value: checked,
                        onChanged: (v) {
                          setModalState(() {
                            if (v == true) {
                              temp.add(i.id);
                            } else {
                              temp.remove(i.id);
                            }
                          });
                        },
                        title: Text(i.name),
                        subtitle: Text('${i.designation} • ${i.email}'),
                        secondary: CircleAvatar(
                          backgroundColor:
                              i.avatarColor.withValues(alpha: 0.15),
                          child: Text(
                            i.initials,
                            style: TextStyle(
                              color: i.avatarColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        contentPadding: EdgeInsets.zero,
                      );
                    }),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () {
                        onChanged(temp);
                        Navigator.pop(ctx);
                      },
                      child: const Text('Confirm Panel'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
