import 'package:equatable/equatable.dart';
import 'package:taheal_platform/features/children/models/child_model.dart';

abstract class ChildrenState extends Equatable {
  const ChildrenState();

  @override
  List<Object?> get props => [];
}

class ChildrenLoading extends ChildrenState {
  const ChildrenLoading();
}

class ChildrenLoaded extends ChildrenState {
  final List<ChildModel> children;

  const ChildrenLoaded(this.children);

  @override
  List<Object?> get props => [children];
}

class ChildrenEmpty extends ChildrenState {
  const ChildrenEmpty();
}

class ChildrenError extends ChildrenState {
  final String message;

  const ChildrenError(this.message);

  @override
  List<Object?> get props => [message];
}
