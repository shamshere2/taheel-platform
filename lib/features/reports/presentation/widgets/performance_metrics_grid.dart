import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';
import '../../data/models/report_details_model.dart';
import 'package:taheal_platform/shared/widgets/progress_indicator_card.dart';

class PerformanceMetricsGrid extends StatelessWidget {
  final ReportDetailsModel report;

  const PerformanceMetricsGrid({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final metrics = [
      {'title': 'المهارات الحركية', 'score': report.motorSkillsScore},
      {'title': 'التوازن', 'score': report.balanceScore},
      {'title': 'المرونة', 'score': report.flexibilityScore},
      {'title': 'التنسيق', 'score': report.coordinationScore},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.9,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: metrics.length,
        itemBuilder: (context, index) {
          final metric = metrics[index];
          final score = metric['score'] as int;
          return PerformanceMetricCard(
            title: metric['title'] as String,
            score: score,
          );
        },
      ),
    );
  }
}

class PerformanceMetricCard extends StatelessWidget {
  final String title;
  final int score;

  const PerformanceMetricCard({
    super.key,
    required this.title,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    final scoreColor = metricScoreColor(score);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.titleSmall.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: ProgressIndicatorCard(
              percentage: score,
              color: scoreColor,
              diameter: 88,
            ),
          ),
        ],
      ),
    );
  }
}
