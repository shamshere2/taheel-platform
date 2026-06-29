class ChildSessionModel {
  final String id;
  final String title;
  final String description;
  final String duration;
  final String? thumbnailUrl;
  final DateTime sessionDate;
  final String therapistName;
  final bool isWatched;

  ChildSessionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    this.thumbnailUrl,
    required this.sessionDate,
    required this.therapistName,
    this.isWatched = false,
  });

  factory ChildSessionModel.demo() {
    return ChildSessionModel(
      id: 'demo',
      title: 'الجلسات التدريبية',
      description: 'متابعة تقدم طفلك العلاجي',
      duration: '0:00',
      sessionDate: DateTime.now(),
      therapistName: 'أخصائي العلاج',
      isWatched: false,
    );
  }
}

class SessionCard {
  final String id;
  final String title;
  final String duration;
  final DateTime date;
  final String? thumbnailUrl;
  final bool isWatched;

  SessionCard({
    required this.id,
    required this.title,
    required this.duration,
    required this.date,
    this.thumbnailUrl,
    this.isWatched = false,
  });

  factory SessionCard.demo(int index) {
    final sessions = [
      SessionCard(
        id: '1',
        title: 'العلاج الطبيعي',
        duration: '15:00',
        date: DateTime.now().subtract(Duration(days: index)),
        isWatched: index > 1,
      ),
      SessionCard(
        id: '2',
        title: 'تدريب التوازن',
        duration: '12:30',
        date: DateTime.now().subtract(Duration(days: index + 1)),
        isWatched: index > 0,
      ),
      SessionCard(
        id: '3',
        title: 'المهارات الحركية',
        duration: '18:45',
        date: DateTime.now().subtract(Duration(days: index + 2)),
        isWatched: false,
      ),
      SessionCard(
        id: '4',
        title: 'تدريب التوازن المتقدم',
        duration: '20:15',
        date: DateTime.now().subtract(Duration(days: index + 3)),
        isWatched: false,
      ),
    ];
    return sessions[index % sessions.length];
  }
}
