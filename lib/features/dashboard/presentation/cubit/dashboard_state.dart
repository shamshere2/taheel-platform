import 'package:equatable/equatable.dart';
import 'package:taheal_platform/features/dashboard/domain/models/dashboard_overview_model.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardLoaded extends DashboardState {
  final DashboardOverviewModel overview;

  const DashboardLoaded(this.overview);

  @override
  List<Object?> get props => [overview];
}

class DashboardEmpty extends DashboardState {
  const DashboardEmpty();
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
