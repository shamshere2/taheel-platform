import 'package:taheal_platform/core/network/dio_client.dart';
import '../models/report_details_model.dart';

class ReportsRemoteDataSource {
  final DioClient dioClient;

  ReportsRemoteDataSource({required this.dioClient});

  Future<ReportDetailsModel> getReportDetails(int reportId) async {
    try {
      final response = await dioClient.get('/api/reports/$reportId');
      return ReportDetailsModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<String> generatePdf(int reportId) async {
    try {
      final response = await dioClient.post(
        '/api/reports/$reportId/generate-pdf',
        data: {'reportId': reportId},
      );
      return response.data['url'] as String;
    } catch (e) {
      rethrow;
    }
  }

  Future<String> viewPdf(int reportId) async {
    try {
      final response = await dioClient.get('/api/reports/$reportId/view');
      return response.data['url'] as String;
    } catch (e) {
      rethrow;
    }
  }

  Future<String> downloadPdf(int reportId) async {
    try {
      final response = await dioClient.get('/api/reports/$reportId/download');
      return response.data['url'] as String;
    } catch (e) {
      rethrow;
    }
  }

  Future<ReportDetailsModel> getReportDetailsMock(int reportId) async {
    return ReportDetailsModel.demo();
  }
}
