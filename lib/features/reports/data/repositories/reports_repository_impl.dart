import 'dart:async';
import 'package:taheal_platform/features/reports/domain/models/report_model.dart';
import 'package:taheal_platform/features/reports/domain/repositories/reports_repository.dart';
import 'package:taheal_platform/features/reports/data/datasources/reports_remote_data_source.dart';
import 'package:taheal_platform/features/reports/data/models/report_details_model.dart';
import 'package:taheal_platform/features/children/domain/models/skill_progress_model.dart';

class ReportsRepositoryImpl implements ReportsRepository {
  final ReportsRemoteDataSource? remoteDataSource;

  ReportsRepositoryImpl({this.remoteDataSource});

  @override
  Future<List<ReportModel>> fetchReportsByChild(String childId) async {
    try {
      if (remoteDataSource != null) {
        return await remoteDataSource!.fetchReportsByChild(childId);
      }
      return await fetchReports(); // Fallback to demo
    } catch (e) {
      return await fetchReports(); // Fallback to demo on error
    }
  }

  @override
  Future<List<ReportModel>> fetchReports() async {
    // If we have a remote data source, we could call an endpoint like GET /api/reports
    // For now, reuse the demo data while wiring to remote is optional.
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return [
      ReportModel(
        id: '1',
        childName: 'أسامة أحمد',
        reportTitle: 'تقرير التقدم الشهري',
        date: '2024-06-01',
        status: 'ممتاز',
        overallProgress: 0.82,
        skills: [
          SkillProgressModel(name: 'التواصل', percent: 0.82),
          SkillProgressModel(name: 'التوازن', percent: 0.7),
          SkillProgressModel(name: 'الإدراك', percent: 0.75),
        ],
        therapistNotes: 'الجود أظهر مرونة كبيرة في جلسات الأسبوع الأخير.',
        recommendations: 'زيادة عدد جلسات التواصل السمعي مرات أسبوعياً.',
      ),
      ReportModel(
        id: '2',
        childName: 'ريان',
        reportTitle: 'تقرير التقدم الأسبوعي',
        date: '2024-05-22',
        status: 'متوسط',
        overallProgress: 0.64,
        skills: [
          SkillProgressModel(name: 'الإدراك', percent: 0.6),
          SkillProgressModel(name: 'الاستجابة', percent: 0.78),
          SkillProgressModel(name: 'التوازن', percent: 0.55),
        ],
        therapistNotes: 'ريان يتحسن بثبات، يحتاج دعم في السيطرة الحركية.',
        recommendations: 'تنفيذ أنشطة التوازن اليومي وتقسيم المهام الطويلة.',
      ),
    ];
  }

  @override
  Future<ReportModel> fetchReportById(String id) async {
    final reports = await fetchReports();
    return reports.firstWhere(
      (report) => report.id == id,
      orElse: () => reports.first,
    );
  }

  @override
  Future<ReportDetailsModel> getReportDetails(int reportId) async {
    try {
      if (remoteDataSource != null) {
        return await remoteDataSource!.getReportDetails(reportId);
      }
      return ReportDetailsModel.demo();
    } catch (e) {
      return ReportDetailsModel.demo();
    }
  }

  @override
  Future<String> generatePdf(int reportId) async {
    try {
      if (remoteDataSource != null) {
        return await remoteDataSource!.generatePdf(reportId);
      }
      return 'https://example.com/reports/$reportId/view';
    } catch (e) {
      return 'https://example.com/reports/$reportId/view';
    }
  }

  @override
  Future<String> viewPdf(int reportId) async {
    try {
      if (remoteDataSource != null) {
        return await remoteDataSource!.viewPdf(reportId);
      }
      return 'https://example.com/reports/$reportId/view';
    } catch (e) {
      return 'https://example.com/reports/$reportId/view';
    }
  }

  @override
  Future<String> downloadPdf(int reportId) async {
    try {
      if (remoteDataSource != null) {
        return await remoteDataSource!.downloadPdf(reportId);
      }
      return 'https://example.com/reports/$reportId/download';
    } catch (e) {
      return 'https://example.com/reports/$reportId/download';
    }
  }
}
