import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../applicant_details/applicant_details_screen.dart';
import '../applicants/data/applicants_data.dart';
import '../job_details/job_details_screen.dart';
import '../job_listings/data/job_listing_data.dart';
import '../messages/messages_screen.dart';
import '../schedule_interview/schedule_interview_screen.dart';
import 'data/notifications_data.dart';
import 'data/notifications_models.dart';
import 'widgets/notifications_app_bar.dart';
import 'widgets/notifications_empty_sheet.dart';
import 'widgets/notifications_list_widgets.dart';
import 'widgets/notifications_search_filters.dart';

/// Premium recruitment notifications hub for recruiters.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    this.onBackToDashboard,
  });

  final VoidCallback? onBackToDashboard;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();

  late List<NotificationItem> _notifications;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  NotificationFilter _filter = NotificationFilter.all;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _notifications = NotificationsData.allNotifications();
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
    _fadeController.dispose();
    super.dispose();
  }

  List<NotificationItem> get _filtered =>
      NotificationsData.filterItems(
        _notifications,
        _filter,
        _searchController.text,
      );

  Map<NotificationDateGroup, List<NotificationItem>> get _grouped =>
      NotificationsData.groupItems(_filtered);

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  void _markAllRead() {
    setState(() {
      _notifications = _notifications
          .map((n) => n.copyWith(isRead: true))
          .toList(growable: false);
    });
    _showMessage('All notifications marked as read.');
  }

  void _markRead(String id) {
    setState(() {
      final i = _notifications.indexWhere((n) => n.id == id);
      if (i != -1) _notifications[i] = _notifications[i].copyWith(isRead: true);
    });
  }

  void _markUnread(String id) {
    setState(() {
      final i = _notifications.indexWhere((n) => n.id == id);
      if (i != -1) {
        _notifications[i] = _notifications[i].copyWith(isRead: false);
      }
    });
  }

  void _archive(String id) {
    setState(() {
      final i = _notifications.indexWhere((n) => n.id == id);
      if (i != -1) {
        _notifications[i] =
            _notifications[i].copyWith(isArchived: true, isRead: true);
      }
    });
    _showMessage('Notification archived.');
  }

  void _delete(String id) {
    setState(() => _notifications.removeWhere((n) => n.id == id));
    _showMessage('Notification deleted.');
  }

  Future<void> _openSheet(NotificationItem item) async {
    final action = await NotificationsOptionsSheet.show(context, item);
    if (!mounted || action == null) return;
    switch (action) {
      case NotificationSheetAction.markRead:
        _markRead(item.id);
      case NotificationSheetAction.markUnread:
        _markUnread(item.id);
      case NotificationSheetAction.archive:
        _archive(item.id);
      case NotificationSheetAction.delete:
        _delete(item.id);
      case NotificationSheetAction.muteSimilar:
        _showMessage('Similar notifications muted.');
      case NotificationSheetAction.cancel:
        break;
    }
  }

  Future<void> _handleAction(NotificationItem item) async {
    _markRead(item.id);

    switch (item.action) {
      case NotificationActionType.viewApplicant:
      case NotificationActionType.viewCandidate:
      case NotificationActionType.viewDetails:
        final applicant = item.candidateName != null
            ? ApplicantsData.findByName(item.candidateName!) ??
                ApplicantsData.applicantsForJob('job-1').first
            : ApplicantsData.applicantsForJob('job-1').first;
        await Navigator.of(context).push(
          PageRouteBuilder<void>(
            pageBuilder: (_, __, ___) =>
                ApplicantDetailsScreen(applicant: applicant),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      case NotificationActionType.openSchedule:
      case NotificationActionType.scheduleInterview:
        await Navigator.of(context).push(
          PageRouteBuilder<void>(
            pageBuilder: (_, __, ___) => const ScheduleInterviewScreen(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      case NotificationActionType.reply:
        await Navigator.of(context).push(
          PageRouteBuilder<void>(
            pageBuilder: (_, __, ___) => const MessagesScreen(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      case NotificationActionType.viewJob:
        final job = JobListingData.sampleJobs().first;
        await Navigator.of(context).push(
          PageRouteBuilder<void>(
            pageBuilder: (_, __, ___) => JobDetailsScreen(job: job),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      case NotificationActionType.downloadResume:
        _showMessage('Downloading resume...');
      case NotificationActionType.dismiss:
        _archive(item.id);
    }
  }

  void _handleBack() {
    if (widget.onBackToDashboard != null) {
      widget.onBackToDashboard!();
    } else if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    final summary = NotificationsData.summary(_notifications);
    final isEmpty = filtered.isEmpty;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            NotificationsAppBar(
              onBack: _handleBack,
              onMarkAllRead: _markAllRead,
              onSettings: () => _showMessage('Notification settings opened.'),
            ),
            Expanded(
              child: _loading
                  ? const NotificationsSkeleton()
                  : FadeTransition(
                      opacity: _fadeAnimation,
                      child: RefreshIndicator(
                        color: AppColors.primary,
                        onRefresh: _bootstrap,
                        child: isEmpty
                            ? ListView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                children: [
                                  NotificationsSummaryCard(summary: summary),
                                  NotificationsSearchBar(
                                    controller: _searchController,
                                    onChanged: (_) => setState(() {}),
                                  ),
                                  NotificationsFilterChips(
                                    selected: _filter,
                                    onSelected: (f) =>
                                        setState(() => _filter = f),
                                  ),
                                  SizedBox(
                                    height:
                                        MediaQuery.sizeOf(context).height * 0.35,
                                    child: NotificationsEmptyState(
                                      onBack: _handleBack,
                                    ),
                                  ),
                                ],
                              )
                            : ListView(
                                physics: const AlwaysScrollableScrollPhysics(
                                  parent: BouncingScrollPhysics(),
                                ),
                                children: [
                                  NotificationsSummaryCard(summary: summary),
                                  NotificationsSearchBar(
                                    controller: _searchController,
                                    onChanged: (_) => setState(() {}),
                                  ),
                                  NotificationsFilterChips(
                                    selected: _filter,
                                    onSelected: (f) =>
                                        setState(() => _filter = f),
                                  ),
                                  NotificationsGroupedList(
                                    grouped: _grouped,
                                    onAction: _handleAction,
                                    onLongPress: _openSheet,
                                    onDismissRead: (item) => _markRead(item.id),
                                    onDismissDelete: (item) =>
                                        _delete(item.id),
                                  ),
                                ],
                              ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens notifications with a standard fade transition.
Future<void> openNotificationsScreen(
  BuildContext context, {
  VoidCallback? onBackToDashboard,
}) {
  return Navigator.of(context).push(
    PageRouteBuilder<void>(
      pageBuilder: (_, __, ___) => NotificationsScreen(
        onBackToDashboard: onBackToDashboard,
      ),
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
          child: child,
        );
      },
    ),
  );
}
