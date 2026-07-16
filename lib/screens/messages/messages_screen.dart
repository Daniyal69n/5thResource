import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../applicant_details/applicant_details_screen.dart';
import '../resume_viewer/resume_viewer_screen.dart';
import '../notifications/notifications_screen.dart';
import 'data/messages_data.dart';
import 'data/messages_models.dart';
import 'widgets/messages_chat_widgets.dart';
import 'widgets/messages_conversation_list.dart';
import 'widgets/messages_header_widgets.dart';
import 'widgets/messages_input_info_widgets.dart';

/// Premium enterprise messaging screen for recruiters.
class MessagesScreen extends StatefulWidget {
  const MessagesScreen({
    super.key,
    this.onBack,
    this.onProfile,
  });

  final VoidCallback? onBack;
  final VoidCallback? onProfile;

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen>
    with SingleTickerProviderStateMixin {
  static const double _splitBreakpoint = 720;

  final _searchController = TextEditingController();
  final _messageController = TextEditingController();

  late List<ConversationThread> _threads;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  MessageFilter _filter = MessageFilter.all;
  String? _selectedId;
  bool _loading = true;
  bool _mobileShowChat = false;

  @override
  void initState() {
    super.initState();
    _threads = MessagesData.allConversations();
    _selectedId = _threads.first.id;

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );

    _bootstrap();
  }

  Future<void> _bootstrap() async {
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _loading = false);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _messageController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  List<ConversationThread> get _filteredThreads =>
      MessagesData.filterThreads(_threads, _filter, _searchController.text);

