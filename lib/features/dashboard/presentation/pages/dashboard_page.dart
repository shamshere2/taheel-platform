import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/dashboard_stat_card.dart';
import '../../../../shared/widgets/child_progress_card.dart';
import '../../../../shared/widgets/report_card.dart';
import 'package:taheal_platform/features/children/models/child_model_extensions.dart';
import 'package:taheal_platform/features/children/presentation/navigation/children_navigation.dart';
import '../../../../shared/widgets/dashboard_bottom_nav_bar.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          centerTitle: false,
          leadingWidth: 80,
          leading: Padding(
            padding: const EdgeInsetsDirectional.only(start: 16),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: AppColors.heroGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  'ت',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
          title: Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: Text(
              'تأهيل',
              style: AppTextStyles.titleLarge.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 16),
              child: Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    color: AppColors.textPrimary,
                    onPressed: () {},
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text(
                          '3',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'مرحباً أحمد',
                      style: AppTextStyles.displayMedium.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'تابع رحلة علاج طفلك',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 0.95,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  DashboardStatCard(
                    title: 'إجمالي الأطفال',
                    value: '1',
                    icon: Icons.child_friendly,
                    iconBackgroundColor: const Color(0xFFE0F7F4),
                    iconColor: AppColors.primary,
                  ),
                  DashboardStatCard(
                    title: 'التقدم الإجمالي',
                    value: '70%',
                    icon: Icons.trending_up,
                    iconBackgroundColor: const Color(0xFFF0FDF4),
                    iconColor: const Color(0xFF10B981),
                  ),
                  DashboardStatCard(
                    title: 'آخر جلسة',
                    value: 'منذ يومين',
                    icon: Icons.calendar_today,
                    iconBackgroundColor: const Color(0xFFFEF3C7),
                    iconColor: const Color(0xFFF59E0B),
                  ),
                  DashboardStatCard(
                    title: 'الجلسة القادمة',
                    value: 'الثلاثاء',
                    icon: Icons.schedule,
                    iconBackgroundColor: const Color(0xFFE9D5FF),
                    iconColor: const Color(0xFFA855F7),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'أطفالك',
                    style: AppTextStyles.titleLarge.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() => _selectedNavIndex = 1);
                      _navigateToTab(1);
                    },
                    child: Text(
                      'عرض الكل',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ChildProgressCard(
                childName: 'أسامة أحمد',
                age: '7 سنوات',
                status: 'ممتاز',
                progressTitle: 'تطوير المهارات الحركية',
                progressValue: 0.75,
                lastSessionText: 'آخر جلسة منذ يومين',
                onViewDetails: () {
                  ChildrenNavigation.openChildProfile(
                    context,
                    child: parseChildRouteArguments({
                      'name': 'أسامة أحمد',
                      'age': 7,
                      'status': 'ممتاز',
                      'progressTitle': 'تطوير المهارات الحركية',
                      'progressPercentage': 75,
                      'lastSession': 'آخر جلسة منذ يومين',
                    }),
                  );
                },
              ),
              const SizedBox(height: 32),
              Text(
                'آخر التقارير',
                style: AppTextStyles.titleLarge.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              ReportCard(
                reportTitle: 'تقرير التقدم',
                childName: 'أسامة أحمد',
                date: '28 مايو 2026',
                onViewReport: () {
                  setState(() => _selectedNavIndex = 2);
                  _navigateToTab(2);
                },
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: DashboardBottomNavBar(
        selectedIndex: _selectedNavIndex,
        onItemTapped: (index) {
          setState(() => _selectedNavIndex = index);
          _navigateToTab(index);
        },
      ),
    );
  }

  void _navigateToTab(int index) {
    ChildrenNavigation.handleDashboardBottomNav(
      context,
      index,
      activeIndex: 0,
    );
  }
}
