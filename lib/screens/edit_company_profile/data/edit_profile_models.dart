import 'package:flutter/material.dart';

/// Uploaded document state for the edit profile form.
class DocumentUploadState {
  const DocumentUploadState({
    required this.label,
    required this.icon,
    this.fileName,
    this.isRequired = false,
  });

  final String label;
  final IconData icon;
  final String? fileName;
  final bool isRequired;

  bool get hasFile => fileName != null && fileName!.isNotEmpty;

  DocumentUploadState copyWith({String? fileName, bool clearFile = false}) {
    return DocumentUploadState(
      label: label,
      icon: icon,
      fileName: clearFile ? null : (fileName ?? this.fileName),
      isRequired: isRequired,
    );
  }
}

/// Social link field configuration.
class SocialLinkField {
  const SocialLinkField({
    required this.label,
    required this.icon,
    required this.hint,
    this.color,
  });

  final String label;
  final IconData icon;
  final String hint;
  final Color? color;
}
