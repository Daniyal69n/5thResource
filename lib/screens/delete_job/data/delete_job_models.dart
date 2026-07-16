import '../../job_listings/data/job_listing_models.dart';

/// Result of the delete job confirmation flow.
enum DeleteJobResult {
  cancelled,
  deleted,
  archived,
  closed,
  duplicate,
  failed,
}

/// Job summary displayed in the delete confirmation dialog.
class DeleteJobSummary {
  const DeleteJobSummary({
    required this.jobId,
    required this.title,
    required this.department,
    required this.location,
    required this.employmentType,
    required this.applications,
    required this.interviewCandidates,
    required this.statusLabel,
    required this.postedDate,
  });

  final String jobId;
  final String title;
  final String department;
  final String location;
  final String employmentType;
  final int applications;
  final int interviewCandidates;
  final String statusLabel;
  final String postedDate;

  factory DeleteJobSummary.fromJob(JobListing job) {
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final posted = job.postedDate;
    final postedLabel =
        '${posted.day} ${months[posted.month - 1]} ${posted.year}';

    return DeleteJobSummary(
      jobId: job.id,
      title: job.title,
      department: job.department,
      location: job.location,
      employmentType: job.employmentType,
      applications: job.applicants,
      interviewCandidates: (job.applicants * 0.21).round().clamp(1, 999),
      statusLabel: _statusLabel(job.status),
      postedDate: postedLabel,
    );
  }

  static String _statusLabel(dynamic status) {
    final name = status.toString().split('.').last;
    return switch (name) {
      'open' => 'Active',
      'closed' => 'Closed',
      'draft' => 'Draft',
      _ => 'Active',
    };
  }
}
