import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';
import 'package:taheal_platform/features/children/presentation/navigation/children_navigation.dart';
import 'package:taheal_platform/features/children/presentation/widgets/children_bottom_nav_bar.dart';
import 'package:taheal_platform/features/rehabilitation_plan/domain/repositories/rehabilitation_plan_repository.dart';
import 'package:taheal_platform/features/rehabilitation_plan/domain/usecases/get_rehabilitation_plans_usecase.dart';
import 'package:taheal_platform/features/rehabilitation_plan/models/rehabilitation_plan_enums.dart';
import 'package:taheal_platform/features/rehabilitation_plan/presentation/cubit/rehabilitation_plan_cubit.dart';
import 'package:taheal_platform/features/rehabilitation_plan/presentation/cubit/rehabilitation_plan_state.dart';
import 'package:taheal_platform/features/rehabilitation_plan/presentation/widgets/rehabilitation_plans_table.dart';
import 'package:taheal_platform/features/reports/presentation/widgets/reports_app_bar.dart';
import 'package:taheal_platform/features/reports/presentation/widgets/reports_header.dart';
import 'package:taheal_platform/shared/widgets/status_badge.dart';

class RehabilitationPlanPage extends StatelessWidget {
  final int childId;

  const RehabilitationPlanPage({super.key, this.childId = 1});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RehabilitationPlanCubit(
        getPlansUseCase: GetRehabilitationPlansUseCase(
          context.read<RehabilitationPlanRepository>(),
        ),
      )..loadPlans(childId: childId),
      child: _RehabilitationPlanView(childId: childId),
    );
  }
}

class _RehabilitationPlanView extends StatefulWidget {
  final int childId;

  const _RehabilitationPlanView({required this.childId});

  @override
  State<_RehabilitationPlanView> createState() =>
      _RehabilitationPlanViewState();
}

class _RehabilitationPlanViewState extends State<_RehabilitationPlanView> {
  int _selectedNavIndex = 4;

  void _reloadPlans() {
    context.read<RehabilitationPlanCubit>().loadPlans(childId: widget.childId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ReportsAppBar(title: 'تأهيل', notificationCount: 3),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const ReportsHeader(
              title: 'خطة إعادة التأهيل',
              subtitle: 'عرض ومتابعة الخطط التأهيلية الخاصة بالطفل',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child:
                  BlocBuilder<RehabilitationPlanCubit, RehabilitationPlanState>(
                    builder: (context, state) {
                      if (state is RehabilitationPlanInitial ||
                          state is RehabilitationPlanLoading) {
                        return const RehabilitationPlansTable.loading();
                      }

                      if (state is RehabilitationPlanEmpty) {
                        return const RehabilitationPlansTable.empty();
                      }

                      if (state is RehabilitationPlanError) {
                        return RehabilitationPlansTable.error(
                          errorMessage: state.message,
                          onRetry: _reloadPlans,
                        );
                      }

                      if (state is RehabilitationPlanLoaded) {
                        return RehabilitationPlansTable.data(
                          plans: state.plans,
                        );
                      }

                      return const RehabilitationPlansTable.loading();
                    },
                  ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'معلومات إضافية',
                    style: AppTextStyles.titleSmall.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _LegendItem(
                    label: 'الحالات',
                    items: RehabilitationPlanStatus.legendValues
                        .map((status) => status.displayLabel)
                        .toList(),
                  ),
                  const SizedBox(height: 12),
                  _LegendItem(
                    label: 'مستويات التقدم',
                    items: RehabilitationPlanProgress.legendValues
                        .map((progress) => progress.displayLabel)
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: ChildrenBottomNavBar(
        selectedIndex: _selectedNavIndex,
        onItemTapped: (index) {
          setState(() => _selectedNavIndex = index);
          ChildrenNavigation.handleChildrenBottomNav(
            context,
            index,
            activeIndex: 4,
          );
        },
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final String label;
  final List<String> items;

  const _LegendItem({required this.label, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.secondary),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: items.map((item) => StatusBadge(status: item)).toList(),
          ),
        ],
      ),
    );
  }
}
