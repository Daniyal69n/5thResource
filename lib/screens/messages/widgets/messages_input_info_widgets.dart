import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/messages_data.dart';
import '../data/messages_models.dart';

class MessagesInputBar extends StatelessWidget {
  const MessagesInputBar({
    super.key,
    required this.controller,
    required this.onSend,
    required this.onEmoji,
    required this.onAttachment,
    required this.onDocument,
    required this.onResume,
    required this.onCamera,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onEmoji;
  final VoidCallback onAttachment;
  final VoidCallback onDocument;
  final VoidCallback onResume;
  final VoidCallback onCamera;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: const BoxDecoration(
        color: AppColors.surfaceLight,
        border: Border(top: BorderSide(color: AppColors.borderLight)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _iconBtn(Icons.emoji_emotions_outlined, onEmoji),
          _iconBtn(Icons.attach_file_rounded, onAttachment),
          _iconBtn(Icons.description_outlined, onDocument),
          _iconBtn(Icons.article_outlined, onResume),
          _iconBtn(Icons.photo_camera_outlined, onCamera),
          const SizedBox(width: 6),
          Expanded(
            child: TextField(
              controller: controller,
              minLines: 1,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: MessagesData.inputHint,
                filled: true,
                fillColor: AppColors.backgroundLight,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: AppColors.borderLight),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: AppColors.borderLight),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onSend,
              borderRadius: BorderRadius.circular(14),
              child: Ink(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.send_rounded,
                  color: AppColors.onPrimary,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon, size: 20),
      color: AppColors.textGrey,
      padding: const EdgeInsets.all(8),
      constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
    );
  }
}

class MessagesQuickReplies extends StatelessWidget {
  const MessagesQuickReplies({
    super.key,
    required this.onSelected,
  });

  final ValueChanged<QuickReply> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
        itemCount: MessagesData.quickReplies.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final reply = MessagesData.quickReplies[i];
          return ActionChip(
            label: Text(reply.label),
            onPressed: () => onSelected(reply),
            backgroundColor: AppColors.primary.withValues(alpha: 0.08),
            side: BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
            labelStyle: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          );
        },
      ),
    );
  }
}

class MessagesInfoSidebar extends StatelessWidget {
  const MessagesInfoSidebar({
    super.key,
    required this.thread,
    required this.onResume,
    required this.onProfile,
    required this.onDownloadAttachment,
  });

  final ConversationThread thread;
  final VoidCallback onResume;
  final VoidCallback onProfile;
  final ValueChanged<MessageAttachment> onDownloadAttachment;

  @override
  Widget build(BuildContext context) {
    final c = thread.candidate;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceLight,
        border: Border(left: BorderSide(color: AppColors.borderLight)),
      ),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            MessagesData.infoTitle,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          Center(
            child: CircleAvatar(
              radius: 36,
              backgroundColor: c.avatarColor.withValues(alpha: 0.15),
              child: Text(
                c.initials,
                style: TextStyle(
                  color: c.avatarColor,
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _infoRow('Candidate', c.name),
          _infoRow('Applied Position', c.position),
          _infoRow(
            'Current Status',
            MessagesData.statusLabel(c.status),
          ),
          if (thread.interviewDate != null)
            _infoRow('Interview Date', thread.interviewDate!),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onResume,
                  icon: const Icon(Icons.description_outlined, size: 16),
                  label: const Text('Resume'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton.icon(
                  onPressed: onProfile,
                  icon: const Icon(Icons.person_outline_rounded, size: 16),
                  label: const Text('Profile'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            MessagesData.activityTitle,
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          ...thread.activity.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: entry.color.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(entry.icon, size: 14, color: entry.color),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.label,
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          entry.when,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textGrey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
          if (thread.attachments.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              MessagesData.attachmentsTitle,
              style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            ...thread.attachments.map((att) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: ListTile(
                    dense: true,
                    leading: Icon(att.icon, color: att.color, size: 22),
                    title: Text(
                      att.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      '${att.typeLabel} • ${att.sizeLabel}',
                      style: const TextStyle(fontSize: 10),
                    ),
                    trailing: IconButton(
                      onPressed: () => onDownloadAttachment(att),
                      icon: const Icon(Icons.download_outlined, size: 18),
                    ),
                  ),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textGrey,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MessagesEmptyState extends StatelessWidget {
  const MessagesEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.chat_bubble_outline_rounded,
                size: 48,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              MessagesData.emptyTitle,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              MessagesData.emptySubtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textGrey,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class MessagesSkeleton extends StatelessWidget {
  const MessagesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: List.generate(5, (_) => _bone(88)),
          ),
        ),
        const VerticalDivider(width: 1),
        const Expanded(flex: 3, child: SizedBox()),
      ],
    );
  }

  Widget _bone(double h) {
    return Container(
      height: h,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.borderLight.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18),
      ),
    );
  }
}

class MessagesMoreSheet {
  static Future<MessagesMenuAction?> show(BuildContext context) {
    return showModalBottomSheet<MessagesMenuAction>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.mark_email_read_outlined),
              title: const Text('Mark All Read'),
              onTap: () => Navigator.pop(ctx, MessagesMenuAction.markAllRead),
            ),
            ListTile(
              leading: const Icon(Icons.archive_outlined),
              title: const Text('Archive All'),
              onTap: () => Navigator.pop(ctx, MessagesMenuAction.archiveAll),
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Message Settings'),
              onTap: () => Navigator.pop(ctx, MessagesMenuAction.settings),
            ),
            ListTile(
              leading: const Icon(Icons.download_outlined),
              title: const Text('Export Conversations'),
              onTap: () => Navigator.pop(ctx, MessagesMenuAction.export),
            ),
          ],
        ),
      ),
    );
  }
}
