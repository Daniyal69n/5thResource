import 'package:flutter/material.dart';

import '../../applicants/data/applicants_models.dart';

/// Conversation list filters.
enum MessageFilter {
  all,
  unread,
  interviews,
  offers,
  shortlisted,
  archived,
}

extension MessageFilterLabel on MessageFilter {
  String get label => switch (this) {
        MessageFilter.all => 'All',
        MessageFilter.unread => 'Unread',
        MessageFilter.interviews => 'Interviews',
        MessageFilter.offers => 'Offers',
        MessageFilter.shortlisted => 'Shortlisted',
        MessageFilter.archived => 'Archived',
      };
}

/// Message delivery status.
enum MessageDeliveryStatus {
  sent,
  delivered,
  read,
}

/// Chat message sender.
enum MessageSender {
  recruiter,
  candidate,
}

/// Popup menu actions on a message.
enum MessageMenuAction {
  reply,
  forward,
  copy,
  delete,
  pin,
  markUnread,
}

/// App bar / header more menu.
enum MessagesMenuAction {
  markAllRead,
  archiveAll,
  settings,
  export,
  dismiss,
}

/// A single chat message.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    required this.time,
    required this.status,
    this.isDateDivider = false,
    this.dateLabel,
    this.attachment,
  });

  final String id;
  final MessageSender sender;
  final String text;
  final String time;
  final MessageDeliveryStatus status;
  final bool isDateDivider;
  final String? dateLabel;
  final MessageAttachment? attachment;

  bool get isRecruiter => sender == MessageSender.recruiter;
}

/// File attachment in chat.
class MessageAttachment {
  const MessageAttachment({
    required this.id,
    required this.name,
    required this.sizeLabel,
    required this.typeLabel,
    required this.icon,
    required this.color,
  });

  final String id;
  final String name;
  final String sizeLabel;
  final String typeLabel;
  final IconData icon;
  final Color color;
}

/// Conversation thread in the left panel.
class ConversationThread {
  const ConversationThread({
    required this.id,
    required this.candidate,
    required this.lastMessage,
    required this.timeLabel,
    required this.unreadCount,
    required this.isOnline,
    required this.isTyping,
    required this.isArchived,
    required this.category,
    required this.interviewDate,
    required this.messages,
    required this.activity,
    required this.attachments,
  });

  final String id;
  final ApplicantRecord candidate;
  final String lastMessage;
  final String timeLabel;
  final int unreadCount;
  final bool isOnline;
  final bool isTyping;
  final bool isArchived;
  final MessageFilter category;
  final String? interviewDate;
  final List<ChatMessage> messages;
  final List<MessageActivityEntry> activity;
  final List<MessageAttachment> attachments;

  ConversationThread copyWith({
    String? lastMessage,
    String? timeLabel,
    int? unreadCount,
    bool? isTyping,
    bool? isOnline,
    List<ChatMessage>? messages,
  }) {
    return ConversationThread(
      id: id,
      candidate: candidate,
      lastMessage: lastMessage ?? this.lastMessage,
      timeLabel: timeLabel ?? this.timeLabel,
      unreadCount: unreadCount ?? this.unreadCount,
      isOnline: isOnline ?? this.isOnline,
      isTyping: isTyping ?? this.isTyping,
      isArchived: isArchived,
      category: category,
      interviewDate: interviewDate,
      messages: messages ?? this.messages,
      activity: activity,
      attachments: attachments,
    );
  }
}

/// Timeline entry for conversation info.
class MessageActivityEntry {
  const MessageActivityEntry({
    required this.label,
    required this.when,
    required this.icon,
    required this.color,
    this.completed = true,
  });

  final String label;
  final String when;
  final IconData icon;
  final Color color;
  final bool completed;
}

/// Quick reply suggestion.
class QuickReply {
  const QuickReply({required this.id, required this.label});

  final String id;
  final String label;
}
