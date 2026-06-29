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

  Future<bool> addChild({
    required String fullName,
    required DateTime dateOfBirth,
    required String gender,
    required String diagnosisType,
    required String diagnosisDetails,
    required int specialistId,
    required int parentId,
  }) async {
    try {
      await repository.addChild(
        fullName: fullName,
        dateOfBirth: dateOfBirth,
        gender: gender,
        diagnosisType: diagnosisType,
        diagnosisDetails: diagnosisDetails,
        specialistId: specialistId,
        parentId: parentId,
      );
      await loadChildren();
      return true;
    } catch (e) {
      emit(ChildrenError('فشل إضافة الطفل: ${e.toString()}'));
      return false;
    }
  }
}
