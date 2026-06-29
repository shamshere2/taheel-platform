import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';

class EmptyChildCard extends StatelessWidget {
  const EmptyChildCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFDCEDEB),
          width: 2,
          strokeAlign: BorderSide.strokeAlignOutside,
        ),
      ),
    );
  }
}
