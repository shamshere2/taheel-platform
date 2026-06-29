import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';

class SessionsTabBar extends StatefulWidget {
  final ValueChanged<int> onTabChanged;

  const SessionsTabBar({super.key, required this.onTabChanged});

  @override
  State<SessionsTabBar> createState() => _SessionsTabBarState();
}

class _SessionsTabBarState extends State<SessionsTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> tabs = ['التقدم', 'الخطة العلاجية', 'الجلسات'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: tabs.length,
      vsync: this,
      initialIndex: 2,
    );
    // _tabController.addListener(() {
    //   if (!_tabController.indexIsChanging) return;
    //   widget.onTabChanged(_tabController.index);
    // });
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) return;

      switch (_tabController.index) {
        case 0:
          Navigator.pushReplacementNamed(context, '/child-progress');
          break;

        case 1:
          Navigator.pushReplacementNamed(context, '/child-home-plan');
          break;

        case 2:
          break;
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: TabBar(
        controller: _tabController,
        tabs: tabs
            .map(
              (tab) => Tab(
                child: Text(
                  tab,
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )
            .toList(),
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.textSecondary,
        indicatorColor: AppColors.primary,
        indicatorWeight: 3,
        indicatorSize: TabBarIndicatorSize.label,
      ),
    );
  }
}
