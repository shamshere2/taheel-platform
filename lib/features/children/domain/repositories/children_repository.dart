import 'package:taheal_platform/features/children/models/child_home_plan_model.dart';
import 'package:taheal_platform/features/children/models/child_model.dart';
import 'package:taheal_platform/features/children/models/child_profile_model.dart';
import 'package:taheal_platform/features/children/models/child_progress_model.dart';
import 'package:taheal_platform/features/children/models/child_session_model.dart';

abstract class ChildrenRepository {
  Future<List<ChildModel>> fetchChildren();

  Future<ChildProfileModel> fetchChildProfile(String childId);

  /// Progress is sourced from the dashboard endpoint for now.
  /// TODO: Replace dashboard source when a dedicated progress endpoint is added.
  Future<ChildProgressModel> fetchChildProgress({
    required String childId,
    required ChildProfileModel profile,
  });

  Future<ChildHomePlanModel> fetchChildHomePlan({
    required String childId,
    required ChildProfileModel profile,
  });

  Future<List<SessionCard>> fetchChildSessions(String childId);
}
