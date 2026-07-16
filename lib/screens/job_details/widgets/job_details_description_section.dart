import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Expandable job description with read more / less toggle.
class JobDetailsDescriptionSection extends StatefulWidget {
  const JobDetailsDescriptionSection({
    super.key,
    required this.description,
    this.collapsedLines = 5,
  });

  final String description;
  final int collapsedLines;

  @override
  State<JobDetailsDescriptionSection> createState() =>
      _JobDetailsDescriptionSectionState();
}

class _JobDetailsDescriptionSectionState
    extends State<JobDetailsDescriptionSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final needsToggle = widget.description.length > 220;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 280),
          crossFadeState:
              _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          firstChild: Text(
            widget.description,
            maxLines: widget.collapsedLines,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodyMedium?.copyWith(height: 1.55),
          ),
          secondChild: Text(
            widget.description,
            style: textTheme.bodyMedium?.copyWith(height: 1.55),
          ),
        ),
        if (needsToggle) ...[
          const SizedBox(height: 10),
          TextButton.icon(
            onPressed: () => setState(() => _expanded = !_expanded),
            icon: Icon(
              _expanded
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.keyboard_arrow_down_rounded,
              size: 20,
            ),
            label: Text(_expanded ? 'Read Less' : 'Read More'),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ],
    );
  }
}
