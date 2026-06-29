import 'package:taheal_platform/features/dashboard/domain/models/dashboard_overview_model.dart';
import 'package:taheal_platform/features/dashboard/domain/repositories/dashboard_repository.dart';

class FetchDashboardOverviewUseCase {
  final DashboardRepository repository;

  FetchDashboardOverviewUseCase(this.repository);

  Future<DashboardOverviewModel> call() {
    return repository.fetchDashboardOverview();
  }
}
