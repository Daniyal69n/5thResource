import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../applicants/data/applicants_data.dart';
import '../../applicants/data/applicants_models.dart';
import '../../dashboard/data/dashboard_models.dart';
import '../../job_listings/data/job_listing_models.dart';
import 'recruitment_status_models.dart';

/// Static copy, mock pipeline data, and board seed data.
abstract final class RecruitmentStatusData {
  static const String screenTitle = 'Recruitment Pipeline';
  static const String searchHint = 'Search candidates by name, skills, or stage...';
  static const String pipelineOverviewTitle = 'Pipeline Overview';
  static const String kanbanTitle = 'Kanban Board';
  static const String analyticsTitle = 'Recruitment Analytics';
  static const String performanceTitle = 'Pipeline Performance';
  static const String notesTitle = 'Recruiter Notes';
  static const String notesSubtitle = 'Private notes visible only to recruiters';
  static const String activityTitle = 'Recent Activity';
  static const String emptyTitle = 'No Candidates Available';
  static const String emptySubtitle =
      'Applicants will appear here once they apply.';
  static const String viewJobLabel = 'View Job Posting';
  static const String scheduleFabLabel = 'Schedule Interview';
  static const String saveNotesLabel = 'Save';
  static const String editNotesLabel = 'Edit';

  static const defaultNotes =
      'Priority: Flutter developers with Firebase and 5+ years experience. '
      'Fast-track candidates from Systems Limited and 10Pearls. '
      'Technical interview panel confirmed for next week.';

  static const experienceFilters = [
    '0-1 Years',
    '1-3 Years',
    '3-5 Years',
    '5-8 Years',
    '8+ Years',
  ];

  static const locationFilters = [
    'Islamabad',
    'Lahore',
    'Karachi',
    'Remote',
    'Hybrid',
  ];

  static const skillFilters = [
    'Flutter',
    'Dart',
    'Firebase',
    'Node.js',
    'AWS',
    'REST API',
  ];

  static const educationFilters = [
    "Bachelor's",
    "Master's",
    'PhD',
  ];

  static const availabilityFilters = [
    'Immediate',
    '15 Days',
    '30 Days',
    '60 Days',
  ];

  static List<PipelineOverviewStage> pipelineOverview(JobListing job) {
    final isPrimary = job.id == 'job-1';
    final total = isPrimary ? 124.0 : job.applicants.toDouble().clamp(1, 999);
    final counts = isPrimary
        ? [124, 82, 38, 20, 12, 5, 3]
        : [
            total.round(),
            (total * 0.66).round(),
            (total * 0.31).round(),
            (total * 0.16).round(),
            (total * 0.10).round(),
            (total * 0.04).round(),
            (total * 0.02).round(),
          ];
    final labels = [
      'Applications',
      'Resume Review',
      'Shortlisted',
      'Technical Interview',
      'HR Interview',
      'Offer Sent',
      'Hired',
    ];
    final icons = [
      Icons.inbox_outlined,
      Icons.description_outlined,
      Icons.star_outline_rounded,
      Icons.code_rounded,
      Icons.groups_outlined,
      Icons.mail_outline_rounded,
      Icons.verified_outlined,
    ];

    return List.generate(labels.length, (i) {
      return PipelineOverviewStage(
        label: labels[i],
        count: counts[i],
        icon: icons[i],
        progress: counts[i] / total,
      );
    });
  }

  static RecruitmentAnalyticsSummary analytics(JobListing job) {
    final isPrimary = job.id == 'job-1';
    return RecruitmentAnalyticsSummary(
      applications: isPrimary ? 124 : job.applicants,
      resumeReviewed: isPrimary ? 82 : (job.applicants * 0.66).round(),
      interviews: isPrimary ? 32 : (job.applicants * 0.26).round(),
      offers: isPrimary ? 5 : (job.applicants * 0.04).round(),
      hired: isPrimary ? 3 : (job.applicants * 0.02).round().clamp(0, 99),
      rejected: isPrimary ? 64 : (job.applicants * 0.52).round(),
    );
  }

