import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../applicants/data/applicants_data.dart';
import '../../applicants/data/applicants_models.dart';
import '../../dashboard/data/dashboard_models.dart';
import 'messages_models.dart';

/// Static copy and mock messaging data.
abstract final class MessagesData {
  static const String screenTitle = 'Messages';
  static const String screenSubtitle = 'Recruitment Conversations';
  static const String searchHint =
      'Search candidates, conversations or messages...';
  static const String inputHint = 'Type a message...';
  static const String emptyTitle = 'Select a Conversation';
  static const String emptySubtitle =
      'Choose a candidate to start messaging.';
  static const String infoTitle = 'Conversation Information';
  static const String activityTitle = 'Recent Activity';
  static const String quickRepliesTitle = 'Quick Replies';
  static const String attachmentsTitle = 'Shared Attachments';

  static const quickReplies = [
    QuickReply(id: 'qr-1', label: 'Interview Invitation'),
    QuickReply(id: 'qr-2', label: 'Thank You'),
    QuickReply(id: 'qr-3', label: 'Congratulations'),
    QuickReply(id: 'qr-4', label: 'Please Upload Resume'),
    QuickReply(id: 'qr-5', label: 'Offer Letter'),
    QuickReply(id: 'qr-6', label: 'Follow Up'),
  ];

  static const filters = [
    MessageFilter.all,
    MessageFilter.unread,
    MessageFilter.interviews,
    MessageFilter.offers,
    MessageFilter.shortlisted,
    MessageFilter.archived,
  ];

  static List<ConversationThread> allConversations() {
    final applicants = ApplicantsData.applicantsForJob('job-1');
    return [
      _threadAli(applicants),
      _threadSara(applicants),
      _threadAhmed(applicants),
      _threadFatima(applicants),
      _threadUsman(applicants),
      _threadArchived(),
    ];
  }

  static ConversationThread _threadAli(List<ApplicantRecord> applicants) {
    final candidate = applicants.firstWhere((a) => a.name == 'Ali Hassan');
    return ConversationThread(
      id: 'conv-1',
      candidate: candidate.copyWith(status: ApplicantStatus.shortlisted),
      lastMessage: 'Thank you for scheduling the interview.',
      timeLabel: '10:45 AM',
      unreadCount: 3,
      isOnline: true,
      isTyping: false,
      isArchived: false,
      category: MessageFilter.shortlisted,
      interviewDate: '22 July 2026',
      messages: const [
        ChatMessage(
          id: 'd-1',
          sender: MessageSender.recruiter,
          text: '',
          time: '',
          status: MessageDeliveryStatus.read,
          isDateDivider: true,
          dateLabel: 'Today',
        ),
        ChatMessage(
          id: 'm-1',
          sender: MessageSender.recruiter,
          text:
              'Hello Ali, congratulations! Your profile has been shortlisted.',
          time: '10:30 AM',
          status: MessageDeliveryStatus.read,
        ),
        ChatMessage(
          id: 'm-2',
          sender: MessageSender.candidate,
          text: 'Thank you. Looking forward to the interview.',
          time: '10:35 AM',
          status: MessageDeliveryStatus.read,
        ),
        ChatMessage(
          id: 'm-3',
          sender: MessageSender.recruiter,
          text: 'Please confirm your availability for Monday at 10:00 AM.',
          time: '10:40 AM',
          status: MessageDeliveryStatus.delivered,
        ),
        ChatMessage(
          id: 'm-4',
          sender: MessageSender.candidate,
          text: 'Thank you for scheduling the interview.',
          time: '10:45 AM',
          status: MessageDeliveryStatus.read,
        ),
      ],
      activity: const [
        MessageActivityEntry(
          label: 'Applied',
          when: '18 Jul 2026',
          icon: Icons.person_add_outlined,
          color: AppColors.primary,
        ),
        MessageActivityEntry(
          label: 'Resume Reviewed',
          when: '19 Jul 2026',
          icon: Icons.description_outlined,
          color: AppColors.info,
        ),
        MessageActivityEntry(
          label: 'Shortlisted',
          when: '20 Jul 2026',
          icon: Icons.star_outline_rounded,
          color: AppColors.warning,
        ),
        MessageActivityEntry(
          label: 'Interview Scheduled',
          when: '22 Jul 2026',
          icon: Icons.event_outlined,
          color: AppColors.accentOrange,
        ),
        MessageActivityEntry(
          label: 'Message Sent',
          when: 'Today',
          icon: Icons.send_outlined,
          color: AppColors.primaryLight,
        ),
      ],
      attachments: _sharedAttachments(),
    );
  }

