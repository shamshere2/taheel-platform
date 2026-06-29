import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

import '../../../../shared/widgets/outline_button.dart';
import '../../../../shared/widgets/primary_button.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),

      child: Column(
        children: [
          Container(
            height: 250,

            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withOpacity(.1),
                  AppColors.accent.withOpacity(.1),
                ],
              ),

              borderRadius: BorderRadius.circular(24),
            ),

            child: const Center(
              child: Icon(
                Icons.psychology_alt,
                size: 100,
                color: AppColors.primary,
              ),
            ),
          ),

          const SizedBox(height: 24),

          Text('تأهيل', style: AppTextStyles.displayLarge),

          const SizedBox(height: 12),

          Text(
            'منصة ذكية لمتابعة الأطفال وتطوير الخطط العلاجية',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium,
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  title: 'ابدأ الآن',
                  onTap: () {},
                  label: '',
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: OutlineButton(title: 'اعرف أكثر', onTap: () {}),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
