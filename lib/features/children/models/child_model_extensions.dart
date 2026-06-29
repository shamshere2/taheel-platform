import 'child_home_plan_model.dart';
import 'child_model.dart';
import 'child_progress_model.dart';
import 'child_session_model.dart';

class ChildProfileRouteArgs {
  final ChildModel? child;
  final int initialTabIndex;

  const ChildProfileRouteArgs({
    this.child,
    this.initialTabIndex = 0,
  });
}

/// Parses navigation arguments into a presentation [ChildModel].
ChildModel? parseChildRouteArguments(Object? arguments) {
  if (arguments == null) {
    return null;
  }

  if (arguments is ChildProfileRouteArgs) {
    return arguments.child;
  }

  if (arguments is ChildModel) {
    return arguments;
  }

  if (arguments is ChildProgressModel) {
    return ChildModel(
      id: arguments.id,
      name: arguments.name,
      age: arguments.age,
      status: '',
      progressTitle: '',
      progressPercentage: arguments.progressPercentage,
      lastSession: arguments.lastSession,
    );
  }

  if (arguments is ChildHomePlanModel) {
    return ChildModel(
      id: arguments.id,
      name: arguments.name,
      age: arguments.age,
      status: arguments.status,
      progressTitle: arguments.planTitle,
      progressPercentage: 0,
      lastSession: '',
    );
  }

  if (arguments is ChildSessionModel) {
    return ChildModel(
      id: arguments.id,
      name: '',
      age: 0,
      status: '',
      progressTitle: arguments.title,
      progressPercentage: 0,
      lastSession: '',
    );
  }

  if (arguments is Map) {
    final map = Map<String, dynamic>.from(arguments);
    return ChildModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      age: (map['age'] as num?)?.toInt() ?? 0,
      status: map['status'] as String? ?? '',
      progressTitle: map['progressTitle'] as String? ?? '',
      progressPercentage: (map['progressPercentage'] as num?)?.toDouble() ?? 0,
      lastSession: map['lastSession'] as String? ?? '',
      avatarUrl: map['avatarUrl'] as String?,
    );
  }

  return null;
}

int parseChildProfileInitialTab(Object? arguments) {
  if (arguments is ChildProfileRouteArgs) {
    return arguments.initialTabIndex;
  }

  return 0;
}

extension ChildModelExtensions on ChildModel {
  /// Maps navigation [ChildModel] to progress tab data.
  /// TODO: Remove after backend integration is verified; profile cubit loads API data.
  ChildProgressModel toProgressModel() {
    final demo = ChildProgressModel.demo();
    return ChildProgressModel(
      id: id.isNotEmpty ? id : demo.id,
      name: name.isNotEmpty ? name : demo.name,
      age: age > 0 ? age : demo.age,
      lastReport: demo.lastReport,
      lastReportDate: demo.lastReportDate,
      lastSession: lastSession.isNotEmpty ? lastSession : demo.lastSession,
      progressPercentage:
          progressPercentage > 0 ? progressPercentage : demo.progressPercentage,
      nextSession: demo.nextSession,
      totalSessions: demo.totalSessions,
      stats: demo.stats,
    );
  }

  /// Maps navigation [ChildModel] to home plan tab data.
  /// TODO: Remove after backend integration is verified; profile cubit loads API data.
  ChildHomePlanModel toHomePlanModel() {
    final demo = ChildHomePlanModel.demo();
    return ChildHomePlanModel(
      id: id.isNotEmpty ? id : demo.id,
      name: name.isNotEmpty ? name : demo.name,
      age: age > 0 ? age : demo.age,
      status: status.isNotEmpty ? status : demo.status,
      planTitle: progressTitle.isNotEmpty ? progressTitle : demo.planTitle,
      planSubtitle: demo.planSubtitle,
      tasks: demo.tasks,
    );
  }

  /// Maps navigation [ChildModel] to sessions tab metadata.
  /// TODO: Remove after backend integration is verified; profile cubit loads API data.
  ChildSessionModel toSessionModel() {
    final demo = ChildSessionModel.demo();
    return ChildSessionModel(
      id: id.isNotEmpty ? id : demo.id,
      title: demo.title,
      description: demo.description,
      duration: demo.duration,
      sessionDate: demo.sessionDate,
      therapistName: demo.therapistName,
      isWatched: demo.isWatched,
    );
  }
}
