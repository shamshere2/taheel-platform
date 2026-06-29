import 'package:flutter/material.dart';
import 'package:taheal_platform/features/auth/presentation/pages/login_page.dart';
import 'package:taheal_platform/features/children/models/child_model_extensions.dart';
import 'package:taheal_platform/features/children/presentation/pages/child_home_plan_page.dart';
import 'package:taheal_platform/features/children/presentation/pages/child_profile_page.dart';
import 'package:taheal_platform/features/children/presentation/pages/child_progress_page.dart';
import 'package:taheal_platform/features/children/presentation/pages/child_sessions_page.dart';
import 'package:taheal_platform/features/children/presentation/pages/children_page.dart';
import 'package:taheal_platform/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:taheal_platform/features/home/presentation/pages/home_page.dart';
import 'package:taheal_platform/features/reports/presentation/pages/report_details_page.dart';
import 'package:taheal_platform/features/reports/presentation/pages/reports_page.dart';
import 'package:taheal_platform/features/rehabilitation_plan/presentation/pages/rehabilitation_plan_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String children = '/children';
  static const String childProfile = '/child-profile';
  static const String childProgress = '/child-progress';
  static const String childHomePlan = '/child-home-plan';
  static const String childSessions = '/child-sessions';
  static const String reports = '/reports';
  static const String reportDetails = '/report-details';
  static const String rehabilitation = '/rehabilitation-plan';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardPage());
      case children:
        return MaterialPageRoute(builder: (_) => const ChildrenPage());
      case childProfile:
        return MaterialPageRoute(
          builder: (_) => ChildProfilePage(
            child: parseChildRouteArguments(settings.arguments),
            initialTabIndex: parseChildProfileInitialTab(settings.arguments),
          ),
        );
      case childProgress:
        final child = parseChildRouteArguments(settings.arguments);
        return MaterialPageRoute(
          builder: (_) => ChildProgressPage(child: child),
        );
      case childHomePlan:
        final child = parseChildRouteArguments(settings.arguments);
        return MaterialPageRoute(
          builder: (_) => ChildHomePlanPage(child: child),
        );
      case childSessions:
        final child = parseChildRouteArguments(settings.arguments);
        return MaterialPageRoute(
          builder: (_) => ChildSessionsPage(child: child),
        );
      case reports:
        final childId = settings.arguments as String?;
        return MaterialPageRoute(builder: (_) => ReportsPage(childId: childId ?? '1'));
      case reportDetails:
        final reportId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => ReportDetailsPage(reportId: reportId),
        );
      case rehabilitation:
        return MaterialPageRoute(
          builder: (_) => const RehabilitationPlanPage(),
        );
      default:
        return null;
    }
  }
}
