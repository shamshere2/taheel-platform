import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';
import '../../models/child_home_plan_model.dart';
import 'home_plan_summary_card.dart';
import 'home_task_card.dart';

class ChildHomePlanTabContent extends StatefulWidget {
  final ChildHomePlanModel plan;

  const ChildHomePlanTabContent({
    super.key,
    required this.plan,
  });

  @override
  State<ChildHomePlanTabContent> createState() =>
      _ChildHomePlanTabContentState();
}

class _ChildHomePlanTabContentState extends State<ChildHomePlanTabContent> {
  late ChildHomePlanModel _plan;

  @override
  void initState() {
    super.initState();
    _plan = widget.plan;
  }

  @override
  void didUpdateWidget(covariant ChildHomePlanTabContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.plan.id != widget.plan.id) {
      _plan = widget.plan;
    }
  }

  void _toggleTaskCompletion(int taskIndex) {
    setState(() {
      _plan.tasks[taskIndex].isCompleted = !_plan.tasks[taskIndex].isCompleted;
    });
    // TODO: PATCH task completion via Child Repository
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 20, bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TODO: Replace plan summary with API response from Child Repository
          HomePlanSummaryCard(
            title: _plan.planTitle,
            subtitle: _plan.planSubtitle,
            completedTasks: _plan.completedTasksCount,
            totalTasks: _plan.totalTasksCount,
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'المهام اليومية',
                  style: AppTextStyles.titleLarge.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                // TODO: Replace tasks with API response from Child Repository
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _plan.tasks.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return HomeTaskCard(
                      task: _plan.tasks[index],
                      onCheckChanged: (_) => _toggleTaskCompletion(index),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
