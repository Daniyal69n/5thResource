import 'package:flutter/material.dart';

/// Date range filter options for analytics.
enum AnalyticsDateRange {
  today,
  last7Days,
  last30Days,
  last3Months,
  last6Months,
  thisYear,
  custom,
}

extension AnalyticsDateRangeLabel on AnalyticsDateRange {
  String get label => switch (this) {
        AnalyticsDateRange.today => 'Today',
        AnalyticsDateRange.last7Days => 'Last 7 Days',
        AnalyticsDateRange.last30Days => 'Last 30 Days',
        AnalyticsDateRange.last3Months => 'Last 3 Months',
        AnalyticsDateRange.last6Months => 'Last 6 Months',
        AnalyticsDateRange.thisYear => 'This Year',
        AnalyticsDateRange.custom => 'Custom Date Range',
      };
}

/// Executive KPI metric.
class AnalyticsKpi {
  const AnalyticsKpi({
    required this.title,
    required this.value,
    required this.numericValue,
    required this.trend,
    required this.isPositive,
    required this.icon,
    required this.color,
    this.suffix = '',
  });

  final String title;
  final String value;
  final double numericValue;
  final String trend;
  final bool isPositive;
  final IconData icon;
  final Color color;
  final String suffix;
}

/// Monthly trend data point.
class MonthlyTrendPoint {
  const MonthlyTrendPoint({
    required this.month,
    required this.applications,
  });

  final String month;
  final double applications;
}

/// Candidate source slice for doughnut chart.
class CandidateSource {
  const CandidateSource({
    required this.label,
    required this.percentage,
    required this.color,
  });

  final String label;
  final double percentage;
  final Color color;
}

/// Application status segment for stacked bar.
class ApplicationStatusSegment {
  const ApplicationStatusSegment({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final double count;
  final Color color;
}

/// Hiring funnel stage with conversion rate.
class FunnelStage {
  const FunnelStage({
    required this.label,
    required this.count,
    this.conversionFromPrevious,
  });

  final String label;
  final int count;
  final double? conversionFromPrevious;
}

/// Top performing job card data.
class TopPerformingJob {
  const TopPerformingJob({
    required this.title,
    required this.applications,
    required this.hiringRate,
    this.averageMatch,
  });

  final String title;
  final int applications;
  final double hiringRate;
  final double? averageMatch;
}

/// Department performance metric.
class DepartmentPerformance {
  const DepartmentPerformance({
    required this.department,
    required this.score,
    required this.color,
  });

  final String department;
  final double score;
  final Color color;
}

/// Recruiter leaderboard entry.
class RecruiterPerformance {
  const RecruiterPerformance({
    required this.name,
    required this.initials,
    required this.hires,
    required this.interviews,
    required this.successRate,
    required this.avatarColor,
  });

  final String name;
  final String initials;
  final int hires;
  final int interviews;
  final double successRate;
  final Color avatarColor;
}

/// Match analysis circular progress metric.
class MatchMetric {
  const MatchMetric({
    required this.label,
    required this.percentage,
    required this.color,
  });

  final String label;
  final double percentage;
  final Color color;
}

/// Interview analytics summary.
class InterviewAnalytics {
  const InterviewAnalytics({
    required this.scheduled,
    required this.completed,
    required this.cancelled,
    required this.rescheduled,
    required this.successRate,
  });

  final int scheduled;
  final int completed;
  final int cancelled;
  final int rescheduled;
  final double successRate;
}

/// Hiring outcome slice for pie chart.
class HiringOutcome {
  const HiringOutcome({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final double count;
  final Color color;
}

/// Job performance table row.
class JobPerformanceRow {
  const JobPerformanceRow({
    required this.jobTitle,
    required this.applications,
    required this.shortlisted,
    required this.interviews,
    required this.hires,
    required this.successRate,
    required this.averageMatch,
  });

  final String jobTitle;
  final int applications;
  final int shortlisted;
  final int interviews;
  final int hires;
  final double successRate;
  final double averageMatch;
}

/// Timeline activity entry.
class RecruitmentActivity {
  const RecruitmentActivity({
    required this.dayLabel,
    required this.message,
    required this.timeAgo,
    required this.icon,
    required this.color,
  });

  final String dayLabel;
  final String message;
  final String timeAgo;
  final IconData icon;
  final Color color;
}

/// AI insight recommendation.
class AiHiringInsight {
  const AiHiringInsight({
    required this.message,
    required this.icon,
    required this.color,
  });

  final String message;
  final IconData icon;
  final Color color;
}

/// Export action card.
class ExportAction {
  const ExportAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

/// Time-to-hire summary metrics.
class TimeToHireSummary {
  const TimeToHireSummary({
    required this.averageDays,
    required this.fastestDays,
    required this.longestDays,
    required this.efficiencyTrend,
  });

  final int averageDays;
  final int fastestDays;
  final int longestDays;
  final String efficiencyTrend;
}
