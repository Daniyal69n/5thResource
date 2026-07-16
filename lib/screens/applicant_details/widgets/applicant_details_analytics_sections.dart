import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/applicant_details_models.dart';

class ApplicantMatchAnalysisSection extends StatelessWidget {
  const ApplicantMatchAnalysisSection({super.key, required this.match});

  final ApplicantMatchAnalysis match;

  @override
  Widget build(BuildContext context) {
    final items = [
      _MatchItem('Overall Match', match.overall, AppColors.primary),
      _MatchItem('Skills Match', match.skills, AppColors.primaryLight),
      _MatchItem('Experience Match', match.experience, AppColors.info),
      _MatchItem('Education Match', match.education, AppColors.accentOrange),
      _MatchItem('Culture Match', match.culture, AppColors.success),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: items
              .map(
                (item) => SizedBox(
                  width: itemWidth,
                  child: _CircularMatchTile(item: item),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _MatchItem {
  const _MatchItem(this.label, this.value, this.color);
  final String label;
  final int value;
  final Color color;
}

class _CircularMatchTile extends StatelessWidget {
  const _CircularMatchTile({required this.item});

  final _MatchItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 72,
            height: 72,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: item.value / 100),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) {
                return CustomPaint(
                  painter: _RingPainter(
                    progress: value,
                    color: item.color,
                  ),
                  child: Center(
                    child: Text(
                      '${item.value}%',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: item.color,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 4;
    const stroke = 6.0;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.borderLight
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class ApplicantPipelineSection extends StatelessWidget {
  const ApplicantPipelineSection({super.key, required this.stages});

  final List<HiringPipelineStage> stages;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: stages.map((stage) {
        final color = stage.isCurrent
            ? AppColors.primary
            : stage.isCompleted
                ? AppColors.success
                : AppColors.textGrey;

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: stage.isCurrent ? AppColors.primary : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Icon(
                  stage.isCompleted
                      ? Icons.check_rounded
                      : stage.isCurrent
                          ? Icons.radio_button_checked_rounded
                          : Icons.circle_outlined,
                  size: 16,
                  color: color,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  stage.label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: stage.isCurrent ? FontWeight.w700 : FontWeight.w500,
                        color: stage.isCurrent ? AppColors.primary : AppColors.textDark,
                      ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class ApplicantInterviewSection extends StatelessWidget {
  const ApplicantInterviewSection({super.key, required this.interviews});

  final List<InterviewHistoryEntry> interviews;

  @override
  Widget build(BuildContext context) {
    if (interviews.isEmpty) {
      return Text(
        'No interviews scheduled yet.',
        style: Theme.of(context).textTheme.bodySmall,
      );
    }

    return Column(
      children: interviews.map((interview) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: interview.statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(interview.icon, color: interview.statusColor, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      interview.title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text(interview.date, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: interview.statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  interview.status,
                  style: TextStyle(
                    color: interview.statusColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class ApplicantTimelineSection extends StatelessWidget {
  const ApplicantTimelineSection({super.key, required this.entries});

  final List<ApplicantTimelineEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(entries.length, (i) {
        final entry = entries[i];
        final isLast = i == entries.length - 1;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: entry.color.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(entry.icon, size: 16, color: entry.color),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        color: AppColors.borderLight,
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
                  child: Text(
                    entry.label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
