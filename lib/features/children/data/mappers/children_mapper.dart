import '../../models/child_home_plan_model.dart';
import '../../models/child_model.dart';
import '../../models/child_profile_model.dart';
import '../../models/child_progress_model.dart';
import '../../models/child_session_model.dart';
import '../models/child_api_model.dart';
import '../models/child_dashboard_api_model.dart';
import '../models/child_home_plan_api_model.dart';
import '../models/child_session_api_model.dart';

class ChildrenMapper {
  const ChildrenMapper._();

  static ChildModel toChildModel(ChildApiModel apiModel) {
    return ChildModel(
      id: apiModel.id.toString(),
      name: apiModel.fullName ?? '',
      age: _calculateAge(apiModel.dateOfBirth),
      status: apiModel.status ?? '',
      progressTitle: apiModel.progressTitle ??
          apiModel.diagnosisType ??
          '',
      progressPercentage: apiModel.progressPercentage ?? 0,
      lastSession: apiModel.lastSession ?? '',
      avatarUrl: apiModel.avatarUrl,
      specialistId: apiModel.specialistId,
      parentId: apiModel.parentId,
    );
  }

  static ChildProfileModel toProfileModel(ChildApiModel apiModel) {
    return ChildProfileModel.fromApiModel(apiModel);
  }

  /// Maps dashboard payload to progress UI model.
  /// TODO: Swap [dashboardSource] when a dedicated progress endpoint is added.
  static ChildProgressModel toProgressModel({
    required ChildDashboardApiModel dashboard,
    required ChildProfileModel profile,
    String? childId,
  }) {
    final childEntry = childId == null ? null : dashboard.findChild(childId);

    final statsSource = childEntry?.stats.isNotEmpty == true
        ? childEntry!.stats
        : dashboard.stats;

    return ChildProgressModel(
      id: profile.id,
      name: profile.fullName,
      age: profile.age,
      lastReport: dashboard.lastReport ?? '',
      lastReportDate: dashboard.lastReportDate ?? '',
      lastSession: childEntry?.lastSession ??
          dashboard.lastSession ??
          '',
      progressPercentage: childEntry?.progressPercentage ??
          dashboard.progressPercentage ??
          0,
      nextSession: childEntry?.nextSession ?? dashboard.nextSession ?? '',
      totalSessions: childEntry?.totalSessions ?? dashboard.totalSessions ?? 0,
      stats: statsSource
          .map(
            (item) => ProgressStat(
              label: item.label,
              percentage: item.percentage,
            ),
          )
          .toList(),
    );
  }

  static ChildHomePlanModel toHomePlanModel({
    required ChildHomePlanApiModel plan,
    required ChildProfileModel profile,
  }) {
    return ChildHomePlanModel(
      id: profile.id,
      name: profile.fullName,
      age: profile.age,
      status: profile.status,
      planTitle: plan.title ?? 'خطة العلاج المنزلي',
      planSubtitle: plan.planSubtitle ?? plan.notes ?? '',
      tasks: plan.tasks
          .map(
            (task) => HomeTask(
              id: task.id,
              title: task.title,
              description: task.description,
              duration: task.duration,
              isCompleted: task.isCompleted,
            ),
          )
          .toList(),
    );
  }

  static ChildSessionModel toSessionHeaderModel({
    required ChildProfileModel profile,
    required List<ChildSessionApiModel> sessions,
  }) {
    final latest = sessions.isNotEmpty ? sessions.first : null;

    return ChildSessionModel(
      id: profile.id,
      title: 'الجلسات التدريبية',
      description: 'متابعة تقدم ${profile.fullName}',
      duration: latest?.duration ?? '0:00',
      sessionDate: latest?.sessionDate ?? DateTime.now(),
      therapistName: latest?.therapistName ?? profile.specialistName,
      isWatched: latest?.isWatched ?? false,
    );
  }

  static ChildSessionModel toSessionHeaderFromCards({
    required ChildProfileModel profile,
    required List<SessionCard> sessions,
  }) {
    final latest = sessions.isNotEmpty ? sessions.first : null;

    return ChildSessionModel(
      id: profile.id,
      title: 'الجلسات التدريبية',
      description: 'متابعة تقدم ${profile.fullName}',
      duration: latest?.duration ?? '0:00',
      sessionDate: latest?.date ?? DateTime.now(),
      therapistName: profile.specialistName,
      isWatched: latest?.isWatched ?? false,
    );
  }

  static List<SessionCard> toSessionCards(List<ChildSessionApiModel> sessions) {
    return sessions
        .map(
          (session) => SessionCard(
            id: session.id,
            title: session.title,
            duration: session.duration,
            date: session.sessionDate ?? DateTime.now(),
            thumbnailUrl: session.thumbnailUrl,
            isWatched: session.isWatched,
          ),
        )
        .toList();
  }

  static int _calculateAge(DateTime? dateOfBirth) {
    if (dateOfBirth == null) return 0;
    final now = DateTime.now();
    var age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }
}
