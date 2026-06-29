import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';
import 'package:taheal_platform/features/children/models/child_session_model.dart';

class GetChildSessionsUseCase {
  final ChildrenRepository repository;

  GetChildSessionsUseCase(this.repository);

  Future<List<SessionCard>> call(String childId) {
    return repository.fetchChildSessions(childId);
  }
}
