import 'package:flutter_test/flutter_test.dart';
import 'package:taheal_platform/features/rehabilitation_plan/data/models/rehabilitation_plan_model.dart';
import 'package:taheal_platform/features/rehabilitation_plan/models/rehabilitation_plan_enums.dart';

void main() {
  test('parses backend rehab plan payload with title/status fields', () {
    final plan = RehabilitationPlanModel.fromJson({
      'id': 42,
      'childId': 7,
      'childName': 'أحمد',
      'title': 'خطة مايو',
      'status': 'active',
      'progressLevel': 'excellent',
      'createdAt': '2026-06-01T00:00:00.000Z',
    });

    expect(plan.id, 42);
    expect(plan.childId, 7);
    expect(plan.month, 'خطة مايو');
    expect(plan.status, RehabilitationPlanStatus.active);
    expect(plan.progressLevel, RehabilitationPlanProgress.excellent);
  });
}
