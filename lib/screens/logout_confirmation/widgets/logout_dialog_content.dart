import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/logout_confirmation_data.dart';
import '../data/logout_confirmation_models.dart';

typedef LogoutDialogCallback = void Function(LogoutOptions options);

class LogoutDialogContent extends StatefulWidget {
  const LogoutDialogContent({
    super.key,
    required this.viewModel,
    required this.onCancel,
    required this.onSignOut,
    this.onManageSessions,
  });

  final LogoutConfirmationViewModel viewModel;
  final VoidCallback onCancel;
  final LogoutDialogCallback onSignOut;
  final VoidCallback? onManageSessions;

  @override
  State<LogoutDialogContent> createState() => _LogoutDialogContentState();
}

class _LogoutDialogContentState extends State<LogoutDialogContent> {
  LogoutOptions _options = const LogoutOptions();
  bool _isSigningOut = false;

  Future<void> _handleSignOut() async {
    if (_isSigningOut) return;
    setState(() => _isSigningOut = true);
    await Future<void>.delayed(LogoutConfirmationData.signOutDelay);
    if (!mounted) return;
    widget.onSignOut(_options);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.sizeOf(context);

    return Material(
      color: Colors.transparent,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 450,
          maxHeight: size.height * 0.92,
        ),
        child: Container(
          width: size.width > 500 ? 450 : size.width - 32,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 40,
                offset: Offset(0, 16),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _LogoutHeader(textTheme: textTheme),
                  const SizedBox(height: 20),
                  _AccountCard(account: widget.viewModel.account),
                  const SizedBox(height: 16),
                  _InfoCard(textTheme: textTheme),
                  const SizedBox(height: 16),
                  _OptionsCard(
                    options: _options,
                    isDisabled: _isSigningOut,
                    onChanged: (options) => setState(() => _options = options),
                  ),
                  const SizedBox(height: 16),
                  _SessionsCard(
                    viewModel: widget.viewModel,
                    onManageSessions: widget.onManageSessions,
                    isDisabled: _isSigningOut,
                  ),
                  const SizedBox(height: 22),
                  TextButton(
                    onPressed: _isSigningOut ? null : widget.onCancel,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textGrey,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      LogoutConfirmationData.cancelLabel,
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.textGrey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _SignOutButton(
                    isLoading: _isSigningOut,
                    onPressed: _handleSignOut,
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

class _LogoutHeader extends StatelessWidget {
  const _LogoutHeader({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.28),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.logout_rounded,
            color: AppColors.onPrimary,
            size: 34,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          LogoutConfirmationData.dialogTitle,
          textAlign: TextAlign.center,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          LogoutConfirmationData.dialogSubtitle,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.textGrey,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}

class _AccountCard extends StatelessWidget {
  const _AccountCard({required this.account});

  final LogoutAccountInfo account;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              account.logoAssetPath,
              width: 52,
              height: 52,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.business_rounded,
                  color: AppColors.onPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account.companyName,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  account.companyEmail,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textGrey,
                  ),
                ),
                const SizedBox(height: 8),
                _MetaChip(label: account.role, icon: Icons.shield_outlined),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: _MetaChip(
                        label: account.device,
                        icon: Icons.computer_outlined,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _MetaChip(
                        label: account.browser,
                        icon: Icons.language_outlined,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primary),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 20,
                color: AppColors.primary.withValues(alpha: 0.9),
              ),
              const SizedBox(width: 8),
              Text(
                LogoutConfirmationData.infoTitle,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...LogoutConfirmationData.infoItems.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '•  ',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textGrey,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionsCard extends StatelessWidget {
  const _OptionsCard({
    required this.options,
    required this.isDisabled,
    required this.onChanged,
  });

  final LogoutOptions options;
  final bool isDisabled;
  final ValueChanged<LogoutOptions> onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(8, 12, 8, 4),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              LogoutConfirmationData.optionsTitle,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
          ),
          _LogoutSwitchTile(
            title: LogoutConfirmationData.rememberDeviceTitle,
            subtitle: LogoutConfirmationData.rememberDeviceSubtitle,
            value: options.rememberDevice,
            isDisabled: isDisabled,
            onChanged: (v) => onChanged(options.copyWith(rememberDevice: v)),
          ),
          _LogoutSwitchTile(
            title: LogoutConfirmationData.keepSignedInTitle,
            subtitle: LogoutConfirmationData.keepSignedInSubtitle,
            value: options.keepSignedIn,
            isDisabled: isDisabled,
            onChanged: (v) => onChanged(options.copyWith(keepSignedIn: v)),
          ),
          _LogoutSwitchTile(
            title: LogoutConfirmationData.signOutAllTitle,
            subtitle: LogoutConfirmationData.signOutAllSubtitle,
            value: options.signOutAllDevices,
            isDisabled: isDisabled,
            onChanged: (v) => onChanged(options.copyWith(signOutAllDevices: v)),
          ),
          _LogoutSwitchTile(
            title: LogoutConfirmationData.clearCacheTitle,
            subtitle: LogoutConfirmationData.clearCacheSubtitle,
            value: options.clearCachedData,
            isDisabled: isDisabled,
            onChanged: (v) => onChanged(options.copyWith(clearCachedData: v)),
            showDivider: false,
          ),
        ],
      ),
    );
  }
}

class _LogoutSwitchTile extends StatelessWidget {
  const _LogoutSwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.isDisabled = false,
    this.showDivider = true,
  });

  final String title;
  final String subtitle;
  final bool value;
  final bool isDisabled;
  final ValueChanged<bool> onChanged;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        SwitchListTile(
          value: value,
          onChanged: isDisabled ? null : onChanged,
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          title: Text(
            title,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: textTheme.bodySmall?.copyWith(color: AppColors.textGrey),
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            indent: 16,
            endIndent: 16,
            color: AppColors.borderLight.withValues(alpha: 0.8),
          ),
      ],
    );
  }
}

