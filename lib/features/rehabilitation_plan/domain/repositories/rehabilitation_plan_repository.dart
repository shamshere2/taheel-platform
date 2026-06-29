import 'package:taheal_platform/features/rehabilitation_plan/data/models/rehabilitation_plan_model.dart';

abstract class RehabilitationPlanRepository {
  Future<RehabilitationPlanModel?> getLatestPlan(int childId);

  Future<List<RehabilitationPlanModel>> getAllPlans(
    int childId, {
    int page = 1,
    int pageSize = 20,
  });
}
