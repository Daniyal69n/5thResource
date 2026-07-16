import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/recruitment_status_models.dart';
import 'recruitment_kanban_candidate_card.dart';

class RecruitmentKanbanBoard extends StatelessWidget {
  const RecruitmentKanbanBoard({
    super.key,
    required this.columns,
    required this.onMove,
    required this.onCandidateTap,
    required this.onViewProfile,
    required this.onMessage,
    required this.onMore,
  });

  final Map<PipelineKanbanStage, List<RecruitmentBoardCandidate>> columns;
  final void Function(
    RecruitmentBoardCandidate candidate,
    PipelineKanbanStage toStage,
  ) onMove;
  final ValueChanged<RecruitmentBoardCandidate> onCandidateTap;
  final ValueChanged<RecruitmentBoardCandidate> onViewProfile;
  final ValueChanged<RecruitmentBoardCandidate> onMessage;
  final ValueChanged<RecruitmentBoardCandidate> onMore;

  static const double _columnWidth = 272;
  static const double _boardHeight = 440;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kanban Board',
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: _boardHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: PipelineKanbanStage.values.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final stage = PipelineKanbanStage.values[index];
                final candidates = columns[stage] ?? [];
                final headerColor = stage.headerColor(
                  () => AppColors.primary,
                  AppColors.info,
                  AppColors.warning,
                  AppColors.accentOrange,
                  AppColors.success,
                  AppColors.error,
                );

                return DragTarget<RecruitmentBoardCandidate>(
                  onWillAcceptWithDetails: (d) => d.data.stage != stage,
                  onAcceptWithDetails: (d) => onMove(d.data, stage),
                  builder: (context, candidateData, rejected) {
                    final isHighlighted = candidateData.isNotEmpty;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: _columnWidth,
                      decoration: BoxDecoration(
                        color: isHighlighted
                            ? headerColor.withValues(alpha: 0.06)
                            : AppColors.backgroundLight,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isHighlighted
                              ? headerColor.withValues(alpha: 0.45)
                              : AppColors.borderLight,
                          width: isHighlighted ? 1.5 : 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          _ColumnHeader(
                            stage: stage,
                            count: candidates.length,
                            color: headerColor,
                          ),
                          Expanded(
                            child: candidates.isEmpty
                                ? Center(
                                    child: Text(
                                      'Drop candidates here',
                                      style: textTheme.bodySmall?.copyWith(
                                        color: AppColors.textGrey,
                                      ),
                                    ),
                                  )
                                : ListView.separated(
                                    padding: const EdgeInsets.fromLTRB(
                                      10,
                                      0,
                                      10,
                                      10,
                                    ),
                                    itemCount: candidates.length,
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(height: 10),
                                    itemBuilder: (context, i) {
                                      final candidate = candidates[i];
                                      return LongPressDraggable<
                                          RecruitmentBoardCandidate>(
                                        data: candidate,
                                        feedback: Material(
                                          elevation: 8,
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          child: SizedBox(
                                            width: _columnWidth - 24,
                                            child: RecruitmentKanbanCandidateCard(
                                              candidate: candidate,
                                              dragging: true,
                                              onTap: () {},
                                              onViewProfile: () {},
                                              onMessage: () {},
                                              onMore: () {},
                                            ),
                                          ),
                                        ),
                                        childWhenDragging: Opacity(
                                          opacity: 0.35,
                                          child: RecruitmentKanbanCandidateCard(
                                            candidate: candidate,
                                            onTap: () {},
                                            onViewProfile: () {},
                                            onMessage: () {},
                                            onMore: () {},
                                          ),
                                        ),
                                        child: RecruitmentKanbanCandidateCard(
                                          candidate: candidate,
                                          onTap: () => onCandidateTap(candidate),
                                          onViewProfile: () =>
                                              onViewProfile(candidate),
                                          onMessage: () => onMessage(candidate),
                                          onMore: () => onMore(candidate),
                                        ),
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ColumnHeader extends StatelessWidget {
  const _ColumnHeader({
    required this.stage,
    required this.count,
    required this.color,
  });

  final PipelineKanbanStage stage;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(17)),
      ),
      child: Row(
        children: [
          Icon(stage.icon, size: 16, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              stage.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: color,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 12,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
