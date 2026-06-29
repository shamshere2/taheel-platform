import 'package:flutter/material.dart';

class HomeFeature {
  final IconData icon;
  final String title;
  final String description;
  final int colorIndex;

  const HomeFeature({
    required this.icon,
    required this.title,
    required this.description,
    required this.colorIndex,
  });
}

class HowItWorksStep {
  final String number;
  final String title;
  final String description;

  const HowItWorksStep({
    required this.number,
    required this.title,
    required this.description,
  });
}

class PricingPlan {
  final String name;
  final String description;
  final String price;
  final IconData icon;
  final bool isPopular;

  const PricingPlan({
    required this.name,
    required this.description,
    required this.price,
    required this.icon,
    required this.isPopular,
  });
}

class HomeDummyData {
  // Private constructor to prevent instantiation
  HomeDummyData._();

  static const List<HomeFeature> features = [
    HomeFeature(
      icon: Icons.psychology_outlined,
      title: 'تحليل بالذكاء الاصطناعي',
      description: 'تحليل دقيق لحالة الطفل باستخدام خوارزميات متطورة.',
      colorIndex: 0,
    ),
    HomeFeature(
      icon: Icons.fitness_center_outlined,
      title: 'تمارين تفاعلية',
      description: 'أنشطة ممتعة وهادفة مصممة لتطوير مهارات الطفل.',
      colorIndex: 1,
    ),
    HomeFeature(
      icon: Icons.bar_chart_rounded,
      title: 'تقارير التقدم',
      description: 'تقارير تفصيلية دورية لمتابعة مسيرة تطور طفلك.',
      colorIndex: 2,
    ),
    HomeFeature(
      icon: Icons.support_agent_outlined,
      title: 'جلسات دعم للأطفال',
      description: 'جلسات فردية مع متخصصين معتمدين عبر المنصة.',
      colorIndex: 3,
    ),
    HomeFeature(
      icon: Icons.quiz_outlined,
      title: 'اختبارات ذكية',
      description: 'تقييمات تكيفية تضمن قياس المستوى الحقيقي.',
      colorIndex: 4,
    ),
    HomeFeature(
      icon: Icons.notifications_active_outlined,
      title: 'إشعارات للوالدين',
      description: 'تنبيهات فورية بآخر تطورات ومستجدات طفلك.',
      colorIndex: 5,
    ),
  ];

  static const List<HowItWorksStep> steps = [
    HowItWorksStep(
      number: '01',
      title: 'إنشاء الحساب',
      description: 'سجّل حسابك في دقائق وأضف بيانات طفلك الأساسية.',
    ),
    HowItWorksStep(
      number: '02',
      title: 'تحليل حالة الطفل',
      description: 'يقوم النظام بتحليل شامل لتحديد الاحتياجات والمستوى.',
    ),
    HowItWorksStep(
      number: '03',
      title: 'تخصيص الخطة',
      description: 'يُعدّ النظام خطة علاجية فريدة مصممة خصيصاً لطفلك.',
    ),
    HowItWorksStep(
      number: '04',
      title: 'متابعة التطور',
      description: 'تابع تقدم طفلك يومياً عبر تقارير مفصلة وتفاعلية.',
    ),
  ];

  static const List<PricingPlan> plans = [
    PricingPlan(
      name: 'الأساسية',
      description: 'مثالية للبداية والتعرف على المنصة',
      price: 'مجاني',
      icon: Icons.star_outline_rounded,
      isPopular: false,
    ),
    PricingPlan(
      name: 'المتقدمة',
      description: 'للعائلات الراغبة في متابعة أعمق',
      price: '99 ر.س',
      icon: Icons.workspace_premium_outlined,
      isPopular: true,
    ),
    PricingPlan(
      name: 'الاحترافية',
      description: 'لمتخصصي التربية والعلاج',
      price: '249 ر.س',
      icon: Icons.military_tech_outlined,
      isPopular: false,
    ),
    PricingPlan(
      name: 'المؤسسات',
      description: 'للمدارس والمراكز العلاجية',
      price: 'تواصل معنا',
      icon: Icons.business_outlined,
      isPopular: false,
    ),
  ];

  static const List<MapEntry<String, String>> stats = [
    MapEntry('+5000', 'طفل مستفيد'),
    MapEntry('98%', 'نسبة الرضا'),
    MapEntry('+200', 'متخصص'),
  ];

  static const List<String> footerLinks = [
    'الرئيسية',
    'المميزات',
    'الأسعار',
    'تواصل معنا',
  ];
}