  ConversationThread? get _selectedThread {
    if (_selectedId == null) return null;
    try {
      return _threads.firstWhere((t) => t.id == _selectedId);
    } catch (_) {
      return null;
    }
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  void _selectThread(ConversationThread thread) {
    setState(() {
      _selectedId = thread.id;
      _mobileShowChat = true;
      final index = _threads.indexWhere((t) => t.id == thread.id);
      if (index != -1) {
        _threads[index] = thread.copyWith(unreadCount: 0);
      }
    });
  }

  void _sendMessage([String? text]) {
    final body = (text ?? _messageController.text).trim();
    if (body.isEmpty || _selectedId == null) return;

    final now = TimeOfDay.now();
    final timeLabel =
        '${now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod}:${now.minute.toString().padLeft(2, '0')} ${now.period == DayPeriod.am ? 'AM' : 'PM'}';

    setState(() {
      final index = _threads.indexWhere((t) => t.id == _selectedId);
      if (index == -1) return;
      final thread = _threads[index];
      final newMsg = ChatMessage(
        id: 'm-${DateTime.now().millisecondsSinceEpoch}',
        sender: MessageSender.recruiter,
        text: body,
        time: timeLabel,
        status: MessageDeliveryStatus.sent,
      );
      _threads[index] = thread.copyWith(
        messages: [...thread.messages, newMsg],
        lastMessage: body,
        timeLabel: timeLabel,
      );
      _messageController.clear();
    });
  }

  void _handleQuickReply(QuickReply reply) {
    _messageController.text = switch (reply.id) {
      'qr-1' =>
        'You are invited for an interview. Please confirm your availability.',
      'qr-2' => 'Thank you for your interest in joining 5TH Resource.',
      'qr-3' => 'Congratulations! Your application has progressed to the next stage.',
      'qr-4' => 'Could you please upload your latest resume?',
      'qr-5' => 'Please find the offer letter attached for your review.',
      'qr-6' => 'Following up on your application. Please let us know if you have any questions.',
      _ => reply.label,
    };
  }

  void _handleMessageAction(ChatMessage message, MessageMenuAction action) {
    switch (action) {
      case MessageMenuAction.copy:
        _showMessage('Message copied.');
      case MessageMenuAction.reply:
        _messageController.text = 'Re: ${message.text}';
      case MessageMenuAction.forward:
        _showMessage('Message forwarded.');
      case MessageMenuAction.delete:
        _showMessage('Message deleted.');
      case MessageMenuAction.pin:
        _showMessage('Message pinned.');
      case MessageMenuAction.markUnread:
        _showMessage('Marked as unread.');
    }
  }

  Future<void> _openMoreMenu() async {
    final action = await MessagesMoreSheet.show(context);
    switch (action) {
      case MessagesMenuAction.markAllRead:
        setState(() {
          _threads = _threads
              .map((t) => t.copyWith(unreadCount: 0))
              .toList(growable: false);
        });
        _showMessage('All conversations marked as read.');
      case MessagesMenuAction.archiveAll:
        _showMessage('Conversations archived.');
      case MessagesMenuAction.settings:
        _showMessage('Message settings opened.');
      case MessagesMenuAction.export:
        _showMessage('Conversations exported.');
      case MessagesMenuAction.dismiss:
      case null:
        break;
    }
  }

  Future<void> _openProfile() async {
    final thread = _selectedThread;
    if (thread == null) return;
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) =>
            ApplicantDetailsScreen(applicant: thread.candidate),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  Future<void> _openResume() async {
    final thread = _selectedThread;
    if (thread == null) return;
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) =>
            ResumeViewerScreen(applicant: thread.candidate),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= _splitBreakpoint;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: _loading
            ? const MessagesSkeleton()
            : FadeTransition(
                opacity: _fadeAnimation,
                child: isWide
                    ? _buildSplitLayout(showInfoSidebar: width >= 1000)
                    : _buildMobileLayout(),
              ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    if (_mobileShowChat && _selectedThread != null) {
      return _buildChatPane(
        showBack: true,
        onBack: () => setState(() => _mobileShowChat = false),
        showInfoSidebar: false,
      );
    }
    return _buildListPane(showAppBar: true);
  }

  Widget _buildSplitLayout({required bool showInfoSidebar}) {
    return Row(
      children: [
        SizedBox(
          width: 340,
          child: _buildListPane(showAppBar: true),
        ),
        const VerticalDivider(width: 1, color: AppColors.borderLight),
        Expanded(
          child: _selectedThread == null
              ? const MessagesEmptyState()
              : _buildChatPane(
                  showBack: false,
                  showInfoSidebar: showInfoSidebar,
                ),
        ),
      ],
    );
  }

  Widget _buildListPane({required bool showAppBar}) {
    return Column(
      children: [
        if (showAppBar)
          MessagesAppBar(
            onSearch: () => _showMessage('Search focused.'),
            onNotifications: () => openNotificationsScreen(context),
            onMore: _openMoreMenu,
          ),
        MessagesSearchBar(
          controller: _searchController,
          onChanged: (_) => setState(() {}),
          onFilter: () => _showMessage('Advanced filters opened.'),
        ),
        const SizedBox(height: 8),
        MessagesFilterChips(
          selected: _filter,
          onSelected: (f) => setState(() => _filter = f),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: MessagesConversationList(
            threads: _filteredThreads,
            selectedId: _selectedId,
            onSelect: _selectThread,
          ),
        ),
      ],
    );
  }

  Widget _buildChatPane({
    required bool showBack,
    VoidCallback? onBack,
    required bool showInfoSidebar,
  }) {
    final thread = _selectedThread!;

    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              MessagesChatHeader(
                thread: thread,
                showBack: showBack,
                onBack: onBack,
                onCall: () => _showMessage('Starting voice call...'),
                onVideoCall: () => _showMessage('Starting video call...'),
                onMore: () => _showMessage('Chat options opened.'),
              ),
              Expanded(
                child: MessagesChatArea(
                  messages: thread.messages,
                  isTyping: thread.isTyping,
                  onMessageAction: _handleMessageAction,
                ),
              ),
              MessagesQuickReplies(onSelected: _handleQuickReply),
              MessagesInputBar(
                controller: _messageController,
                onSend: () => _sendMessage(),
                onEmoji: () => _showMessage('Emoji picker opened.'),
                onAttachment: () => _showMessage('Attachment picker opened.'),
                onDocument: () => _showMessage('Document picker opened.'),
                onResume: () => _openResume(),
                onCamera: () => _showMessage('Camera opened.'),
              ),
            ],
          ),
        ),
        if (showInfoSidebar)
          SizedBox(
            width: 280,
            child: MessagesInfoSidebar(
              thread: thread,
              onResume: _openResume,
              onProfile: _openProfile,
              onDownloadAttachment: (a) =>
                  _showMessage('Downloading ${a.name}...'),
            ),
          ),
      ],
    );
  }
}
