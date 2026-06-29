import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';
import '../../models/child_progress_model.dart';

class PerformanceIndicators extends StatelessWidget {
  final List<ProgressStat> stats;

  const PerformanceIndicators({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الأداء',
            style: AppTextStyles.titleLarge.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: stats.length,
            itemBuilder: (context, index) {
              return _PerformanceCard(stat: stats[index]);
            },
          ),
        ],
      ),
    );
  }
}

class _PerformanceCard extends StatelessWidget {
  final ProgressStat stat;

  const _PerformanceCard({required this.stat});

  Color _getProgressColor(double percentage) {
    if (percentage >= 80) return const Color(0xFF34C78A);
    if (percentage >= 60) return const Color(0xFFF7A84A);
    return const Color(0xFFEF4444);
  }

  @override
  Widget build(BuildContext context) {
    final progressColor = _getProgressColor(stat.percentage);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            stat.label,
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Column(
            children: [
              Text(
                '${stat.percentage.toStringAsFixed(0)}%',
                style: AppTextStyles.displayMedium.copyWith(
                  color: progressColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: stat.percentage / 100,
                  minHeight: 6,
                  backgroundColor: const Color(0xFFF0F0F0),
                  valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
