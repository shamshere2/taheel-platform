import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';
import 'package:taheal_platform/features/children/models/child_profile_model.dart';
import 'package:taheal_platform/features/children/models/child_progress_model.dart';

class GetChildProgressUseCase {
  final ChildrenRepository repository;

  GetChildProgressUseCase(this.repository);

  Future<ChildProgressModel> call({
    required String childId,
    required ChildProfileModel profile,
  }) {
    return repository.fetchChildProgress(
      childId: childId,
      profile: profile,
    );
  }
}
