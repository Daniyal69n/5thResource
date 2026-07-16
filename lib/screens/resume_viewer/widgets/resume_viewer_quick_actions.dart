import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class ResumeViewerQuickActions extends StatelessWidget {
  const ResumeViewerQuickActions({
    super.key,
    required this.onDownload,
    required this.onShare,
    required this.onPrint,
    required this.onSaveOffline,
  });

  final VoidCallback onDownload;
  final VoidCallback onShare;
  final VoidCallback onPrint;
  final VoidCallback onSaveOffline;

  static const double _tileHeight = 102;

  @override
  Widget build(BuildContext context) {
    final actions = [
      _Action(Icons.download_outlined, 'Download', onDownload, AppColors.primary),
      _Action(Icons.share_outlined, 'Share', onShare, AppColors.info),
      _Action(Icons.print_outlined, 'Print', onPrint, AppColors.accentOrange),
      _Action(Icons.offline_pin_outlined, 'Offline', onSaveOffline, AppColors.success),
    ];

    return SizedBox(
      height: _tileHeight + 16,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        itemCount: actions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) => _ActionTile(action: actions[i], height: _tileHeight),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.action, required this.height});

  final _Action action;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 96,
      height: height,
      child: Material(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: action.onTap,
          borderRadius: BorderRadius.circular(16),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.borderLight),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: action.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(action.icon, size: 17, color: action.color),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    action.label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      height: 1.2,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Action {
  const _Action(this.icon, this.label, this.onTap, this.color);
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
}