  static List<double> hiringFunnelChart(JobListing job) {
    final a = analytics(job);
    return [
      a.applications.toDouble(),
      a.resumeReviewed.toDouble(),
      a.interviews.toDouble(),
      a.offers.toDouble(),
      a.hired.toDouble(),
    ];
  }

  static List<double> monthlyHiringProgress(JobListing job) =>
      job.id == 'job-1'
          ? [0, 0, 1, 0, 2, 0, 1, 3, 0, 2, 1, 3]
          : [0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1];

  static List<RecruitmentActivityEntry> recentActivity() => const [
        RecruitmentActivityEntry(
          message: 'Ali Hassan shortlisted.',
          when: '2 hours ago',
          icon: Icons.star_outline_rounded,
          color: AppColors.warning,
        ),
        RecruitmentActivityEntry(
          message: 'Sara Khan moved to Technical Interview.',
          when: '4 hours ago',
          icon: Icons.code_rounded,
          color: AppColors.accentOrange,
        ),
        RecruitmentActivityEntry(
          message: 'Ahmed Raza hired.',
          when: 'Yesterday',
          icon: Icons.verified_outlined,
          color: AppColors.success,
        ),
        RecruitmentActivityEntry(
          message: 'Interview scheduled for Fatima Noor.',
          when: 'Yesterday',
          icon: Icons.event_outlined,
          color: AppColors.info,
        ),
        RecruitmentActivityEntry(
          message: 'Offer accepted by Usman Ali.',
          when: '2 days ago',
          icon: Icons.mail_outline_rounded,
          color: AppColors.primary,
        ),
      ];

  static PipelineKanbanStage stageForApplicant(ApplicantRecord record) {
    if (record.status == ApplicantStatus.hired) {
      return PipelineKanbanStage.hired;
    }
    if (record.status == ApplicantStatus.rejected) {
      return PipelineKanbanStage.rejected;
    }
    if (record.status == ApplicantStatus.shortlisted) {
      return PipelineKanbanStage.shortlisted;
    }
    if (record.status == ApplicantStatus.interviewScheduled) {
      return record.id == 'app-3'
          ? PipelineKanbanStage.technicalInterview
          : PipelineKanbanStage.hrInterview;
    }
    if (record.isNew) return PipelineKanbanStage.applied;
    return PipelineKanbanStage.resumeReview;
  }

  static List<RecruitmentBoardCandidate> initialBoard(JobListing job) {
    final base = ApplicantsData.applicantsForJob(job.id);
    final board = <RecruitmentBoardCandidate>[
      for (final r in base)
        RecruitmentBoardCandidate(
          id: r.id,
          record: r,
          stage: stageForApplicant(r),
        ),
    ];

    final extras = _generatedCandidates(job.id);
    board.addAll(extras);
    return board;
  }

