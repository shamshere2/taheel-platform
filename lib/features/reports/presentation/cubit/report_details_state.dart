part of 'report_details_cubit.dart';

abstract class ReportDetailsState {
  const ReportDetailsState();
}

class ReportDetailsInitial extends ReportDetailsState {
  const ReportDetailsInitial();
}

class ReportDetailsLoading extends ReportDetailsState {
  const ReportDetailsLoading();
}

class ReportDetailsLoaded extends ReportDetailsState {
  final ReportDetailsModel reportDetails;

  const ReportDetailsLoaded(this.reportDetails);
}

class ReportDetailsError extends ReportDetailsState {
  final String message;

  const ReportDetailsError(this.message);
}

class PdfUrlGenerated extends ReportDetailsState {
  final String url;
  final bool isPdf;

  const PdfUrlGenerated(this.url, {this.isPdf = false});
}

class PdfDownloadStarted extends ReportDetailsState {
  final String url;

  const PdfDownloadStarted(this.url);
}
