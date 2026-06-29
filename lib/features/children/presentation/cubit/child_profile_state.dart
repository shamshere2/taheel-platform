import 'package:equatable/equatable.dart';
import 'package:taheal_platform/features/children/models/child_home_plan_model.dart';
import 'package:taheal_platform/features/children/models/child_model.dart';
import 'package:taheal_platform/features/children/models/child_profile_model.dart';
import 'package:taheal_platform/features/children/models/child_progress_model.dart';
import 'package:taheal_platform/features/children/models/child_session_model.dart';

abstract class ChildProfileState extends Equatable {
  const ChildProfileState();

  @override
  List<Object?> get props => [];
}

class ChildProfileLoading extends ChildProfileState {
  final ChildModel? previewChild;

  const ChildProfileLoading({this.previewChild});

  @override
  List<Object?> get props => [previewChild];
}

class ChildProfileLoaded extends ChildProfileState {
  final ChildModel child;
  final ChildProfileModel profile;
  final ChildProgressModel progress;
  final ChildHomePlanModel homePlan;
  final ChildSessionModel sessionModel;
  final List<SessionCard> sessions;

  const ChildProfileLoaded({
    required this.child,
    required this.profile,
    required this.progress,
    required this.homePlan,
    required this.sessionModel,
    required this.sessions,
  });

  @override
  List<Object?> get props => [
        child,
        profile,
        progress,
        homePlan,
        sessionModel,
        sessions,
      ];
}

class ChildProfileEmpty extends ChildProfileState {
  const ChildProfileEmpty();
}

class ChildProfileError extends ChildProfileState {
  final String message;
  final ChildModel? previewChild;

  const ChildProfileError({
    required this.message,
    this.previewChild,
  });

  @override
  List<Object?> get props => [message, previewChild];
}
