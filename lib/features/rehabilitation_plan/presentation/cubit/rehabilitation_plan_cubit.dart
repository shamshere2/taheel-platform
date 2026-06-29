import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/rehabilitation_plan/domain/usecases/get_rehabilitation_plans_usecase.dart';
import 'package:taheal_platform/features/rehabilitation_plan/presentation/cubit/rehabilitation_plan_state.dart';

class RehabilitationPlanCubit extends Cubit<RehabilitationPlanState> {
  final GetRehabilitationPlansUseCase getPlansUseCase;

  static const int _pageSize = 20;

  RehabilitationPlanCubit({required this.getPlansUseCase})
    : super(const RehabilitationPlanInitial());

  Future<void> loadPlans({required int childId, int page = 1}) async {
    emit(const RehabilitationPlanLoading());

    try {
      final plans = await getPlansUseCase(
        childId,
        page: page,
        pageSize: _pageSize,
      );

      if (plans.isEmpty) {
        emit(const RehabilitationPlanEmpty());
        return;
      }

      emit(
        RehabilitationPlanLoaded(
          plans: plans,
          currentPage: page,
          hasMore: plans.length >= _pageSize,
        ),
      );
    } catch (error) {
      emit(
        RehabilitationPlanError(
          error is Exception ? error.toString() : 'فشل تحميل خطط إعادة التأهيل',
        ),
      );
    }
  }

  Future<void> loadNextPage({required int childId}) async {
    final currentState = state;
    if (currentState is! RehabilitationPlanLoaded || !currentState.hasMore) {
      return;
    }

    try {
      final nextPage = currentState.currentPage + 1;
      final newPlans = await getPlansUseCase(
        childId,
        page: nextPage,
        pageSize: _pageSize,
      );

      if (newPlans.isEmpty) {
        emit(
          RehabilitationPlanLoaded(
            plans: currentState.plans,
            currentPage: currentState.currentPage,
            hasMore: false,
          ),
        );
        return;
      }

      emit(
        RehabilitationPlanLoaded(
          plans: [...currentState.plans, ...newPlans],
          currentPage: nextPage,
          hasMore: newPlans.length >= _pageSize,
        ),
      );
    } catch (error) {
      emit(
        RehabilitationPlanError(
          error is Exception
              ? error.toString()
              : 'فشل تحميل المزيد من خطط إعادة التأهيل',
        ),
      );
    }
  }
}
