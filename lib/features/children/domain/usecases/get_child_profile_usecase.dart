import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';
import 'package:taheal_platform/features/children/models/child_profile_model.dart';

class GetChildProfileUseCase {
  final ChildrenRepository repository;

  GetChildProfileUseCase(this.repository);

  Future<ChildProfileModel> call(String childId) {
    return repository.fetchChildProfile(childId);
  }
}