  static ConversationThread _threadSara(List<ApplicantRecord> applicants) {
    final candidate = applicants.firstWhere((a) => a.name == 'Sara Khan');
    return ConversationThread(
      id: 'conv-2',
      candidate: candidate,
      lastMessage: 'Looking forward to the interview.',
      timeLabel: 'Yesterday',
      unreadCount: 0,
      isOnline: false,
      isTyping: false,
      isArchived: false,
      category: MessageFilter.interviews,
      interviewDate: '24 July 2026',
      messages: const [
        ChatMessage(
          id: 'd-2',
          sender: MessageSender.recruiter,
          text: '',
          time: '',
          status: MessageDeliveryStatus.read,
          isDateDivider: true,
          dateLabel: 'Yesterday',
        ),
        ChatMessage(
          id: 'm-5',
          sender: MessageSender.recruiter,
          text:
              'Hi Sara, your technical interview is scheduled for Thursday.',
          time: '3:15 PM',
          status: MessageDeliveryStatus.read,
        ),
        ChatMessage(
          id: 'm-6',
          sender: MessageSender.candidate,
          text: 'Looking forward to the interview.',
          time: '4:20 PM',
          status: MessageDeliveryStatus.read,
        ),
      ],
      activity: const [
        MessageActivityEntry(
          label: 'Applied',
          when: '15 Jul 2026',
          icon: Icons.person_add_outlined,
          color: AppColors.primary,
        ),
        MessageActivityEntry(
          label: 'Interview Scheduled',
          when: '24 Jul 2026',
          icon: Icons.event_outlined,
          color: AppColors.accentOrange,
        ),
      ],
      attachments: _sharedAttachments().take(2).toList(),
    );
  }

  static ConversationThread _threadAhmed(List<ApplicantRecord> applicants) {
    final candidate = applicants.firstWhere((a) => a.name == 'Ahmed Raza');
    return ConversationThread(
      id: 'conv-3',
      candidate: candidate,
      lastMessage: 'Resume Updated',
      timeLabel: '2 Days Ago',
      unreadCount: 0,
      isOnline: true,
      isTyping: true,
      isArchived: false,
      category: MessageFilter.shortlisted,
      interviewDate: null,
      messages: const [
        ChatMessage(
          id: 'm-7',
          sender: MessageSender.candidate,
          text: 'I have updated my resume with the latest project details.',
          time: 'Mon 2:00 PM',
          status: MessageDeliveryStatus.read,
        ),
        ChatMessage(
          id: 'm-8',
          sender: MessageSender.recruiter,
          text: 'Thanks Ahmed, we will review it shortly.',
          time: 'Mon 3:30 PM',
          status: MessageDeliveryStatus.read,
        ),
      ],
      activity: const [
        MessageActivityEntry(
          label: 'Shortlisted',
          when: '17 Jul 2026',
          icon: Icons.star_outline_rounded,
          color: AppColors.warning,
        ),
      ],
      attachments: const [
        MessageAttachment(
          id: 'att-r',
          name: 'Ahmed_Raza_Resume.pdf',
          sizeLabel: '412 KB',
          typeLabel: 'Resume',
          icon: Icons.picture_as_pdf_outlined,
          color: AppColors.error,
        ),
      ],
    );
  }

  static ConversationThread _threadFatima(List<ApplicantRecord> applicants) {
    final candidate = applicants.firstWhere((a) => a.name == 'Fatima Noor');
    return ConversationThread(
      id: 'conv-4',
      candidate: candidate,
      lastMessage: 'Could you share the job description?',
      timeLabel: '3 Days Ago',
      unreadCount: 1,
      isOnline: false,
      isTyping: false,
      isArchived: false,
      category: MessageFilter.all,
      interviewDate: null,
      messages: const [
        ChatMessage(
          id: 'm-9',
          sender: MessageSender.candidate,
          text: 'Could you share the job description?',
          time: 'Fri 11:00 AM',
          status: MessageDeliveryStatus.delivered,
        ),
      ],
      activity: const [
        MessageActivityEntry(
          label: 'Applied',
          when: '16 Jul 2026',
          icon: Icons.person_add_outlined,
          color: AppColors.primary,
        ),
      ],
      attachments: const [],
    );
  }

  static ConversationThread _threadUsman(List<ApplicantRecord> applicants) {
    final candidate = applicants.firstWhere((a) => a.name == 'Usman Ali');
    return ConversationThread(
      id: 'conv-5',
      candidate: candidate.copyWith(status: ApplicantStatus.hired),
      lastMessage: 'Offer letter accepted. Thank you!',
      timeLabel: '1 Week Ago',
      unreadCount: 0,
      isOnline: false,
      isTyping: false,
      isArchived: false,
      category: MessageFilter.offers,
      interviewDate: null,
      messages: const [
        ChatMessage(
          id: 'm-10',
          sender: MessageSender.recruiter,
          text: 'Congratulations! Please find the offer letter attached.',
          time: 'Mon 9:00 AM',
          status: MessageDeliveryStatus.read,
          attachment: MessageAttachment(
            id: 'att-offer',
            name: 'Offer_Letter_Usman_Ali.pdf',
            sizeLabel: '198 KB',
            typeLabel: 'Offer Letter',
            icon: Icons.mail_outline_rounded,
            color: AppColors.primary,
          ),
        ),
        ChatMessage(
          id: 'm-11',
          sender: MessageSender.candidate,
          text: 'Offer letter accepted. Thank you!',
          time: 'Mon 11:30 AM',
          status: MessageDeliveryStatus.read,
        ),
      ],
      activity: const [
        MessageActivityEntry(
          label: 'Offer Sent',
          when: '10 Jul 2026',
          icon: Icons.mail_outline_rounded,
          color: AppColors.primary,
        ),
        MessageActivityEntry(
          label: 'Hired',
          when: '12 Jul 2026',
          icon: Icons.verified_outlined,
          color: AppColors.success,
        ),
      ],
      attachments: const [
        MessageAttachment(
          id: 'att-offer',
          name: 'Offer_Letter_Usman_Ali.pdf',
          sizeLabel: '198 KB',
          typeLabel: 'Offer Letter',
          icon: Icons.mail_outline_rounded,
          color: AppColors.primary,
        ),
      ],
    );
  }

