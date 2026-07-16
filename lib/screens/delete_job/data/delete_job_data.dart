/// Static copy for delete job confirmation.
abstract final class DeleteJobData {
  static const String dialogTitle = 'Delete Job Posting';
  static const String dialogSubtitle = 'This action cannot be undone.';

  static const String warningTitle = 'Deleting this job will permanently remove:';
  static const String warningFooter = 'This action cannot be reversed.';

  static const List<String> warningItems = [
    'Job Details',
    'Applications',
    'Interview Schedule',
    'Candidate Pipeline',
    'Hiring Analytics',
    'Recruiter Notes',
    'Job Performance Data',
  ];

  static const String safeAlternativeTitle = 'Instead of deleting, you can:';
  static const List<String> safeAlternatives = [
    'Close Job',
    'Archive Job',
    'Hide Job',
    'Duplicate Job',
  ];

  static const String confirmCheckboxLabel =
      'I understand that this action is permanent and cannot be undone.';

  static const String confirmFieldLabel = 'Type DELETE to confirm';
  static const String confirmFieldHint = 'Type DELETE to confirm';
  static const String confirmKeyword = 'DELETE';

  static const String deleteButtonLabel = 'Delete Job Permanently';
  static const String cancelLabel = 'Cancel';
  static const String archiveInsteadLabel = 'Archive Instead';
  static const String closeInsteadLabel = 'Close Instead';

  static const String archiveSuccessTitle = 'Job Archived Successfully';
  static const String archiveSuccessMessage =
      'The job has been archived and can be restored later.';

  static const String deleteSuccessTitle = 'Job Deleted';
  static const String deleteSuccessMessage =
      'The selected job posting has been permanently deleted.';

  static const String errorTitle = 'Unable to Delete Job';
  static const String errorMessage =
      'Some applicants are still in an active hiring process.';
  static const String errorGoBackLabel = 'Go Back';
  static const String errorCloseInsteadLabel = 'Close Job Instead';
}
