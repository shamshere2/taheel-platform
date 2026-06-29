import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';
import '../../data/models/report_details_model.dart';

class SpecialistReportCard extends StatelessWidget {
  final ReportDetailsModel report;

  const SpecialistReportCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.1),
            width: 1,
          ),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection('ملاحظات الجلسة', report.sessionObservations),
            const SizedBox(height: 20),
            _buildSection('تقييم التقدم', report.progressAssessment),
            const SizedBox(height: 20),
            _buildSection('التحديات المرصودة', report.challengesNoticed),
            const SizedBox(height: 20),
            _buildSection(
              'توصيات للآباء والأمهات',
              report.recommendationsForParents,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.titleSmall.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.1),
              width: 1,
            ),
          ),
          child: Text(
            content,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textPrimary,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
