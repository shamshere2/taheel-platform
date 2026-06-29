import 'package:equatable/equatable.dart';
import 'package:taheal_platform/features/rehabilitation_plan/data/models/rehabilitation_plan_model.dart';

abstract class RehabilitationPlanState extends Equatable {
  const RehabilitationPlanState();

  @override
  List<Object?> get props => [];
}

class RehabilitationPlanInitial extends RehabilitationPlanState {
  const RehabilitationPlanInitial();
}

class RehabilitationPlanLoading extends RehabilitationPlanState {
  const RehabilitationPlanLoading();
}

class RehabilitationPlanLoaded extends RehabilitationPlanState {
  final List<RehabilitationPlanModel> plans;
  final int currentPage;
  final bool hasMore;

  const RehabilitationPlanLoaded({
    required this.plans,
    this.currentPage = 1,
    this.hasMore = false,
  });

  @override
  List<Object?> get props => [plans, currentPage, hasMore];
}

class RehabilitationPlanEmpty extends RehabilitationPlanState {
  const RehabilitationPlanEmpty();
}

class RehabilitationPlanError extends RehabilitationPlanState {
  final String message;

  const RehabilitationPlanError(this.message);

  @override
  List<Object?> get props => [message];
}
