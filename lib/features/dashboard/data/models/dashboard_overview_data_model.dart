import 'package:taheal_platform/features/dashboard/domain/models/dashboard_overview_model.dart';
import 'package:taheal_platform/features/children/domain/models/child_model.dart';
import 'package:taheal_platform/features/children/domain/models/session_model.dart';
import 'package:taheal_platform/features/children/domain/models/skill_progress_model.dart';
import 'package:taheal_platform/features/children/domain/models/task_model.dart';
import 'package:taheal_platform/features/reports/domain/models/report_model.dart';

class DashboardOverviewDataModel {
  final int totalChildren;
  final double overallProgress;
  final String lastSession;
  final String nextSession;
  final List<ChildModel> childrenPreview;
  final List<ReportModel> latestReports;

  DashboardOverviewDataModel({
    required this.totalChildren,
    required this.overallProgress,
    required this.lastSession,
    required this.nextSession,
    required this.childrenPreview,
    required this.latestReports,
  });

  factory DashboardOverviewDataModel.fromJson(Map<String, dynamic> json) {
    return DashboardOverviewDataModel(
      totalChildren: json['totalChildren'] as int? ?? 0,
      overallProgress: (json['overallProgress'] as num?)?.toDouble() ?? 0.0,
      lastSession: json['lastSession'] as String? ?? 'لم يتم تحديده',
      nextSession: json['nextSession'] as String? ?? 'لم يتم تحديده',
      childrenPreview: _parseChildren(json['children']),
      latestReports: _parseReports(json['latestReports']),
    );
  }

  static List<ChildModel> _parseChildren(dynamic childrenData) {
    if (childrenData is! List) return [];
    return childrenData
        .map((child) => _parseChild(child as Map<String, dynamic>))
        .toList();
  }

  static ChildModel _parseChild(Map<String, dynamic> json) {
    return ChildModel(
      id: json['id'].toString(),
      name: json['name'] as String? ?? 'اسم مجهول',
      age: json['age'] as int? ?? 0,
      status: json['status'] as String? ?? 'غير محدد',
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      avatar: json['avatar'] as String? ?? '',
      therapistName: json['therapistName'] as String? ?? 'معالج',
      skills: _parseSkills(json['skills']),
      weeklyProgress: _parseWeeklyProgress(json['weeklyProgress']),
      dailyTasks: _parseTasks(json['dailyTasks']),
      sessions: _parseSessions(json['sessions']),
    );
  }

  static List<SkillProgressModel> _parseSkills(dynamic skillsData) {
    if (skillsData is! List) return [];
    return skillsData
        .map(
          (skill) => SkillProgressModel(
            name: skill['name'] as String? ?? 'مهارة',
            percent: (skill['percent'] as num?)?.toDouble() ?? 0.0,
          ),
        )
        .toList();
  }

  static List<double> _parseWeeklyProgress(dynamic progressData) {
    if (progressData is! List) return [];
    return progressData.map((p) => (p as num?)?.toDouble() ?? 0.0).toList();
  }

  static List<TaskModel> _parseTasks(dynamic tasksData) {
    if (tasksData is! List) return [];
    return tasksData
        .map(
          (task) => TaskModel(
            title: task['title'] as String? ?? 'مهمة',
            description: task['description'] as String? ?? '',
            completed: task['completed'] as bool? ?? false,
          ),
        )
        .toList();
  }

  static List<SessionModel> _parseSessions(dynamic sessionsData) {
    if (sessionsData is! List) return [];
    return sessionsData
        .map(
          (session) => SessionModel(
            title: session['title'] as String? ?? 'جلسة',
            date: session['date'] as String? ?? 'تاريخ مجهول',
            duration: session['duration'] as String? ?? 'مدة مجهولة',
            therapistName: session['therapistName'] as String? ?? 'معالج',
            status: session['status'] as String? ?? 'معروض',
          ),
        )
        .toList();
  }

  static List<ReportModel> _parseReports(dynamic reportsData) {
    if (reportsData is! List) return [];
    return reportsData
        .map((report) => _parseReport(report as Map<String, dynamic>))
        .toList();
  }

  static ReportModel _parseReport(Map<String, dynamic> json) {
    return ReportModel(
      id: json['id'].toString(),
      childName: json['childName'] as String? ?? 'اسم مجهول',
      date: json['date'] as String? ?? 'تاريخ مجهول',
      status: json['status'] as String? ?? 'غير محدد',
      overallProgress: (json['overallProgress'] as num?)?.toDouble() ?? 0.0,
      skills: _parseSkills(json['skills']),
      therapistNotes: json['therapistNotes'] as String? ?? '',
      recommendations: json['recommendations'] as String? ?? '',
    );
  }

  DashboardOverviewModel toDomain() {
    return DashboardOverviewModel(
      totalChildren: totalChildren,
      overallProgress: overallProgress,
      lastSession: lastSession,
      nextSession: nextSession,
      childrenPreview: childrenPreview,
      latestReports: latestReports,
    );
  }
}
