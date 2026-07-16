import 'package:flutter/material.dart';

/// Quick stat tile shown at the top of the dashboard.
class DashboardStat {
  const DashboardStat({
    required this.title,
    required this.value,
    required this.trend,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final String trend;
  final IconData icon;
  final Color color;
}

/// Quick action grid item.
class QuickAction {
  const QuickAction({
    required this.title,
    required this.icon,
    required this.color,
  });

  final String title;
  final IconData icon;
  final Color color;
}

enum JobStatus { open, closed, draft }

/// Active job opening card data.
class JobOpening {
  const JobOpening({
    required this.title,
    required this.department,
    required this.location,
    required this.employmentType,
    required this.salary,
    required this.deadline,
    required this.applicants,
    required this.status,
  });

  final String title;
  final String department;
  final String location;
  final String employmentType;
  final String salary;
  final String deadline;
  final int applicants;
  final JobStatus status;
}

enum ApplicantStatus {
  reviewed,
  shortlisted,
  interviewScheduled,
  rejected,
  hired,
}

/// Latest applicant horizontal card.
class ApplicantPreview {
  const ApplicantPreview({
    required this.name,
    required this.initials,
    required this.position,
    required this.experience,
    required this.matchScore,
    required this.status,
    required this.avatarColor,
  });

  final String name;
  final String initials;
  final String position;
  final String experience;
  final int matchScore;
  final ApplicantStatus status;
  final Color avatarColor;
}

/// Hiring pipeline funnel stage.
class PipelineStage {
  const PipelineStage({
    required this.label,
    required this.count,
    required this.percentage,
  });

  final String label;
  final int count;
  final double percentage;
}

/// Recent activity timeline entry.
class ActivityEntry {
  const ActivityEntry({
    required this.message,
    required this.timeAgo,
    required this.icon,
    required this.color,
  });

  final String message;
  final String timeAgo;
  final IconData icon;
  final Color color;
}

/// Monthly bar chart point.
class ChartPoint {
  const ChartPoint({required this.label, required this.value});

  final String label;
  final double value;
}

/// Department distribution slice.
class DepartmentSlice {
  const DepartmentSlice({
    required this.department,
    required this.applications,
    required this.color,
  });

  final String department;
  final int applications;
  final Color color;
}

/// Top performing job row.
class TopJobRow {
  const TopJobRow({
    required this.title,
    required this.applications,
    required this.hires,
  });

  final String title;
  final int applications;
  final int hires;
}
