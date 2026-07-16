import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/widgets/status_badge.dart';
import '../data/applicants_models.dart';

class ApplicantListCard extends StatelessWidget {
  const ApplicantListCard({
    super.key,
    required this.applicant,
    required this.onAction,
    this.animationDelay = Duration.zero,
  });

  final ApplicantRecord applicant;
  final ValueChanged<ApplicantAction> onAction;
  final Duration animationDelay;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 14 * (1 - value)),
            child: child,
          ),
        );
      },
      child: DecoratedBox(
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
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor:
                        applicant.avatarColor.withValues(alpha: 0.15),
                    child: Text(
                      applicant.initials,
                      style: TextStyle(
                        color: applicant.avatarColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                applicant.name,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            PopupMenuButton<ApplicantAction>(
                              icon: const Icon(Icons.more_vert_rounded),
                              onSelected: onAction,
                              itemBuilder: (context) {
                                const actions = [
                                  ApplicantAction.shortlist,
                                  ApplicantAction.scheduleInterview,
                                  ApplicantAction.reject,
                                  ApplicantAction.hire,
                                  ApplicantAction.downloadResume,
                                  ApplicantAction.viewNotes,
                                ];
                                return actions
                                    .map(
                                      (action) => PopupMenuItem(
                                        value: action,
                                        child: Row(
                                          children: [
                                            Icon(
                                              action.icon,
                                              size: 18,
                                              color: action.isDestructive
                                                  ? AppColors.error
                                                  : AppColors.textDark,
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                              action.label,
                                              style: TextStyle(
                                                color: action.isDestructive
                                                    ? AppColors.error
                                                    : AppColors.textDark,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                    .toList();
                              },
                            ),
                          ],
                        ),
                        Text(
                          applicant.position,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(applicant.experience, style: textTheme.bodySmall),
                        Text(
                          applicant.company,
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _infoChip(Icons.location_on_outlined, applicant.location),
                  _infoChip(Icons.calendar_today_outlined, 'Applied ${applicant.appliedDate}'),
                  _infoChip(Icons.payments_outlined, applicant.expectedSalary),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${applicant.matchScore}% Match',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.success,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (applicant.isNew)
                    const StatusBadge(label: 'NEW', color: AppColors.warning)
                  else
                    StatusBadge.applicant(applicant.status),
                ],
              ),
              const SizedBox(height: 14),
              _MatchSection(match: applicant.match),
              const SizedBox(height: 14),
              _ActivityRow(entries: applicant.activity),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => onAction(ApplicantAction.viewProfile),
                      icon: const Icon(Icons.person_outline_rounded, size: 18),
                      label: const Text('View Profile'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    onPressed: () => onAction(ApplicantAction.resume),
                    icon: const Icon(Icons.description_outlined, size: 20),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                      foregroundColor: AppColors.primary,
                    ),
                  ),
                  IconButton.filledTonal(
                    onPressed: () => onAction(ApplicantAction.message),
                    icon: const Icon(Icons.chat_bubble_outline_rounded, size: 20),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                      foregroundColor: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.textGrey),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}

class _MatchSection extends StatelessWidget {
  const _MatchSection({required this.match});

  final ApplicantMatchBreakdown match;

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Overall Match ${match.overall}%',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: match.overall / 100,
              minHeight: 6,
              backgroundColor: AppColors.borderLight,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 10),
          _matchRow('Skills Match', match.skills),
          _matchRow('Experience Match', match.experience),
          _matchRow('Education Match', match.education),
        ],
      ),
    );
  }

  Widget _matchRow(String label, int value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 11))),
          Text(
            '$value%',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.entries});

  final List<ApplicantActivityEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: entries.map((e) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(e.icon, size: 14, color: e.color),
            const SizedBox(width: 4),
            Text(e.label, style: const TextStyle(fontSize: 11)),
          ],
        );
      }).toList(),
    );
  }
}
