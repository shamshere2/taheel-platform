import 'package:flutter/material.dart';
import '../../models/child_model.dart';
import 'child_profile_page.dart';

/// Legacy route wrapper. Prefer navigating to [ChildProfilePage] via `/child-profile`.
@Deprecated('Use ChildProfilePage via /child-profile instead')
class ChildProgressPage extends StatelessWidget {
  final ChildModel? child;

  const ChildProgressPage({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    final routeChild = child ??
        ModalRoute.of(context)?.settings.arguments as ChildModel?;

    return ChildProfilePage(
      child: routeChild,
      initialTabIndex: 0,
    );
  }
}
