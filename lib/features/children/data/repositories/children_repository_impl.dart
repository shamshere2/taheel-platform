import 'package:taheal_platform/features/children/data/datasources/children_remote_data_source.dart';
import 'package:taheal_platform/features/children/data/mappers/children_mapper.dart';
import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';
import 'package:taheal_platform/features/children/models/child_home_plan_model.dart';
import 'package:taheal_platform/features/children/models/child_model.dart';
import 'package:taheal_platform/features/children/models/child_profile_model.dart';
import 'package:taheal_platform/features/children/models/child_progress_model.dart';
import 'package:taheal_platform/features/children/models/child_session_model.dart';

class ChildrenRepositoryImpl implements ChildrenRepository {
  final ChildrenRemoteDataSource remoteDataSource;

  ChildrenRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ChildModel>> fetchChildren() async {
    final apiModels = await remoteDataSource.fetchParentChildren();
    return apiModels.map(ChildrenMapper.toChildModel).toList();
  }

  @override
  Future<ChildProfileModel> fetchChildProfile(String childId) async {
    final apiModel = await remoteDataSource.fetchChildById(childId);
    return ChildrenMapper.toProfileModel(apiModel);
  }

  @override
  Future<ChildProgressModel> fetchChildProgress({
    required String childId,
    required ChildProfileModel profile,
  }) async {
    // TODO: Replace dashboard endpoint when a dedicated progress API is available.
    final dashboard = await remoteDataSource.fetchChildDashboard();
    return ChildrenMapper.toProgressModel(
      dashboard: dashboard,
      profile: profile,
      childId: childId,
    );
  }

  @override
  Future<ChildHomePlanModel> fetchChildHomePlan({
    required String childId,
    required ChildProfileModel profile,
  }) async {
    final plan = await remoteDataSource.fetchChildHomePlan(childId);
    return ChildrenMapper.toHomePlanModel(plan: plan, profile: profile);
  }

  @override
  Future<List<SessionCard>> fetchChildSessions(String childId) async {
    final sessions = await remoteDataSource.fetchChildSessions(childId);
    return ChildrenMapper.toSessionCards(sessions);
  }
}
