import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';
import 'package:taheal_platform/features/children/models/child_model.dart';

class GetChildrenUseCase {
  final ChildrenRepository repository;

  GetChildrenUseCase(this.repository);

  Future<List<ChildModel>> call() {
    return repository.fetchChildren();
  }
}
