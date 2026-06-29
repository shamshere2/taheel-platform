import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/children/data/mappers/children_mapper.dart';
import 'package:taheal_platform/features/children/domain/usecases/get_child_home_plan_usecase.dart';
import 'package:taheal_platform/features/children/domain/usecases/get_child_profile_usecase.dart';
import 'package:taheal_platform/features/children/domain/usecases/get_child_progress_usecase.dart';
import 'package:taheal_platform/features/children/domain/usecases/get_child_sessions_usecase.dart';
import 'package:taheal_platform/features/children/models/child_home_plan_model.dart';
import 'package:taheal_platform/features/children/models/child_model.dart';
import 'package:taheal_platform/features/children/models/child_profile_model.dart';
import 'package:taheal_platform/features/children/models/child_progress_model.dart';
import 'package:taheal_platform/features/children/models/child_session_model.dart';
import 'package:taheal_platform/features/children/presentation/cubit/child_profile_state.dart';

class ChildProfileCubit extends Cubit<ChildProfileState> {
  final GetChildProfileUseCase getChildProfileUseCase;
  final GetChildProgressUseCase getChildProgressUseCase;
  final GetChildHomePlanUseCase getChildHomePlanUseCase;
  final GetChildSessionsUseCase getChildSessionsUseCase;

  ChildProfileCubit({
    required this.getChildProfileUseCase,
    required this.getChildProgressUseCase,
    required this.getChildHomePlanUseCase,
    required this.getChildSessionsUseCase,
  }) : super(const ChildProfileLoading());

  Future<void> loadChildDetails({
    required String childId,
    ChildModel? previewChild,
  }) async {
    if (childId.isEmpty) {
      emit(const ChildProfileEmpty());
      return;
    }

    emit(ChildProfileLoading(previewChild: previewChild));

    try {
      final profile = await getChildProfileUseCase(childId);

      final results = await Future.wait<dynamic>([
        getChildProgressUseCase(childId: childId, profile: profile),
        getChildHomePlanUseCase(childId: childId, profile: profile),
        getChildSessionsUseCase(childId),
      ]);

      final progress = results[0] as ChildProgressModel;
      final homePlan = results[1] as ChildHomePlanModel;
      final sessions = results[2] as List<SessionCard>;

      final child = _mergeChildModel(
        previewChild: previewChild,
        profile: profile,
        progress: progress,
      );

      emit(
        ChildProfileLoaded(
          child: child,
          profile: profile,
          progress: progress,
          homePlan: homePlan,
          sessionModel: ChildrenMapper.toSessionHeaderFromCards(
            profile: profile,
            sessions: sessions,
          ),
          sessions: sessions,
        ),
      );
    } catch (_) {
      emit(
        ChildProfileError(
          message: 'فشل تحميل بيانات الطفل',
          previewChild: previewChild,
        ),
      );
    }
  }

  ChildModel _mergeChildModel({
    ChildModel? previewChild,
    required ChildProfileModel profile,
    required ChildProgressModel progress,
  }) {
    return ChildModel(
      id: profile.id,
      name: profile.fullName.isNotEmpty
          ? profile.fullName
          : (previewChild?.name ?? ''),
      age: profile.age > 0 ? profile.age : (previewChild?.age ?? 0),
      status: profile.status.isNotEmpty
          ? profile.status
          : (previewChild?.status ?? ''),
      progressTitle: profile.diagnosisType.isNotEmpty
          ? profile.diagnosisType
          : (previewChild?.progressTitle ?? ''),
      progressPercentage: progress.progressPercentage > 0
          ? progress.progressPercentage
          : (previewChild?.progressPercentage ?? 0),
      lastSession: progress.lastSession.isNotEmpty
          ? progress.lastSession
          : (previewChild?.lastSession ?? ''),
      avatarUrl: profile.avatarUrl ?? previewChild?.avatarUrl,
    );
  }
}
