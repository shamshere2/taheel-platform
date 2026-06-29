import 'package:taheal_platform/features/children/domain/models/child_model.dart';
import 'package:taheal_platform/features/children/domain/models/session_model.dart';
import 'package:taheal_platform/features/children/domain/models/skill_progress_model.dart';
import 'package:taheal_platform/features/children/domain/models/task_model.dart';
import 'package:taheal_platform/features/dashboard/domain/models/dashboard_overview_model.dart';
import 'package:taheal_platform/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:taheal_platform/features/reports/domain/models/report_model.dart';
import '../datasources/dashboard_remote_data_source.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource remoteDataSource;

  DashboardRepositoryImpl({required this.remoteDataSource});

  @override
  Future<DashboardOverviewModel> fetchDashboardOverview() async {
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
