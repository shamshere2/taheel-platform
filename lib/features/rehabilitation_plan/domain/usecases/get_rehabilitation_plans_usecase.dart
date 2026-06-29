import 'package:taheal_platform/features/rehabilitation_plan/data/models/rehabilitation_plan_model.dart';
import 'package:taheal_platform/features/rehabilitation_plan/domain/repositories/rehabilitation_plan_repository.dart';

class GetRehabilitationPlansUseCase {
  final RehabilitationPlanRepository repository;

  GetRehabilitationPlansUseCase(this.repository);

  Future<List<RehabilitationPlanModel>> call(
    int childId, {
    int page = 1,
    int pageSize = 20,
  }) {
    return repository.getAllPlans(childId, page: page, pageSize: pageSize);
  }
}
