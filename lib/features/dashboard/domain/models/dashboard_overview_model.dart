import 'package:taheal_platform/features/children/domain/models/child_model.dart';
import 'package:taheal_platform/features/reports/domain/models/report_model.dart';

class DashboardOverviewModel {
  final int totalChildren;
  final double overallProgress;
  final String lastSession;
  final String nextSession;
  final List<ChildModel> childrenPreview;
  final List<ReportModel> latestReports;

  DashboardOverviewModel({
    required this.totalChildren,
    required this.overallProgress,
    required this.lastSession,
    required this.nextSession,
    required this.childrenPreview,
    required this.latestReports,
  });
}
