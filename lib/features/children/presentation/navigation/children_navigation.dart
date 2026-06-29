import 'package:flutter/material.dart';
import '../../../../app_routes.dart';
import '../../models/child_model.dart';
import '../../models/child_model_extensions.dart';

/// Shared navigation helpers for the children feature.
class ChildrenNavigation {
  ChildrenNavigation._();

  static void openChildProfile(
    BuildContext context, {
    ChildModel? child,
    int initialTabIndex = 0,
  }) {
    Navigator.pushNamed(
      context,
      AppRoutes.childProfile,
      arguments: ChildProfileRouteArgs(
        child: child,
        initialTabIndex: initialTabIndex,
      ),
    );
  }

  static ChildModel resolveChild({
    ChildModel? child,
    Object? routeArguments,
  }) {
    return child ??
        parseChildRouteArguments(routeArguments) ??
        ChildModel.demo();
  }

  /// Bottom nav used by children-related screens (ChildrenPage, ReportsPage, etc.).
  static void handleChildrenBottomNav(
    BuildContext context,
    int index, {
    required int activeIndex,
    ChildModel? selectedChild,
  }) {
    if (index == activeIndex) {
      return;
    }

    switch (index) {
      case 0:
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/parent-dashboard',
          (route) => false,
        );
      case 1:
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/children',
          (route) => false,
        );
      case 2:
        Navigator.pushNamed(
          context,
          AppRoutes.reports,
          arguments: selectedChild?.id ?? '1',
        );
      case 3:
        openChildProfile(context, child: selectedChild);
      case 4:
        Navigator.pushNamed(
          context,
          AppRoutes.rehabilitation,
          arguments: int.tryParse(selectedChild?.id ?? '1') ?? 1,
        );
    }
  }

  /// Bottom nav used by dashboard screens (ParentDashboardPage, DashboardPage).
  static void handleDashboardBottomNav(
    BuildContext context,
    int index, {
    required int activeIndex,
    ChildModel? selectedChild,
  }) {
    if (index == activeIndex) {
      return;
    }

    switch (index) {
      case 0:
        break;
      case 1:
        Navigator.pushNamed(context, AppRoutes.children);
      case 2:
        Navigator.pushNamed(
          context,
          AppRoutes.reports,
          arguments: selectedChild?.id ?? '1',
        );
      case 3:
        openChildProfile(context, child: selectedChild);
      case 4:
        Navigator.pushNamed(
          context,
          AppRoutes.rehabilitation,
          arguments: int.tryParse(selectedChild?.id ?? '1') ?? 1,
        );
    }
  }
}
