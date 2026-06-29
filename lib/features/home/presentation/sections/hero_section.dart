import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/buttons/primary_button.dart';
import '../../../../core/widgets/buttons/outline_button.dart';
import '../widgets/floating_badge.dart';
import '../widgets/stat_item.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    Future.delayed(
      const Duration(milliseconds: 200),
      () => _controller.forward(),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          margin: const EdgeInsets.fromLTRB(20, 24, 20, 0),
          child: Column(
            children: [
              // Illustration
              Container(
                height: 220,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary.withOpacity(0.08),
                      AppColors.accent.withOpacity(0.12),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Stack(
                  children: [
                    // Decorative circles
                    Positioned(
                      top: -20,
                      right: -20,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary.withOpacity(0.1),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -30,
                      left: -30,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.accent.withOpacity(0.08),
                        ),
                      ),
                    ),
                    // Center illustration
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [_buildBrainIllustration()],
                      ),
                    ),
                    // Floating badges
                    Positioned(
                      top: 20,
                      left: 20,
                      child: FloatingBadge(
                        icon: Icons.auto_awesome,
                        label: 'ذكاء اصطناعي',
                        color: AppColors.primary,
                      ),
                    ),
                    Positioned(
                      bottom: 20,
                      right: 20,
                      child: FloatingBadge(
                        icon: Icons.trending_up,
                        label: 'تطور مستمر',
                        color: AppColors.accent,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              // Title
              Text(
                'نظام علاج الأطفال\nوتأخر الذكاء الاصطناعي',
                style: AppTextStyles.displayLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 14),
              // Subtitle
              Text(
                'منصة متكاملة تستخدم الذكاء الاصطناعي لتحليل ومتابعة تطور الأطفال، وتقديم خطط علاجية مخصصة بإشراف متخصصين.',
                style: AppTextStyles.bodyMedium.copyWith(fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              // CTA Buttons
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(label: 'ابدأ مجاناً', onTap: () {}),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlineButton(label: 'تعرف أكثر', onTap: () {}),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Stats row
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const StatItem(value: '+5000', label: 'طفل مستفيد'),
                    const VerticalDivider(),
                    const StatItem(value: '98%', label: 'نسبة الرضا'),
                    const VerticalDivider(),
                    const StatItem(value: '+200', label: 'متخصص'),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBrainIllustration() {
    return Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Icon(Icons.psychology_alt, size: 52, color: Colors.white),
          Positioned(
            top: 12,
            right: 8,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.star, size: 12, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
