import 'package:taheal_platform/features/rehabilitation_plan/data/datasources/rehabilitation_plan_remote_data_source.dart';
import 'package:taheal_platform/features/rehabilitation_plan/data/models/rehabilitation_plan_model.dart';
import 'package:taheal_platform/features/rehabilitation_plan/domain/repositories/rehabilitation_plan_repository.dart';

class RehabilitationPlanRepositoryImpl implements RehabilitationPlanRepository {
  final RehabilitationPlanRemoteDataSource? remoteDataSource;

  RehabilitationPlanRepositoryImpl({this.remoteDataSource});

  @override
  Future<RehabilitationPlanModel?> getLatestPlan(int childId) async {
    try {
      if (remoteDataSource != null) {
        return await remoteDataSource!.getLatestPlan(childId);
      }

      return null;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<RehabilitationPlanModel>> getAllPlans(
    int childId, {
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      if (remoteDataSource != null) {
        return await remoteDataSource!.getAllPlans(
          childId,
          page: page,
          pageSize: pageSize,
        );
      }

      return [];
    } catch (_) {
      rethrow;
    }
  }
}
