import 'package:taheal_platform/features/reports/data/models/report_details_model.dart';
import 'package:taheal_platform/features/reports/domain/repositories/reports_repository.dart';

class GetReportDetailsUseCase {
  final ReportsRepository repository;

  GetReportDetailsUseCase(this.repository);

  Future<ReportDetailsModel> call(int reportId) {
    return repository.getReportDetails(reportId);
  }
}

class ViewPdfUseCase {
  final ReportsRepository repository;

  ViewPdfUseCase(this.repository);

  Future<String> call(int reportId) {
    return repository.viewPdf(reportId);
  }
}

class DownloadPdfUseCase {
  final ReportsRepository repository;

  DownloadPdfUseCase(this.repository);

  Future<String> call(int reportId) {
    return repository.downloadPdf(reportId);
  }
}

class GeneratePdfUseCase {
  final ReportsRepository repository;

  GeneratePdfUseCase(this.repository);

  Future<String> call(int reportId) {
    return repository.generatePdf(reportId);
  }
}
