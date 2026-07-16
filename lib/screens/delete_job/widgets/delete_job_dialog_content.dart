import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/delete_job_data.dart';
import '../data/delete_job_models.dart';

class DeleteJobDialogContent extends StatefulWidget {
  const DeleteJobDialogContent({
    super.key,
    required this.summary,
    required this.onResult,
  });

  final DeleteJobSummary summary;
  final ValueChanged<DeleteJobResult> onResult;

  @override
  State<DeleteJobDialogContent> createState() => _DeleteJobDialogContentState();
}

class _DeleteJobDialogContentState extends State<DeleteJobDialogContent> {
  final _confirmController = TextEditingController();
  bool _acknowledged = false;
  bool _isDeleting = false;

  bool get _canDelete =>
      _acknowledged &&
      _confirmController.text.trim().toUpperCase() ==
          DeleteJobData.confirmKeyword;

  @override
  void dispose() {
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    if (!_canDelete || _isDeleting) return;
    setState(() => _isDeleting = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _isDeleting = false);
    widget.onResult(DeleteJobResult.deleted);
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
                  _Header(textTheme: textTheme),
                  const SizedBox(height: 20),
                  _JobInfoCard(summary: widget.summary),
                  const SizedBox(height: 16),
                  _WarningCard(textTheme: textTheme),
                  const SizedBox(height: 16),
                  _SafeAlternativeCard(
                    textTheme: textTheme,
                    onArchive: () =>
                        widget.onResult(DeleteJobResult.archived),
                    onClose: () => widget.onResult(DeleteJobResult.closed),
                  ),
                  const SizedBox(height: 16),
                  _ConfirmationSection(
                    acknowledged: _acknowledged,
                    controller: _confirmController,
                    onAcknowledgedChanged: (v) =>
                        setState(() => _acknowledged = v ?? false),
                    onConfirmTextChanged: () => setState(() {}),
                  ),
                  const SizedBox(height: 22),
                  OutlinedButton(
                    onPressed: _isDeleting
                        ? null
                        : () => widget.onResult(DeleteJobResult.cancelled),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      side: const BorderSide(color: AppColors.primary, width: 1.5),
                      foregroundColor: AppColors.primary,
                    ),
                    child: Text(
                      DeleteJobData.cancelLabel,
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FilledButton.icon(
                    onPressed: _canDelete && !_isDeleting ? _delete : null,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.error,
                      disabledBackgroundColor:
                          AppColors.error.withValues(alpha: 0.35),
                      foregroundColor: AppColors.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: _isDeleting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.onPrimary,
                            ),
                          )
                        : const Icon(Icons.delete_forever_outlined),
                    label: Text(DeleteJobData.deleteButtonLabel),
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

class _Header extends StatelessWidget {
  const _Header({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.warning_amber_rounded,
            color: AppColors.error,
            size: 38,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          DeleteJobData.dialogTitle,
          textAlign: TextAlign.center,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          DeleteJobData.dialogSubtitle,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(color: AppColors.textGrey),
        ),
      ],
    );
  }
}

class _JobInfoCard extends StatelessWidget {
  const _JobInfoCard({required this.summary});

  final DeleteJobSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          _InfoRow(label: 'Job Title', value: summary.title, bold: true),
          _InfoRow(label: 'Department', value: summary.department),
          _InfoRow(label: 'Location', value: summary.location),
          _InfoRow(label: 'Employment Type', value: summary.employmentType),
          _InfoRow(
            label: 'Applications',
            value: summary.applications.toString(),
            valueColor: AppColors.primary,
          ),
          _InfoRow(
            label: 'Interview Candidates',
            value: summary.interviewCandidates.toString(),
            valueColor: AppColors.info,
          ),
          _InfoRow(
            label: 'Current Status',
            value: summary.statusLabel,
            valueColor: AppColors.success,
          ),
          _InfoRow(
            label: 'Posted Date',
            value: summary.postedDate,
            showDivider: false,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.valueColor,
    this.showDivider = true,
  });

  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textGrey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                  style: textTheme.bodySmall?.copyWith(
                    color: valueColor ?? AppColors.textDark,
                    fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            color: AppColors.borderLight.withValues(alpha: 0.8),
          ),
      ],
    );
  }
}

class _WarningCard extends StatelessWidget {
  const _WarningCard({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.report_problem_outlined,
                color: AppColors.warning,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  DeleteJobData.warningTitle,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...DeleteJobData.warningItems.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  ', style: TextStyle(color: AppColors.warning)),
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
          const SizedBox(height: 6),
          Text(
            DeleteJobData.warningFooter,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.error,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SafeAlternativeCard extends StatelessWidget {
  const _SafeAlternativeCard({
    required this.textTheme,
    required this.onArchive,
    required this.onClose,
  });

  final TextTheme textTheme;
  final VoidCallback onArchive;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DeleteJobData.safeAlternativeTitle,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 8),
          ...DeleteJobData.safeAlternatives.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '• $item',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textGrey,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onArchive,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(DeleteJobData.archiveInsteadLabel),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: onClose,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(DeleteJobData.closeInsteadLabel),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConfirmationSection extends StatelessWidget {
  const _ConfirmationSection({
    required this.acknowledged,
    required this.controller,
    required this.onAcknowledgedChanged,
    required this.onConfirmTextChanged,
  });

  final bool acknowledged;
  final TextEditingController controller;
  final ValueChanged<bool?> onAcknowledgedChanged;
  final VoidCallback onConfirmTextChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(14),
          child: CheckboxListTile(
            value: acknowledged,
            onChanged: onAcknowledgedChanged,
            activeColor: AppColors.error,
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            title: Text(
              DeleteJobData.confirmCheckboxLabel,
              style: textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                height: 1.35,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          DeleteJobData.confirmFieldLabel,
          style: textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          onChanged: (_) => onConfirmTextChanged(),
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(
            hintText: DeleteJobData.confirmFieldHint,
            filled: true,
            fillColor: AppColors.backgroundLight,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.borderLight),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.borderLight),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.error, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
