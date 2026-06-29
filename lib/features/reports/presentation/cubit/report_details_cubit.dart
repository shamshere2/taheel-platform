import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/reports/data/models/report_details_model.dart';
import 'package:taheal_platform/features/reports/domain/usecases/get_report_details_usecase.dart';
part 'report_details_state.dart';

class ReportDetailsCubit extends Cubit<ReportDetailsState> {
  final GetReportDetailsUseCase getReportDetailsUseCase;
  final ViewPdfUseCase viewPdfUseCase;
  final DownloadPdfUseCase downloadPdfUseCase;
  final GeneratePdfUseCase generatePdfUseCase;

  ReportDetailsCubit({
    required this.getReportDetailsUseCase,
    required this.viewPdfUseCase,
    required this.downloadPdfUseCase,
    required this.generatePdfUseCase,
  }) : super(ReportDetailsInitial());

  Future<void> loadReportDetails(int reportId) async {
    emit(ReportDetailsLoading());
    try {
      final reportDetails = await getReportDetailsUseCase(reportId);
      emit(ReportDetailsLoaded(reportDetails));
    } catch (e) {
      emit(ReportDetailsError(e.toString()));
    }
  }

  Future<void> viewPdf(int reportId) async {
    try {
      final url = await viewPdfUseCase(reportId);
      emit(PdfUrlGenerated(url, isPdf: true));
    } catch (e) {
      emit(ReportDetailsError(e.toString()));
    }
  }

  Future<void> downloadPdf(int reportId) async {
    try {
      final url = await downloadPdfUseCase(reportId);
      emit(PdfDownloadStarted(url));
    } catch (e) {
      emit(ReportDetailsError(e.toString()));
    }
  }

  Future<void> generatePdf(int reportId) async {
    try {
      final url = await generatePdfUseCase(reportId);
      emit(PdfUrlGenerated(url, isPdf: true));
    } catch (e) {
      emit(ReportDetailsError(e.toString()));
    }
  }
}
