import 'package:taheal_platform/features/rehabilitation_plan/models/rehabilitation_plan_enums.dart';

class RehabilitationPlanModel {
  final int id;
  final int childId;
  final String childName;
  final String month;
  final RehabilitationPlanStatus status;
  final RehabilitationPlanProgress progressLevel;
  final DateTime createdAt;

  const RehabilitationPlanModel({
    required this.id,
    required this.childId,
    required this.childName,
    required this.month,
    required this.status,
    required this.progressLevel,
    required this.createdAt,
  });

  factory RehabilitationPlanModel.fromJson(Map<String, dynamic> json) {
    return RehabilitationPlanModel(
      id: _readInt(json['id']) ?? 0,
      childId: _readInt(json['childId']) ?? 0,
      childName:
          _readString(json['childName']) ??
          _readString(json['childFullName']) ??
          '',
      month:
          _readString(json['month']) ??
          _readString(json['title']) ??
          _readString(json['planTitle']) ??
          'خطة تأهيل',
      status: RehabilitationPlanStatus.fromApi(
        json['status'] ?? json['planStatus'] ?? json['state'],
      ),
      progressLevel: RehabilitationPlanProgress.fromApi(
        json['progressLevel'] ?? json['progress'] ?? json['progressStatus'],
      ),
      createdAt: _readDateTime(json['createdAt']) ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'childId': childId,
      'childName': childName,
      'month': month,
      'status': status.apiValue,
      'progressLevel': progressLevel.apiValue,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  static int? _readInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  static String? _readString(dynamic value) {
    if (value == null) return null;
    return value.toString();
  }

  static DateTime? _readDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) {
      return DateTime.tryParse(value);
    }
    return null;
  }

  /// Temporary demo data — remove when backend is active.
  static List<RehabilitationPlanModel> demoList() {
    return [
      RehabilitationPlanModel(
        id: 1,
        childId: 1,
        childName: 'أسامة أحمد',
        month: 'مايو',
        status: RehabilitationPlanStatus.active,
        progressLevel: RehabilitationPlanProgress.excellent,
        createdAt: DateTime(2026, 5, 1),
      ),
      RehabilitationPlanModel(
        id: 2,
        childId: 1,
        childName: 'أسامة أحمد',
        month: 'أبريل',
        status: RehabilitationPlanStatus.completed,
        progressLevel: RehabilitationPlanProgress.average,
        createdAt: DateTime(2026, 4, 1),
      ),
      RehabilitationPlanModel(
        id: 3,
        childId: 1,
        childName: 'أسامة أحمد',
        month: 'مارس',
        status: RehabilitationPlanStatus.completed,
        progressLevel: RehabilitationPlanProgress.excellent,
        createdAt: DateTime(2026, 3, 1),
      ),
    ];
  }
}
