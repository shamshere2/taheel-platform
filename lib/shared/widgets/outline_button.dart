import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class OutlineButton extends StatelessWidget {
  final String title;

  final VoidCallback onTap;

  const OutlineButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 50,

        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primary),

          borderRadius: BorderRadius.circular(14),
        ),

        child: Center(
          child: Text(
            title,
            style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}