  static ConversationThread _threadArchived() {
    return ConversationThread(
      id: 'conv-6',
      candidate: ApplicantRecord(
        id: 'app-archived',
        name: 'Hina Malik',
        initials: 'HM',
        position: 'Junior Developer',
        experience: '2 Years Experience',
        experienceYears: 2,
        company: 'StartUp Hub',
        location: 'Islamabad',
        appliedDate: '2 Weeks Ago',
        expectedSalary: 'PKR 200,000',
        matchScore: 72,
        status: ApplicantStatus.rejected,
        avatarColor: AppColors.textGrey,
        email: 'hina.malik@email.com',
        skills: const ['Dart'],
        education: "Bachelor's Degree",
        availability: 'Immediate',
        match: const ApplicantMatchBreakdown(
          overall: 72,
          skills: 70,
          experience: 68,
          education: 80,
        ),
        activity: const [],
      ),
      lastMessage: 'Thank you for your interest.',
      timeLabel: '2 Weeks Ago',
      unreadCount: 0,
      isOnline: false,
      isTyping: false,
      isArchived: true,
      category: MessageFilter.archived,
      interviewDate: null,
      messages: const [
        ChatMessage(
          id: 'm-12',
          sender: MessageSender.recruiter,
          text: 'Thank you for your interest.',
          time: '2 Weeks Ago',
          status: MessageDeliveryStatus.read,
        ),
      ],
      activity: const [],
      attachments: const [],
    );
  }

  static List<MessageAttachment> _sharedAttachments() => const [
        MessageAttachment(
          id: 'att-1',
          name: 'Senior_Flutter_Developer_JD.pdf',
          sizeLabel: '356 KB',
          typeLabel: 'Job Description',
          icon: Icons.description_outlined,
          color: AppColors.primary,
        ),
        MessageAttachment(
          id: 'att-2',
          name: 'Interview_Schedule.pdf',
          sizeLabel: '124 KB',
          typeLabel: 'Interview Schedule',
          icon: Icons.event_note_outlined,
          color: AppColors.info,
        ),
        MessageAttachment(
          id: 'att-3',
          name: '5TH_Resource_Brochure.pdf',
          sizeLabel: '2.1 MB',
          typeLabel: 'Company Brochure',
          icon: Icons.business_outlined,
          color: AppColors.accentOrange,
        ),
        MessageAttachment(
          id: 'att-4',
          name: 'Evaluation_Form.docx',
          sizeLabel: '89 KB',
          typeLabel: 'Evaluation Form',
          icon: Icons.fact_check_outlined,
          color: AppColors.success,
        ),
      ];

  static List<ConversationThread> filterThreads(
    List<ConversationThread> threads,
    MessageFilter filter,
    String query,
  ) {
    var list = List<ConversationThread>.from(threads);
    final q = query.trim().toLowerCase();

    if (q.isNotEmpty) {
      list = list
          .where(
            (t) =>
                t.candidate.name.toLowerCase().contains(q) ||
                t.candidate.position.toLowerCase().contains(q) ||
                t.lastMessage.toLowerCase().contains(q),
          )
          .toList();
    }

    switch (filter) {
      case MessageFilter.all:
        list = list.where((t) => !t.isArchived).toList();
      case MessageFilter.unread:
        list = list.where((t) => t.unreadCount > 0 && !t.isArchived).toList();
      case MessageFilter.interviews:
        list = list
            .where((t) => t.category == MessageFilter.interviews && !t.isArchived)
            .toList();
      case MessageFilter.offers:
        list = list
            .where((t) => t.category == MessageFilter.offers && !t.isArchived)
            .toList();
      case MessageFilter.shortlisted:
        list = list
            .where(
              (t) => t.category == MessageFilter.shortlisted && !t.isArchived,
            )
            .toList();
      case MessageFilter.archived:
        list = list.where((t) => t.isArchived).toList();
    }
    return list;
  }

  static String statusLabel(ApplicantStatus status) => switch (status) {
        ApplicantStatus.reviewed => 'Reviewed',
        ApplicantStatus.shortlisted => 'Shortlisted',
        ApplicantStatus.interviewScheduled => 'Interview Scheduled',
        ApplicantStatus.rejected => 'Rejected',
        ApplicantStatus.hired => 'Hired',
      };

  static String deliveryIcon(MessageDeliveryStatus status) => switch (status) {
        MessageDeliveryStatus.sent => '✓',
        MessageDeliveryStatus.delivered => '✓✓',
        MessageDeliveryStatus.read => '✓✓',
      };
}
