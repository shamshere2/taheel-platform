import 'package:taheal_platform/core/network/dio_client.dart';
import '../models/report_details_model.dart';
import '../../domain/models/report_model.dart';

class ReportsRemoteDataSource {
  final DioClient dioClient;

  ReportsRemoteDataSource({required this.dioClient});

  Future<List<ReportModel>> fetchReportsByChild(String childId) async {
    try {
      final response = await dioClient.get('/api/parent/children/$childId/reports');
      final data = response.data;
      
      List<dynamic> items = [];
      if (data is List) {
        items = data;
      } else if (data is Map<String, dynamic>) {
        items = data['items'] ?? data['data'] ?? data['children'] ?? data['results'] ?? [];
      }
      
      return items.map((e) => ReportModel.fromJson(Map<String, dynamic>.from(e))).toList();
    } catch (e) {
      rethrow;
    }
  }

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
