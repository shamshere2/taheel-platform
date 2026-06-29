import 'package:taheal_platform/features/dashboard/domain/models/dashboard_overview_model.dart';

abstract class DashboardRepository {
  Future<DashboardOverviewModel> fetchDashboardOverview();
}
