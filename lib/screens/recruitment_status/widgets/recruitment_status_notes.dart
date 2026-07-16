import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/recruitment_status_data.dart';

class RecruitmentStatusNotesSection extends StatefulWidget {
  const RecruitmentStatusNotesSection({
    super.key,
    required this.initialNotes,
    required this.onSave,
  });

  final String initialNotes;
  final ValueChanged<String> onSave;

  @override
  State<RecruitmentStatusNotesSection> createState() =>
      _RecruitmentStatusNotesSectionState();
}

class _RecruitmentStatusNotesSectionState
    extends State<RecruitmentStatusNotesSection> {
  late final TextEditingController _controller;
  bool _editing = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialNotes);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    widget.onSave(_controller.text.trim());
    setState(() {
      _saving = false;
      _editing = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notes saved successfully.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            RecruitmentStatusData.notesTitle,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            RecruitmentStatusData.notesSubtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textGrey,
                ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            readOnly: !_editing,
            maxLines: 5,
            decoration: InputDecoration(
              hintText: 'Write private recruiter notes...',
              filled: true,
              fillColor: AppColors.backgroundLight,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.borderLight),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.borderLight),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide:
                    const BorderSide(color: AppColors.primary, width: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              if (_editing)
                FilledButton(
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text(RecruitmentStatusData.saveNotesLabel),
                )
              else
                OutlinedButton(
                  onPressed: () => setState(() => _editing = true),
                  child: const Text(RecruitmentStatusData.editNotesLabel),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
