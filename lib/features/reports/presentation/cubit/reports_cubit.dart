import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/reports/domain/repositories/reports_repository.dart';
import 'reports_state.dart';

class ReportsCubit extends Cubit<ReportsState> {
  final ReportsRepository repository;

  ReportsCubit({required this.repository}) : super(const ReportsLoading());

  Future<void> loadReports(String childId) async {
    emit(const ReportsLoading());
    try {
      final reports = await repository.fetchReportsByChild(childId);
      if (reports.isEmpty) {
        emit(const ReportsEmpty());
        return;
      }
      emit(ReportsLoaded(reports));
    } catch (e) {
      emit(ReportsError(e.toString()));
    }
  }
}
