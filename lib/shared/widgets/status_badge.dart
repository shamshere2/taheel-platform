import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'ممتاز':
      case 'excellent':
        return const Color(0xFF10B981);
      case 'متوسط':
      case 'average':
        return const Color(0xFFF59E0B);
      case 'جيد':
      case 'good':
        return const Color(0xFF3B82F6);
      case 'مكتمل':
      case 'completed':
        return const Color(0xFF8B5CF6);
      case 'نشط':
      case 'active':
        return AppColors.primary;
      default:
        return AppColors.textLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getStatusColor().withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: AppTextStyles.labelSmall.copyWith(
          color: _getStatusColor(),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
