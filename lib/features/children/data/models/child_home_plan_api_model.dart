/// API response model for GET /api/parent/children/{childId}/plan.
class ChildHomePlanApiModel {
  final int? id;
  final int? childId;
  final String? title;
  final String? weeklyGoals;
  final String? dailyExercises;
  final String? notes;
  final String? planSubtitle;
  final List<ChildHomePlanTaskApiModel> tasks;

  const ChildHomePlanApiModel({
    this.id,
    this.childId,
    this.title,
    this.weeklyGoals,
    this.dailyExercises,
    this.notes,
    this.planSubtitle,
    this.tasks = const [],
  });

  factory ChildHomePlanApiModel.fromJson(Map<String, dynamic> json) {
    return ChildHomePlanApiModel(
      id: _readInt(json['id']),
      childId: _readInt(json['childId']),
      title: json['title'] as String?,
      weeklyGoals: json['weeklyGoals'] as String?,
      dailyExercises: json['dailyExercises'] as String?,
      notes: json['notes'] as String?,
      planSubtitle: json['planSubtitle'] as String? ??
          json['weeklyGoals'] as String?,
      tasks: _readTasks(json['tasks'] ?? json['dailyTasks']),
    );
  }

  static List<ChildHomePlanTaskApiModel> _readTasks(dynamic value) {
    if (value is! List) return const [];
    return value
        .whereType<Map>()
        .map((item) => ChildHomePlanTaskApiModel.fromJson(
              Map<String, dynamic>.from(item),
            ))
        .toList();
  }
}

class ChildHomePlanTaskApiModel {
  final String id;
  final String title;
  final String description;
  final String duration;
  final bool isCompleted;

  const ChildHomePlanTaskApiModel({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    this.isCompleted = false,
  });

  factory ChildHomePlanTaskApiModel.fromJson(Map<String, dynamic> json) {
    return ChildHomePlanTaskApiModel(
      id: (json['id'] ?? json['taskId'] ?? '').toString(),
      title: (json['title'] ?? json['name'] ?? '') as String,
      description: (json['description'] ?? json['details'] ?? '') as String,
      duration: (json['duration'] ?? json['estimatedDuration'] ?? '') as String,
      isCompleted: json['isCompleted'] as bool? ??
          json['completed'] as bool? ??
          false,
    );
  }
}

int? _readInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  return int.tryParse(value.toString());
}
