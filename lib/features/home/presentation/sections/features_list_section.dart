import 'package:flutter/material.dart';
import 'package:taheal_platform/core/theme/app_colors.dart';
import 'package:taheal_platform/features/home/presentation/widgets/feature_card.dart';

class FeaturesListSection extends StatelessWidget {
  const FeaturesListSection({super.key});

  static const List<Map<String, dynamic>> features = [
    {
      'icon': Icons.psychology_outlined,
      'title': 'تحليل بالذكاء الاصطناعي',
      'desc': 'تحليل دقيق لحالة الطفل باستخدام خوارزميات متطورة.',
      'colorIndex': 0,
    },
    {
      'icon': Icons.fitness_center_outlined,
      'title': 'تمارين تفاعلية',
      'desc': 'أنشطة ممتعة وهادفة مصممة لتطوير مهارات الطفل.',
      'colorIndex': 1,
    },
    {
      'icon': Icons.bar_chart_rounded,
      'title': 'تقارير التقدم',
      'desc': 'تقارير تفصيلية دورية لمتابعة مسيرة تطور طفلك.',
      'colorIndex': 2,
    },
    {
      'icon': Icons.support_agent_outlined,
      'title': 'جلسات دعم للأطفال',
      'desc': 'جلسات فردية مع متخصصين معتمدين عبر المنصة.',
      'colorIndex': 3,
    },
    {
      'icon': Icons.quiz_outlined,
      'title': 'اختبارات ذكية',
      'desc': 'تقييمات تكيفية تضمن قياس المستوى الحقيقي.',
      'colorIndex': 4,
    },
    {
      'icon': Icons.notifications_active_outlined,
      'title': 'إشعارات للوالدين',
      'desc': 'تنبيهات فورية بآخر تطورات ومستجدات طفلك.',
      'colorIndex': 5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        children: features.asMap().entries.map((entry) {
          final i = entry.key;
          final feature = entry.value;
          return _AnimatedFeatureCard(
            icon: feature['icon'] as IconData,
            title: feature['title'] as String,
            desc: feature['desc'] as String,
            color: AppColors.featureColors[feature['colorIndex'] as int],
            delay: Duration(milliseconds: 100 * i),
          );
        }).toList(),
      ),
    );
  }
}

class _AnimatedFeatureCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String desc;
  final Color color;
  final Duration delay;

  const _AnimatedFeatureCard({
    required this.icon,
    required this.title,
    required this.desc,
    required this.color,
    required this.delay,
  });

  @override
  State<_AnimatedFeatureCard> createState() => _AnimatedFeatureCardState();
}

class _AnimatedFeatureCardState extends State<_AnimatedFeatureCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.2, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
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
        child: FeatureCard(
          icon: widget.icon,
          title: widget.title,
          desc: widget.desc,
          color: widget.color,
          description: '',
        ),
      ),
    );
  }
}
