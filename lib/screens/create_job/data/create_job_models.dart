import 'package:flutter/material.dart';

/// Attachment upload state for create job form.
class JobAttachmentState {
  const JobAttachmentState({
    required this.label,
    required this.icon,
    this.fileName,
  });

  final String label;
  final IconData icon;
  final String? fileName;

  bool get hasFile => fileName != null && fileName!.isNotEmpty;

  JobAttachmentState copyWith({String? fileName, bool clearFile = false}) {
    return JobAttachmentState(
      label: label,
      icon: icon,
      fileName: clearFile ? null : (fileName ?? this.fileName),
    );
  }
}

/// Result action from job published success dialog.
enum JobPublishResult { viewJob, createAnother }
