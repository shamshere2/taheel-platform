import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';
import '../../models/child_progress_model.dart';

class ProgressChartCard extends StatelessWidget {
  final List<ChartData> chartData;

  const ProgressChartCard({super.key, required this.chartData});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.cardShadow.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'التقدم خلال الوقت',
              style: AppTextStyles.titleLarge.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'متابعة تطور طفلك',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: chartData
                    .map(
                      (data) => _BarChartItem(
                        label: data.label,
                        value: data.value,
                        maxValue: 100,
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 24),
            Container(height: 1, color: const Color(0xFFDCEDEB)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 24,
              runSpacing: 12,
              children: [
                _LegendItem(color: const Color(0xFF5B8DEF), label: 'النطق'),
                _LegendItem(color: const Color(0xFF34C78A), label: 'التواصل'),
                _LegendItem(
                  color: const Color(0xFFF7A84A),
                  label: 'المهارات الحركية',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BarChartItem extends StatelessWidget {
  final String label;
  final double value;
  final double maxValue;

  const _BarChartItem({
    required this.label,
    required this.value,
    required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (value / maxValue) * 100;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 32,
          height: 120 * (percentage / 100),
          decoration: BoxDecoration(
            color: const Color(0xFF5B8DEF),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
