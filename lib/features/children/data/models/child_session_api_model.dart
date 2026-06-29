/// API response model for GET /api/parent/children/{childId}/sessions.
class ChildSessionApiModel {
  final String id;
  final String title;
  final String description;
  final String duration;
  final DateTime? sessionDate;
  final String therapistName;
  final String? thumbnailUrl;
  final bool isWatched;

  const ChildSessionApiModel({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    this.sessionDate,
    this.therapistName = '',
    this.thumbnailUrl,
    this.isWatched = false,
  });

  factory ChildSessionApiModel.fromJson(Map<String, dynamic> json) {
    return ChildSessionApiModel(
      id: (json['id'] ?? json['sessionId'] ?? '').toString(),
      title: (json['title'] ?? json['exerciseType'] ?? '') as String,
      description: (json['description'] ??
              json['therapistNotes'] ??
              '') as String,
      duration: (json['duration'] ?? json['videoDuration'] ?? '') as String,
      sessionDate: _readDate(json['sessionDate'] ?? json['date']),
      therapistName: (json['therapistName'] ??
              json['specialistName'] ??
              '') as String,
      thumbnailUrl: json['thumbnailUrl'] as String? ?? json['videoUrl'] as String?,
      isWatched: json['isWatched'] as bool? ?? json['watched'] as bool? ?? false,
    );
  }
}

DateTime? _readDate(dynamic value) {
  if (value == null) return null;
  return DateTime.tryParse(value.toString());
}
