import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';
import 'package:taheal_platform/features/children/presentation/cubit/children_state.dart';

class ChildrenCubit extends Cubit<ChildrenState> {
  final ChildrenRepository repository;

  ChildrenCubit({required this.repository}) : super(const ChildrenLoading());

  Future<void> loadChildren() async {
    emit(const ChildrenLoading());
    try {
      final children = await repository.fetchChildren();
      if (children.isEmpty) {
        emit(const ChildrenEmpty());
      } else {
        emit(ChildrenLoaded(children));
      }
    } catch (_) {
      emit(const ChildrenError('فشل تحميل بيانات الأطفال'));
    }
  }
}
