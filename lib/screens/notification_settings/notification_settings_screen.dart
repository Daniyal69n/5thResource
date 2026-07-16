import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gradient_button.dart';
import '../settings/widgets/settings_shared.dart';
import 'data/notification_settings_data.dart';
import 'data/notification_settings_models.dart';
import 'widgets/notification_settings_dialogs.dart';
import 'widgets/notification_settings_widgets.dart';

/// Premium notification preferences screen for recruiters and administrators.
class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({
    super.key,
    this.onBack,
    this.onNavigateToTab,
  });

  final VoidCallback? onBack;
  final ValueChanged<int>? onNavigateToTab;

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  late Map<String, bool> _values;
  bool _masterEnabled = true;
  bool _quietHoursEnabled = false;
  bool _isSaving = false;
  String? _saveStatus;

  TimeOfDay _quietStart = const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay _quietEnd = const TimeOfDay(hour: 8, minute: 0);

  NotificationSound _sound = NotificationSound.defaultSound;
  NotificationDigestFrequency _digest = NotificationDigestFrequency.instant;
  double _volume = 0.75;

  static const int _bottomNavIndex = 4;

  @override
  void initState() {
    super.initState();
    _values = NotificationSettingsData.defaultToggleValues();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _markChanged() {
    setState(() => _saveStatus = 'Unsaved changes');
  }

  void _setToggle(String id, bool value) {
    setState(() => _values[id] = value);
    _markChanged();
  }

  void _setMaster(bool value) {
    setState(() => _masterEnabled = value);
    _markChanged();
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  Future<void> _pickTime({required bool isStart}) async {
    final initial = isStart ? _quietStart : _quietEnd;
    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(
                primary: AppColors.primary,
              ),
        ),
        child: child!,
      ),
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _quietStart = picked;
      } else {
        _quietEnd = picked;
      }
    });
    _markChanged();
  }

  Future<void> _saveSettings() async {
    setState(() {
      _isSaving = true;
      _saveStatus = 'Saving...';
    });
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {
      _isSaving = false;
      _saveStatus = 'All changes saved';
    });
    await NotificationSettingsDialogs.showSuccess(
      context: context,
      onContinue: () {
        Navigator.of(context).pop();
        Navigator.of(context).maybePop();
      },
      onBackToSettings: () => Navigator.of(context).pop(),
    );
  }

  Future<void> _resetSettings() async {
    final confirmed = await NotificationSettingsDialogs.showResetConfirm(context);
    if (confirmed != true || !mounted) return;
    setState(() {
      _values = NotificationSettingsData.defaultToggleValues();
      _masterEnabled = true;
      _quietHoursEnabled = false;
      _quietStart = const TimeOfDay(hour: 22, minute: 0);
      _quietEnd = const TimeOfDay(hour: 8, minute: 0);
      _sound = NotificationSound.defaultSound;
      _digest = NotificationDigestFrequency.instant;
      _volume = 0.75;
      _saveStatus = 'Reset to defaults';
    });
  }

  void _onBottomNavTap(int index) {
    if (index == _bottomNavIndex) return;
    widget.onNavigateToTab?.call(index);
    Navigator.of(context).maybePop();
  }

  Widget _sectionPadding(Widget child, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: child,
    );
  }

  Widget _toggleListSection({
    required String title,
    required List<NotificationToggleItem> items,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SettingsCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ),
            for (var i = 0; i < items.length; i++)
              Opacity(
                opacity: _masterEnabled ? 1 : 0.45,
                child: SettingsToggleTile(
                  title: items[i].title,
                  subtitle: items[i].subtitle,
                  icon: items[i].icon,
                  value: _values[items[i].id] ?? items[i].defaultValue,
                  showDivider: i < items.length - 1,
                  onChanged: _masterEnabled
                      ? (v) => _setToggle(items[i].id, v)
                      : null,
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: NotificationSettingsAppBar(
                  onBack: widget.onBack,
                  onSave: _saveSettings,
                  isSaving: _isSaving,
                  saveStatus: _saveStatus,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              const SliverToBoxAdapter(child: NotificationSettingsHeader()),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              SliverToBoxAdapter(
                child: NotificationMasterControl(
                  enabled: _masterEnabled,
                  onChanged: _setMaster,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
              ...NotificationSettingsData.groups.map((group) {
                return SliverToBoxAdapter(
                  child: _sectionPadding(
                    NotificationExpandableGroup(
                      group: group,
                      values: _values,
                      enabled: _masterEnabled,
                      onChanged: _setToggle,
                    ),
                    0,
                  ),
                );
              }),
              SliverToBoxAdapter(
                child: _sectionPadding(
                  SettingsCard(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quiet Hours',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SettingsToggleTile(
                          title: 'Enable Quiet Hours',
                          subtitle: 'Mute non-critical notifications',
                          icon: Icons.bedtime_outlined,
                          value: _quietHoursEnabled,
                          showDivider: false,
                          onChanged: (v) {
                            setState(() => _quietHoursEnabled = v);
                            _markChanged();
                          },
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _TimePickerTile(
                                label: 'Start Time',
                                value: _formatTime(_quietStart),
                                onTap: () => _pickTime(isStart: true),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _TimePickerTile(
                                label: 'End Time',
                                value: _formatTime(_quietEnd),
                                onTap: () => _pickTime(isStart: false),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          NotificationSettingsData.quietHoursHelper,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textGrey,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  0,
                ),
              ),
              SliverToBoxAdapter(
                child: _toggleListSection(
                  title: 'Recruiter Reminder',
                  items: NotificationSettingsData.interviewRemindersRecruiter,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
              SliverToBoxAdapter(
                child: _toggleListSection(
                  title: 'Candidate Reminder',
                  items: NotificationSettingsData.interviewRemindersCandidate,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
              SliverToBoxAdapter(
                child: _sectionPadding(
                  SettingsCard(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sound & Vibration',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 14),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.music_note_outlined),
                          title: const Text('Notification Sound'),
                          trailing: DropdownButton<NotificationSound>(
                            value: _sound,
                            underline: const SizedBox.shrink(),
                            items: NotificationSound.values
                                .map(
                                  (s) => DropdownMenuItem(
                                    value: s,
                                    child: Text(s.label),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v == null) return;
                              setState(() => _sound = v);
                              _markChanged();
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Notification Volume',
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Slider(
                          value: _volume,
                          activeColor: AppColors.primary,
                          onChanged: (v) {
                            setState(() => _volume = v);
                            _markChanged();
                          },
                        ),
                        SettingsToggleTile(
                          title: 'Vibration',
                          subtitle: 'Vibrate on notifications',
                          icon: Icons.vibration_rounded,
                          value: _values['vibration'] ?? true,
                          showDivider: false,
                          onChanged: (v) => _setToggle('vibration', v),
                        ),
                      ],
                    ),
                  ),
                  0,
                ),
              ),
              SliverToBoxAdapter(
                child: _sectionPadding(
                  SettingsCard(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Digest Settings',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...NotificationDigestFrequency.values.map((freq) {
                          return RadioListTile<NotificationDigestFrequency>(
                            value: freq,
                            groupValue: _digest,
                            activeColor: AppColors.primary,
                            title: Text(freq.label),
                            contentPadding: EdgeInsets.zero,
                            onChanged: (v) {
                              if (v == null) return;
                              setState(() => _digest = v);
                              _markChanged();
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                  0,
                ),
              ),
              const SliverToBoxAdapter(child: NotificationPreviewSection()),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
              const SliverToBoxAdapter(child: NotificationDeviceSection()),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GradientButton(
                    label: NotificationSettingsData.saveLabel,
                    isLoading: _isSaving,
                    onPressed: _isSaving ? null : _saveSettings,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: OutlinedButton(
                    onPressed: _isSaving ? null : _resetSettings,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      side: const BorderSide(color: AppColors.borderLight),
                    ),
                    child: Text(NotificationSettingsData.resetLabel),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 32)),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _bottomNavIndex,
        onDestinationSelected: _onBottomNavTap,
        backgroundColor: AppColors.surfaceLight,
        indicatorColor: AppColors.primary.withValues(alpha: 0.14),
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: AppColors.shadow,
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded, color: AppColors.primary),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.work_outline_rounded),
            selectedIcon: Icon(Icons.work_rounded, color: AppColors.primary),
            label: 'Jobs',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            selectedIcon: Icon(Icons.people_rounded, color: AppColors.primary),
            label: 'Applicants',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline_rounded),
            selectedIcon:
                Icon(Icons.chat_bubble_rounded, color: AppColors.primary),
            label: 'Messages',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded, color: AppColors.primary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _TimePickerTile extends StatelessWidget {
  const _TimePickerTile({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.backgroundLight,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textGrey,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