class _SessionsCard extends StatelessWidget {
  const _SessionsCard({
    required this.viewModel,
    this.onManageSessions,
    this.isDisabled = false,
  });

  final LogoutConfirmationViewModel viewModel;
  final VoidCallback? onManageSessions;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final current = viewModel.currentSession;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LogoutConfirmationData.sessionsTitle,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LogoutConfirmationData.currentSessionLabel,
            style: textTheme.labelSmall?.copyWith(
              color: AppColors.textGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          _SessionRow(
            session: current,
            highlight: true,
          ),
          const SizedBox(height: 12),
          Text(
            LogoutConfirmationData.otherSessionsLabel,
            style: textTheme.labelSmall?.copyWith(
              color: AppColors.textGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          ...viewModel.otherSessions.map(
            (session) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _SessionRow(session: session),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: isDisabled ? null : onManageSessions,
              icon: const Icon(Icons.devices_other_outlined, size: 18),
              label: Text(LogoutConfirmationData.manageSessionsLabel),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({
    required this.session,
    this.highlight = false,
  });

  final LogoutSessionInfo session;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: highlight
            ? AppColors.primary.withValues(alpha: 0.06)
            : AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: highlight
              ? AppColors.primary.withValues(alpha: 0.2)
              : AppColors.borderLight,
        ),
      ),
      child: Row(
        children: [
          Icon(
            _deviceIcon(session.device),
            size: 18,
            color: highlight ? AppColors.primary : AppColors.textGrey,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${session.device} · ${session.browser}',
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                if (session.location != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    session.location!,
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (highlight)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Active',
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.success,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }

  IconData _deviceIcon(String device) {
    final lower = device.toLowerCase();
    if (lower.contains('iphone') || lower.contains('android')) {
      return Icons.smartphone_outlined;
    }
    if (lower.contains('mac')) {
      return Icons.laptop_mac_outlined;
    }
    return Icons.computer_outlined;
  }
}

class _SignOutButton extends StatefulWidget {
  const _SignOutButton({
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback onPressed;

  @override
  State<_SignOutButton> createState() => _SignOutButtonState();
}

class _SignOutButtonState extends State<_SignOutButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final enabled = !widget.isLoading;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: GestureDetector(
        onTap: enabled ? widget.onPressed : null,
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          scale: _pressed ? 0.97 : 1,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: AnimatedOpacity(
            opacity: enabled ? 1 : 0.55,
            duration: const Duration(milliseconds: 150),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.28),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: widget.isLoading
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: AppColors.onPrimary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            LogoutConfirmationData.signingOutLabel,
                            style: textTheme.labelLarge?.copyWith(
                              color: AppColors.onPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.logout_rounded,
                            color: AppColors.onPrimary,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            LogoutConfirmationData.signOutButtonLabel,
                            style: textTheme.labelLarge?.copyWith(
                              color: AppColors.onPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
