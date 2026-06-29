import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';
import 'package:taheal_platform/features/children/models/child_home_plan_model.dart';
import 'package:taheal_platform/features/children/models/child_profile_model.dart';

class GetChildHomePlanUseCase {
  final ChildrenRepository repository;

  GetChildHomePlanUseCase(this.repository);

  Future<ChildHomePlanModel> call({
    required String childId,
    required ChildProfileModel profile,
  }) {
    return repository.fetchChildHomePlan(
      childId: childId,
      profile: profile,
    );
  }
}
