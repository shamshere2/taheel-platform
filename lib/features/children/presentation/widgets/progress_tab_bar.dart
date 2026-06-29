// import 'package:flutter/material.dart';
// import 'package:taheal_platform/core/constants/app_colors.dart';
// import 'package:taheal_platform/core/constants/app_text_styles.dart';

// class ProgressTabBar extends StatefulWidget {
//   final ValueChanged<int> onTabChanged;

//   const ProgressTabBar({super.key, required this.onTabChanged});

//   @override
//   State<ProgressTabBar> createState() => _ProgressTabBarState();
// }

// class _ProgressTabBarState extends State<ProgressTabBar>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   final List<String> tabs = ['التقدم', 'الخطة العلاجية', 'الجلسات'];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: tabs.length, vsync: this);
//     _tabController.addListener(() {
//       widget.onTabChanged(_tabController.index);
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: AppColors.surface,
//       child: TabBar(
//         controller: _tabController,
//         tabs: tabs
//             .map(
//               (tab) => Tab(
//                 child: Text(
//                   tab,
//                   style: AppTextStyles.titleMedium.copyWith(
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             )
//             .toList(),
//         labelColor: AppColors.primary,
//         unselectedLabelColor: AppColors.textSecondary,
//         indicatorColor: AppColors.primary,
//         indicatorWeight: 3,
//         indicatorSize: TabBarIndicatorSize.label,
//         labelStyle: AppTextStyles.titleMedium.copyWith(
//           fontWeight: FontWeight.w700,
//         ),
//         unselectedLabelStyle: AppTextStyles.titleMedium.copyWith(
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:taheal_platform/core/constants/app_colors.dart';
// import 'package:taheal_platform/core/constants/app_text_styles.dart';

// class ProgressTabBar extends StatefulWidget {
//   const ProgressTabBar({super.key});

//   @override
//   State<ProgressTabBar> createState() => _ProgressTabBarState();
// }

// class _ProgressTabBarState extends State<ProgressTabBar>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   final List<String> tabs = ['التقدم', 'الخطة العلاجية', 'الجلسات'];

//   @override
//   void initState() {
//     super.initState();

//     _tabController = TabController(length: tabs.length, vsync: this);

//     _tabController.addListener(() {
//       if (!_tabController.indexIsChanging) return;

//       switch (_tabController.index) {
//         case 1:
//           Navigator.pushNamed(context, '/child-home-plan');
//           break;

//         case 2:
//           Navigator.pushNamed(context, '/child-sessions');
//           break;

//         default:
//           break;
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: AppColors.surface,
//       child: TabBar(
//         controller: _tabController,
//         tabs: tabs
//             .map(
//               (tab) => Tab(
//                 child: Text(
//                   tab,
//                   style: AppTextStyles.titleMedium.copyWith(
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             )
//             .toList(),
//         labelColor: AppColors.primary,
//         unselectedLabelColor: AppColors.textSecondary,
//         indicatorColor: AppColors.primary,
//         indicatorWeight: 3,
//         indicatorSize: TabBarIndicatorSize.label,
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';

// class ProgressTabBar extends StatefulWidget {
//   const ProgressTabBar({super.key});

//   @override
//   State<ProgressTabBar> createState() => _ProgressTabBarState();
// }

class ProgressTabBar extends StatefulWidget {
  final ValueChanged<int> onTabChanged;

  const ProgressTabBar({super.key, required this.onTabChanged});

  @override
  State<ProgressTabBar> createState() => _ProgressTabBarState();
}

class _ProgressTabBarState extends State<ProgressTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> tabs = ['التقدم', 'الخطة العلاجية', 'الجلسات'];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: tabs.length, vsync: this);

    // _tabController.addListener(() {
    //   if (!_tabController.indexIsChanging) return;

    //   switch (_tabController.index) {
    //     case 1:
    //       Navigator.pushNamed(context, '/child-home-plan').then((_) {
    //         _tabController.animateTo(0);
    //       });
    //       break;

    //       case 2:
    //         Navigator.pushNamed(context, '/child-sessions').then((_) {
    //           _tabController.animateTo(0);
    //         });
    //         break;

    //       default:
    //         break;
    //     }
    //   });
    // }
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) return;

      switch (_tabController.index) {
        case 0:
          break;

        case 1:
          Navigator.pushReplacementNamed(context, '/child-home-plan');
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
      ),
    );
  }
}
