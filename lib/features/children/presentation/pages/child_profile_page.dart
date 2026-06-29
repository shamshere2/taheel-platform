import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import '../../models/child_model.dart';
import '../../models/child_home_plan_model.dart';
import '../../models/child_progress_model.dart';
import '../../models/child_session_model.dart';
import '../cubit/child_profile_cubit.dart';
import '../cubit/child_profile_state.dart';
import '../navigation/children_navigation.dart';
import '../widgets/child_home_plan_tab_content.dart';
import '../widgets/child_profile_header.dart';
import '../widgets/child_profile_tab_bar.dart';
import '../widgets/child_progress_app_bar.dart';
import '../widgets/child_progress_tab_content.dart';
import '../widgets/child_sessions_tab_content.dart';
import '../widgets/children_bottom_nav_bar.dart';
import '../widgets/progress_summary_cards.dart';

class ChildProfilePage extends StatefulWidget {
  final ChildModel? child;
  final int initialTabIndex;

  const ChildProfilePage({
    super.key,
    this.child,
    this.initialTabIndex = 0,
  });

  @override
  State<ChildProfilePage> createState() => _ChildProfilePageState();
}

class _ChildProfilePageState extends State<ChildProfilePage> {
  int _selectedNavIndex = 3;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChildProfileCubit, ChildProfileState>(
      builder: (context, state) {
        if (state is ChildProfileEmpty) {
          return _buildMessageScaffold(
            message: 'لم يتم العثور على بيانات الطفل',
            showRetry: false,
          );
        }

        if (state is ChildProfileError) {
          return _buildMessageScaffold(
            message: state.message,
            showRetry: true,
            previewChild: state.previewChild,
          );
        }

        final isLoading = state is ChildProfileLoading;
        final loadingState = isLoading ? state : null;
        final loaded = state is ChildProfileLoaded ? state : null;
        final preview = loadingState?.previewChild ?? loaded?.child ?? widget.child;

        final progress = loaded?.progress ??
            (preview != null
                ? _fallbackProgress(preview)
                : ChildProgressModel.demo());
        final homePlan = loaded?.homePlan ??
            (preview != null
                ? _fallbackHomePlan(preview)
                : ChildHomePlanModel.demo());
        final sessionModel = loaded?.sessionModel ?? ChildSessionModel.demo();
        final sessions = loaded?.sessions ?? const <SessionCard>[];
        final child = loaded?.child ?? preview ?? ChildModel.demo();
        final status = child.status;

        if (isLoading && loaded == null) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: ChildProgressAppBar(
              onBackTapped: () => Navigator.pop(context),
              onNotificationTapped: _showNotificationsSnackBar,
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        return DefaultTabController(
          length: ChildProfileTabBar.tabs.length,
          initialIndex: widget.initialTabIndex.clamp(
            0,
            ChildProfileTabBar.tabs.length - 1,
          ),
          child: Scaffold(
            backgroundColor: AppColors.background,
            appBar: ChildProgressAppBar(
              onBackTapped: () => Navigator.pop(context),
              onNotificationTapped: _showNotificationsSnackBar,
            ),
            body: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: ChildProfileHeader(
                      child: progress,
                      status: status,
                      onViewReports: () {
                        Navigator.pushNamed(
                          context,
                          '/reports',
                          arguments: child.id.toString(),
                        );
                      },
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12, bottom: 24),
                      child: ProgressSummaryCards(
                        progressPercentage: progress.progressPercentage,
                        nextSession: progress.nextSession,
                        totalSessions: progress.totalSessions,
                      ),
                    ),
                  ),
                  const SliverPersistentHeader(
                    pinned: true,
                    delegate: ChildProfileTabBarDelegate(),
                  ),
                ];
              },
              body: TabBarView(
                children: [
                  ChildProgressTabContent(progress: progress),
                  ChildHomePlanTabContent(plan: homePlan),
                  ChildSessionsTabContent(
                    sessionModel: sessionModel,
                    sessions: sessions.isEmpty
                        ? _buildEmptySessionsPlaceholder()
                        : sessions,
                  ),
                ],
              ),
            ),
            bottomNavigationBar: ChildrenBottomNavBar(
              selectedIndex: _selectedNavIndex,
              onItemTapped: (index) {
                setState(() => _selectedNavIndex = index);
                _navigateToTab(index, child);
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildMessageScaffold({
    required String message,
    required bool showRetry,
    ChildModel? previewChild,
  }) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ChildProgressAppBar(
        onBackTapped: () => Navigator.pop(context),
        onNotificationTapped: _showNotificationsSnackBar,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              if (showRetry) ...[
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<ChildProfileCubit>().loadChildDetails(
                          childId: previewChild?.id ?? widget.child?.id ?? '',
                          previewChild: previewChild ?? widget.child,
                        );
                  },
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  List<SessionCard> _buildEmptySessionsPlaceholder() {
    return const [];
  }

  ChildProgressModel _fallbackProgress(ChildModel child) {
    return ChildProgressModel(
      id: child.id,
      name: child.name,
      age: child.age,
      lastReport: '',
      lastReportDate: '',
      lastSession: child.lastSession,
      progressPercentage: child.progressPercentage,
      nextSession: '',
      totalSessions: 0,
      stats: const [],
    );
  }

  ChildHomePlanModel _fallbackHomePlan(ChildModel child) {
    return ChildHomePlanModel(
      id: child.id,
      name: child.name,
      age: child.age,
      status: child.status,
      planTitle: child.progressTitle,
      planSubtitle: '',
      tasks: const [],
    );
  }

  void _showNotificationsSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('لا توجد إشعارات جديدة')),
    );
  }

  void _navigateToTab(int index, ChildModel child) {
    ChildrenNavigation.handleChildrenBottomNav(
      context,
      index,
      activeIndex: 3,
      selectedChild: child,
    );
  }
}
