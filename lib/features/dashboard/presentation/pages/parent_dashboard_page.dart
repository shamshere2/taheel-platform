import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/dashboard_stat_card.dart';
import '../../../../shared/widgets/child_progress_card.dart';
import '../../../../shared/widgets/report_card.dart';
import 'package:taheal_platform/features/children/models/child_model_extensions.dart';
import 'package:taheal_platform/features/children/presentation/navigation/children_navigation.dart';
import '../../../../shared/widgets/dashboard_bottom_nav_bar.dart';
import 'package:taheal_platform/features/auth/presentation/cubit/auth_cubit.dart';
import '../cubit/dashboard_cubit.dart';
import '../cubit/dashboard_state.dart';

class ParentDashboardPage extends StatefulWidget {
  const ParentDashboardPage({super.key});

  @override
  State<ParentDashboardPage> createState() => _ParentDashboardPageState();
}

class _ParentDashboardPageState extends State<ParentDashboardPage> {
  int _selectedNavIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<DashboardCubit>().loadDashboard();
  }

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
            IconButton(
              icon: const Icon(Icons.logout),
              color: AppColors.textPrimary,
              onPressed: () async {
                final navigator = Navigator.of(context);
                await context.read<AuthCubit>().logout();
                navigator.pushReplacementNamed('/');
              },
            ),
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
      body: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (state is DashboardError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red.shade300,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      context.read<DashboardCubit>().retryLoadDashboard();
                    },
                    child: Text(
                      'إعادة المحاولة',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is DashboardEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.folder_open_outlined,
                    size: 64,
                    color: AppColors.textLight,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'لا توجد بيانات متاحة',
                    style: AppTextStyles.titleLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is DashboardLoaded) {
            final overview = state.overview;
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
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
                            'مرحباً بك',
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
                          value: overview.totalChildren.toString(),
                          icon: Icons.child_friendly,
                          iconBackgroundColor: const Color(0xFFE0F7F4),
                          iconColor: AppColors.primary,
                        ),
                        DashboardStatCard(
                          title: 'التقدم الإجمالي',
                          value:
                              '${(overview.overallProgress * 100).toStringAsFixed(0)}%',
                          icon: Icons.trending_up,
                          iconBackgroundColor: const Color(0xFFF0FDF4),
                          iconColor: const Color(0xFF10B981),
                        ),
                        DashboardStatCard(
                          title: 'آخر جلسة',
                          value: overview.lastSession,
                          icon: Icons.calendar_today,
                          iconBackgroundColor: const Color(0xFFFEF3C7),
                          iconColor: const Color(0xFFF59E0B),
                        ),
                        DashboardStatCard(
                          title: 'الجلسة القادمة',
                          value: overview.nextSession,
                          icon: Icons.schedule,
                          iconBackgroundColor: const Color(0xFFE9D5FF),
                          iconColor: const Color(0xFFA855F7),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    if (overview.childrenPreview.isNotEmpty) ...[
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
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: overview.childrenPreview.length,
                        itemBuilder: (context, index) {
                          final child = overview.childrenPreview[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: ChildProgressCard(
                              childName: child.name,
                              age: '${child.age} سنوات',
                              status: child.status,
                              progressTitle: 'التقدم الكلي',
                              progressValue: child.progress,
                              lastSessionText: child.sessions.isNotEmpty
                                  ? 'آخر جلسة: ${child.sessions.first.date}'
                                  : 'لا توجد جلسات',
                              onViewDetails: () {
                                ChildrenNavigation.openChildProfile(
                                  context,
                                  child: parseChildRouteArguments({
                                    'id': child.id,
                                    'name': child.name,
                                    'age': child.age,
                                    'status': child.status,
                                    'progressTitle': 'التقدم الكلي',
                                    'progressPercentage': (child.progress * 100)
                                        .toInt(),
                                    'lastSession': child.sessions.isNotEmpty
                                        ? child.sessions.first.date
                                        : 'لا توجد جلسات',
                                  }),
                                );
                              },
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                    ],
                    if (overview.latestReports.isNotEmpty) ...[
                      Text(
                        'آخر التقارير',
                        style: AppTextStyles.titleLarge.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: overview.latestReports.length,
                        itemBuilder: (context, index) {
                          final report = overview.latestReports[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: ReportCard(
                              reportTitle: 'تقرير التقدم',
                              childName: report.childName,
                              date: report.date,
                              onViewReport: () {
                                setState(() => _selectedNavIndex = 2);
                                _navigateToTab(2);
                              },
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 40),
                    ],
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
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
    ChildrenNavigation.handleDashboardBottomNav(context, index, activeIndex: 0);
  }
}
