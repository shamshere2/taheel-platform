import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';

class HomePlanTabBar extends StatefulWidget {
  final ValueChanged<int> onTabChanged;

  const HomePlanTabBar({super.key, required this.onTabChanged});

  @override
  State<HomePlanTabBar> createState() => _HomePlanTabBarState();
}

class _HomePlanTabBarState extends State<HomePlanTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> tabs = ['التقدم', 'الخطة المنزلية', 'الجلسات'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: tabs.length,
      vsync: this,
      initialIndex: 1,
    );
    // _tabController.addListener(() {
    //   widget.onTabChanged(_tabController.index);
    // });
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) return;

      switch (_tabController.index) {
        case 0:
          Navigator.pushReplacementNamed(context, '/child-progress');
          break;

        case 1:
          break;

        case 2:
          Navigator.pushReplacementNamed(context, '/child-sessions');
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
        labelStyle: AppTextStyles.titleMedium.copyWith(
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: AppTextStyles.titleMedium.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
