import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/children/domain/models/child_model.dart';
import 'package:taheal_platform/features/children/domain/models/session_model.dart';
import 'package:taheal_platform/features/children/domain/models/skill_progress_model.dart';
import 'package:taheal_platform/features/children/domain/models/task_model.dart';
import 'package:taheal_platform/features/dashboard/domain/models/dashboard_overview_model.dart';
import 'package:taheal_platform/features/dashboard/domain/usecases/fetch_dashboard_overview_usecase.dart';
import 'package:taheal_platform/features/dashboard/presentation/cubit/dashboard_state.dart';
import 'package:taheal_platform/features/reports/domain/models/report_model.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final FetchDashboardOverviewUseCase fetchDashboardOverviewUseCase;

  DashboardCubit({required this.fetchDashboardOverviewUseCase})
    : super(DashboardLoaded(_buildMockOverview()));

  Future<void> loadDashboard() async {
    emit(DashboardLoaded(_buildMockOverview()));
  }

  Future<void> retryLoadDashboard() async {
    await loadDashboard();
  }

  static DashboardOverviewModel _buildMockOverview() {
    return DashboardOverviewModel(
      totalChildren: 3,
      overallProgress: 0.82,
      lastSession: 'أمس · جلسة مهارات لغوية',
      nextSession: 'غدًا · 10:00',
      childrenPreview: [
        ChildModel(
          id: '1',
          name: 'عمر',
          age: 6,
          status: 'متقدم',
          progress: 0.82,
          avatar: '',
          therapistName: 'د. سارة',
          skills: [
            SkillProgressModel(name: 'اللغة', percent: 0.84),
            SkillProgressModel(name: 'الحركة', percent: 0.79),
          ],
          weeklyProgress: [0.65, 0.72, 0.78, 0.82, 0.86],
          dailyTasks: [
            TaskModel(
              title: 'تمارين التحدث',
              description: 'ممارسة 10 دقائق يوميًا',
              completed: true,
            ),
          ],
          sessions: [
            SessionModel(
              title: 'جلسة مهارات لغوية',
              date: 'أمس',
              duration: '30 دقيقة',
              therapistName: 'د. سارة',
              status: 'مكتملة',
            ),
          ],
        ),
        ChildModel(
          id: '2',
          name: 'ليان',
          age: 8,
          status: 'مستقر',
          progress: 0.74,
          avatar: '',
          therapistName: 'د. أحمد',
          skills: [
            SkillProgressModel(name: 'الانتباه', percent: 0.76),
            SkillProgressModel(name: 'الذاكرة', percent: 0.71),
          ],
          weeklyProgress: [0.58, 0.64, 0.69, 0.74, 0.76],
          dailyTasks: [
            TaskModel(
              title: 'تمارين الذاكرة',
              description: 'تكرار 5 صور يوميًا',
              completed: false,
            ),
          ],
          sessions: [
            SessionModel(
              title: 'جلسة الانتباه',
              date: 'قبل 3 أيام',
              duration: '25 دقيقة',
              therapistName: 'د. أحمد',
              status: 'مكتملة',
            ),
          ],
        ),
      ],
      latestReports: [
        ReportModel(
          id: 'r1',
          childName: 'عمر',
          date: '2026-06-25',
          status: 'مكتمل',
          overallProgress: 0.82,
          skills: [SkillProgressModel(name: 'اللغة', percent: 0.84)],
          therapistNotes: 'تحسن ملحوظ في التفاعل اليومي.',
          recommendations: 'الاستمرار في التمارين اليومية.',
        ),
      ],
    );
  }
}