  static List<RecruitmentBoardCandidate> _generatedCandidates(String jobId) {
    if (jobId != 'job-1') return [];

    const names = [
      ('Bilal Ahmed', 'BA', PipelineKanbanStage.applied),
      ('Zainab Shah', 'ZS', PipelineKanbanStage.applied),
      ('Omar Farooq', 'OF', PipelineKanbanStage.applied),
      ('Ayesha Malik', 'AM', PipelineKanbanStage.resumeReview),
      ('Hassan Raza', 'HR', PipelineKanbanStage.resumeReview),
      ('Nadia Khan', 'NK', PipelineKanbanStage.resumeReview),
      ('Kamran Ali', 'KA', PipelineKanbanStage.shortlisted),
      ('Sana Iqbal', 'SI', PipelineKanbanStage.shortlisted),
      ('Faisal Mehmood', 'FM', PipelineKanbanStage.technicalInterview),
      ('Rabia Tariq', 'RT', PipelineKanbanStage.technicalInterview),
      ('Imran Hussain', 'IH', PipelineKanbanStage.hrInterview),
      ('Mehwish Anwar', 'MA', PipelineKanbanStage.offerSent),
      ('Tariq Jamil', 'TJ', PipelineKanbanStage.hired),
      ('Nabeel Qureshi', 'NQ', PipelineKanbanStage.rejected),
      ('Sadia Noor', 'SN', PipelineKanbanStage.rejected),
    ];

    return List.generate(names.length, (i) {
      final (name, initials, stage) = names[i];
      final id = 'gen-$i';
      return RecruitmentBoardCandidate(
        id: id,
        stage: stage,
        record: ApplicantRecord(
          id: id,
          name: name,
          initials: initials,
          position: 'Flutter Developer',
          experience: '${2 + (i % 5)} Years Experience',
          experienceYears: 2 + (i % 5),
          company: 'Tech Company ${i + 1}',
          location: locationFilters[i % locationFilters.length],
          appliedDate: '${i + 1} Days Ago',
          expectedSalary: 'PKR ${220000 + i * 15000}',
          matchScore: 70 + (i * 3) % 28,
          status: stage.toApplicantStatus(),
          avatarColor: AppColors.primaryLight,
          email: '${name.toLowerCase().replaceAll(' ', '.')}@email.com',
          skills: const ['Flutter', 'Dart'],
          education: "Bachelor's Degree",
          availability: 'Immediate',
          match: ApplicantMatchBreakdown(
            overall: 70 + (i * 3) % 28,
            skills: 72,
            experience: 70,
            education: 75,
          ),
          activity: const [],
        ),
      );
    });
  }

  static List<RecruitmentBoardCandidate> filterCandidates(
    List<RecruitmentBoardCandidate> list,
    RecruitmentFilterState filters,
  ) {
    var result = List<RecruitmentBoardCandidate>.from(list);
    final q = filters.query.trim().toLowerCase();

    if (q.isNotEmpty) {
      result = result
          .where(
            (c) =>
                c.record.name.toLowerCase().contains(q) ||
                c.record.position.toLowerCase().contains(q) ||
                c.record.skills.any((s) => s.toLowerCase().contains(q)) ||
                c.stage.label.toLowerCase().contains(q),
          )
          .toList();
    }
    if (filters.stage != null) {
      result = result.where((c) => c.stage == filters.stage).toList();
    }
    if (filters.experience != null) {
      final years = int.tryParse(filters.experience!.split('-').first) ?? 0;
      result = result.where((c) => c.record.experienceYears >= years).toList();
    }
    if (filters.location != null) {
      result = result
          .where((c) => c.record.location
              .toLowerCase()
              .contains(filters.location!.toLowerCase()))
          .toList();
    }
    if (filters.skill != null) {
      result = result
          .where((c) => c.record.skills
              .any((s) => s.toLowerCase() == filters.skill!.toLowerCase()))
          .toList();
    }
    if (filters.education != null) {
      result = result
          .where((c) => c.record.education
              .toLowerCase()
              .contains(filters.education!.toLowerCase().split("'").first))
          .toList();
    }
    if (filters.minMatchScore > 0) {
      result = result
          .where((c) => c.record.matchScore >= filters.minMatchScore)
          .toList();
    }
    if (filters.availability != null) {
      result = result
          .where((c) => c.record.availability
              .toLowerCase()
              .contains(filters.availability!.split(' ').first.toLowerCase()))
          .toList();
    }
    return result;
  }

  static Map<PipelineKanbanStage, List<RecruitmentBoardCandidate>> groupByStage(
    List<RecruitmentBoardCandidate> candidates,
  ) {
    return {
      for (final stage in PipelineKanbanStage.values)
        stage: candidates.where((c) => c.stage == stage).toList(),
    };
  }
}
