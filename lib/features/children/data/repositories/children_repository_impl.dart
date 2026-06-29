import 'package:taheal_platform/features/children/data/models/create_child_dto.dart';
import 'package:taheal_platform/features/children/data/datasources/children_remote_data_source.dart';
import 'package:taheal_platform/features/children/data/mappers/children_mapper.dart';
import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';
import 'package:taheal_platform/features/children/models/child_home_plan_model.dart';
import 'package:taheal_platform/features/children/models/child_model.dart';
import 'package:taheal_platform/features/children/models/child_profile_model.dart';
import 'package:taheal_platform/features/children/models/child_progress_model.dart';
import 'package:taheal_platform/features/children/models/child_session_model.dart';

class ChildrenRepositoryImpl implements ChildrenRepository {
  final ChildrenRemoteDataSource remoteDataSource;

  ChildrenRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ChildModel>> fetchChildren() async {
    final apiModels = await remoteDataSource.fetchParentChildren();
    return apiModels.map(ChildrenMapper.toChildModel).toList();
  }

  @override
  Future<ChildProfileModel> fetchChildProfile(String childId) async {
    final apiModel = await remoteDataSource.fetchChildById(childId);
    return ChildrenMapper.toProfileModel(apiModel);
  }

  @override
  Future<ChildProgressModel> fetchChildProgress({
    required String childId,
    required ChildProfileModel profile,
  }) async {
    final sessions = await remoteDataSource.fetchChildSessions(childId);

    final totalSessions = sessions.length;

    final doneSessions = sessions
        .where((s) => s.title.toLowerCase() == 'done')
        .length;

    final progressPercentage = totalSessions > 0
        ? doneSessions / totalSessions
        : 0.0;

    final lastSessionDate = sessions.isNotEmpty
        ? _formatDate(sessions.first.sessionDate)
        : '';

    return ChildProgressModel(
      id: profile.id,
      name: profile.fullName,
      age: profile.age,
      lastReport: '',
      lastReportDate: '',
      lastSession: lastSessionDate,
      progressPercentage: progressPercentage,
      nextSession: '',
      totalSessions: totalSessions,
      stats: [],
    );
  }

  @override
  Future<ChildHomePlanModel> fetchChildHomePlan({
    required String childId,
    required ChildProfileModel profile,
  }) async {
    try {
      final plan = await remoteDataSource.fetchChildHomePlan(childId);
      return ChildrenMapper.toHomePlanModel(plan: plan, profile: profile);
    } on Exception {
      // مفيش خطة لحد دلوقتي — رجّع موديل فاضي
      return ChildHomePlanModel(
        id: profile.id,
        name: profile.fullName,
        age: profile.age,
        status: profile.status,
        planTitle: 'لا توجد خطة حالياً',
        planSubtitle: '',
        tasks: [],
      );
    }
  }

  @override
  Future<List<SessionCard>> fetchChildSessions(String childId) async {
    final sessions = await remoteDataSource.fetchChildSessions(childId);
    return ChildrenMapper.toSessionCards(sessions);
  }

  @override
  Future<void> addChild({
    required String fullName,
    required DateTime dateOfBirth,
    required String gender,
    required String diagnosisType,
    required String diagnosisDetails,
    required int specialistId,
    required int parentId,
  }) async {
    final dto = CreateChildDto(
      fullName: fullName,
      dateOfBirth: dateOfBirth,
      gender: gender,
      diagnosisType: diagnosisType,
      diagnosisDetails: diagnosisDetails,
      specialistId: specialistId,
      parentId: parentId,
    );
    await remoteDataSource.addChild(dto);
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return '${date.day}/${date.month}/${date.year}';
  }
}
