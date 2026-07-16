import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/messages_data.dart';
import '../data/messages_models.dart';

class MessagesChatHeader extends StatelessWidget {
  const MessagesChatHeader({
    super.key,
    required this.thread,
    required this.onCall,
    required this.onVideoCall,
    required this.onMore,
    this.showBack = false,
    this.onBack,
  });

  final ConversationThread thread;
  final VoidCallback onCall;
  final VoidCallback onVideoCall;
  final VoidCallback onMore;
  final bool showBack;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final c = thread.candidate;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(8, 10, 12, 10),
      decoration: const BoxDecoration(
        color: AppColors.surfaceLight,
        border: Border(bottom: BorderSide(color: AppColors.borderLight)),
      ),
      child: Row(
        children: [
          if (showBack)
            IconButton(
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back_rounded),
            ),
          Hero(
            tag: 'msg-avatar-${thread.id}',
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: c.avatarColor.withValues(alpha: 0.15),
                  child: Text(
                    c.initials,
                    style: TextStyle(
                      color: c.avatarColor,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (thread.isOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.surfaceLight,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.name,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  c.position,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textGrey,
                  ),
                ),
                Text(
                  thread.isOnline ? 'Online' : 'Offline',
                  style: textTheme.bodySmall?.copyWith(
                    color: thread.isOnline
                        ? AppColors.success
                        : AppColors.textGrey,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onCall,
            icon: const Icon(Icons.call_outlined),
            color: AppColors.primary,
          ),
          IconButton(
            onPressed: onVideoCall,
            icon: const Icon(Icons.videocam_outlined),
            color: AppColors.primary,
          ),
          IconButton(
            onPressed: onMore,
            icon: const Icon(Icons.more_vert_rounded),
            color: AppColors.textDark,
          ),
        ],
      ),
    );
  }
}

class MessagesChatArea extends StatelessWidget {
  const MessagesChatArea({
    super.key,
    required this.messages,
    required this.isTyping,
    required this.onMessageAction,
  });

  final List<ChatMessage> messages;
  final bool isTyping;
  final void Function(ChatMessage message, MessageMenuAction action)
      onMessageAction;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      itemCount: messages.length + (isTyping ? 1 : 0),
      itemBuilder: (context, i) {
        if (isTyping && i == messages.length) {
          return const Padding(
            padding: EdgeInsets.only(top: 8, bottom: 8),
            child: _TypingBubble(),
          );
        }
        final msg = messages[i];
        if (msg.isDateDivider) {
          return _DateDivider(label: msg.dateLabel ?? 'Today');
        }
        return _MessageBubble(
          message: msg,
          onAction: (action) => onMessageAction(msg, action),
        );
      },
    );
  }
}

class _DateDivider extends StatelessWidget {
  const _DateDivider({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          const Expanded(child: Divider(color: AppColors.borderLight)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textGrey,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          const Expanded(child: Divider(color: AppColors.borderLight)),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.onAction,
  });

  final ChatMessage message;
  final ValueChanged<MessageMenuAction> onAction;

  @override
  Widget build(BuildContext context) {
    final isRecruiter = message.isRecruiter;
    final textTheme = Theme.of(context).textTheme;

    return Align(
      alignment: isRecruiter ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: () => _showMenu(context),
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.72,
          ),
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
          decoration: BoxDecoration(
            gradient: isRecruiter ? AppColors.primaryGradient : null,
            color: isRecruiter ? null : AppColors.surfaceLight,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(18),
              topRight: const Radius.circular(18),
              bottomLeft: Radius.circular(isRecruiter ? 18 : 4),
              bottomRight: Radius.circular(isRecruiter ? 4 : 18),
            ),
            border: isRecruiter
                ? null
                : Border.all(color: AppColors.borderLight),
            boxShadow: isRecruiter
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : const [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (message.attachment != null) ...[
                _AttachmentChip(attachment: message.attachment!),
                const SizedBox(height: 8),
              ],
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  message.text,
                  style: textTheme.bodyMedium?.copyWith(
                    color: isRecruiter
                        ? AppColors.onPrimary
                        : AppColors.textDark,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    message.time,
                    style: TextStyle(
                      fontSize: 10,
                      color: isRecruiter
                          ? AppColors.onPrimary.withValues(alpha: 0.8)
                          : AppColors.textGrey,
                    ),
                  ),
                  if (isRecruiter) ...[
                    const SizedBox(width: 4),
                    Text(
                      MessagesData.deliveryIcon(message.status),
                      style: TextStyle(
                        fontSize: 10,
                        color: message.status == MessageDeliveryStatus.read
                            ? AppColors.info
                            : AppColors.onPrimary.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: MessageMenuAction.values.map((action) {
            return ListTile(
              title: Text(_actionLabel(action)),
              onTap: () {
                Navigator.pop(ctx);
                onAction(action);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  String _actionLabel(MessageMenuAction action) => switch (action) {
        MessageMenuAction.reply => 'Reply',
        MessageMenuAction.forward => 'Forward',
        MessageMenuAction.copy => 'Copy',
        MessageMenuAction.delete => 'Delete',
        MessageMenuAction.pin => 'Pin',
        MessageMenuAction.markUnread => 'Mark Unread',
      };
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.attachment});

  final MessageAttachment attachment;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.onPrimary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(attachment.icon, color: AppColors.onPrimary, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attachment.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                Text(
                  attachment.sizeLabel,
                  style: TextStyle(
                    color: AppColors.onPrimary.withValues(alpha: 0.75),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.download_outlined, color: AppColors.onPrimary, size: 18),
        ],
      ),
    );
  }
}

class _TypingBubble extends StatefulWidget {
  const _TypingBubble();

  @override
  State<_TypingBubble> createState() => _TypingBubbleState();
}

class _TypingBubbleState extends State<_TypingBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                final active = (_controller.value * 3).floor() == i;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: active
                        ? AppColors.primary
                        : AppColors.primary.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}
