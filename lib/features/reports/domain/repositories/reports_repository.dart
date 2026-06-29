import 'package:taheal_platform/features/reports/domain/models/report_model.dart';
import 'package:taheal_platform/features/reports/data/models/report_details_model.dart';

abstract class ReportsRepository {
  Future<List<ReportModel>> fetchReports();
  Future<List<ReportModel>> fetchReportsByChild(String childId);
  Future<ReportModel> fetchReportById(String id);
  Future<ReportDetailsModel> getReportDetails(int reportId);
  Future<String> generatePdf(int reportId);
  Future<String> viewPdf(int reportId);
  Future<String> downloadPdf(int reportId);
}
